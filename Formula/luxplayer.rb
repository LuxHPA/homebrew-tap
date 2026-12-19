# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

class Luxplayer < Formula
  desc "Network audio player of Lux High Precision Audio"
  homepage "https://luxhpa.github.io/"
  license "GPL-3.0-or-later"

  if Hardware::CPU.arm?
    url "https://github.com/LuxHPA/luxplayer/releases/download/0.3.3/luxplayer-macos-arm64.tar.gz"
    sha256 "a8171bf752f35cdf752eb283cdeb9359d96c6e7412a15c84cb4cbb419ae07f80"
  else
    url "https://github.com/LuxHPA/luxplayer/releases/download/0.3.3/luxplayer-macos-x64.tar.gz"
    sha256 "84631d593283f1487b90ecf3c37cb3b9c8917ebcff17d2a5ff31ae58c0afa7b1"
  end

  depends_on :macos

  def install
    libexec.install "luxplayer", "libluxoutput.dylib"
    bin.install_symlink libexec/"luxplayer"
    man1.install "doc/luxplayer.1"
    doc.install "doc/luxplayer.pdf", "doc/licenses"
    (libexec/"luxplayer-service").write <<~SH
      #!/bin/sh
      # The player of brew services, with the options of #{etc}/luxplayer/luxplayer.env
      . "#{etc}/luxplayer/luxplayer.env"
      exec "#{opt_libexec}/luxplayer" $LUXPLAYER_OPTIONS
    SH
    chmod 0755, libexec/"luxplayer-service"
  end

  post_install_steps do
    unless_path_exists "luxplayer/luxplayer.env", base: :etc do
      mkdir_p "luxplayer", base: :etc
      write_file "luxplayer/luxplayer.env",
                 "# The options of luxplayer(1), separated by spaces; a value cannot contain a\n" \
                 "# space. -w names the LuxDSP server and -I the stable player ID.\n" \
                 "LUXPLAYER_OPTIONS=-w 192.168.1.10 -I living-room -o default\n",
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
