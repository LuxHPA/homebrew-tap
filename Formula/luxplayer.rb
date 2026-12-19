# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

class Luxplayer < Formula
  desc "Network audio player of Lux High Precision Audio"
  homepage "https://luxhpa.github.io/"
  url "https://github.com/LuxHPA/luxplayer/releases/download/0.3.2/luxplayer-macos-arm64.tar.gz"
  sha256 "bdbd5ca808e5ee2742bcc48ca13a3e8eae5b601a9d9a1d879742a05239b2e2d1"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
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
