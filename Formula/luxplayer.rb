# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

class Luxplayer < Formula
  desc "Network audio player of Lux High Precision Audio"
  homepage "https://luxhpa.github.io/"
  license "GPL-3.0-or-later"

  if Hardware::CPU.arm?
    url "https://github.com/LuxHPA/luxplayer/releases/download/0.5.0/luxplayer-macos-arm64.tar.gz"
    sha256 "35490ebfa2208eb9542794f40b458882074619867fc6fd79ebb2f3ed37264f17"
  else
    url "https://github.com/LuxHPA/luxplayer/releases/download/0.5.0/luxplayer-macos-x64.tar.gz"
    sha256 "a80e44dbd15880a4bb00c28147349e4365eace725037f694da3741b45acec055"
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
