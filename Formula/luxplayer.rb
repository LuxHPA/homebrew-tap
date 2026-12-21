# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

class Luxplayer < Formula
  desc "Network audio player of Lux High Precision Audio"
  homepage "https://luxhpa.github.io/"
  license "GPL-3.0-or-later"

  if Hardware::CPU.arm?
    url "https://github.com/LuxHPA/luxplayer/releases/download/0.4.0/luxplayer-macos-arm64.tar.gz"
    sha256 "48d9d1806d5accf0ef0058f372c2d93b9093303a69bff430db55fb08ee7136f1"
  else
    url "https://github.com/LuxHPA/luxplayer/releases/download/0.4.0/luxplayer-macos-x64.tar.gz"
    sha256 "4c4b734b0e8ab64cd13f6af0617e1c6bce698aee34e738e600c154ea77797fae"
  end

  depends_on :macos

  def install
    libexec.install "luxplayer", "libluxoutput.dylib"
    bin.install_symlink libexec/"luxplayer"
    man1.install "doc/luxplayer.1"
    doc.install "doc/luxplayer.pdf", "doc/licenses"
    (libexec/"luxplayer-service").write <<~SH
      #!/bin/sh
      # The player of brew services, with the options of #{etc}/luxplayer/luxplayer.env when it exists
      [ -f "#{etc}/luxplayer/luxplayer.env" ] && . "#{etc}/luxplayer/luxplayer.env"
      exec "#{opt_libexec}/luxplayer" $LUXPLAYER_OPTIONS
    SH
    chmod 0755, libexec/"luxplayer-service"
  end

  post_install_steps do
    unless_path_exists "luxplayer/luxplayer.env", base: :etc do
      mkdir_p "luxplayer", base: :etc
      write_file "luxplayer/luxplayer.env",
                 "# The options of luxplayer(1). -w names the LuxDSP server; without it the\n" \
                 "# player finds LuxDSP on the network.\n" \
                 "#LUXPLAYER_OPTIONS=-w 192.168.1.10\n",
                 base: :etc
    end
  end

  service do
    run opt_libexec/"luxplayer-service"
    keep_alive true
    process_type :interactive
    error_log_path var/"log/luxplayer.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/luxplayer -h 2>&1")
  end
end
