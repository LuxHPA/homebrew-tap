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
  end

  def post_install
    options = etc/"luxplayer/luxplayer.env"
    return if options.exist?

    options.dirname.mkpath
    options.write <<~ENV
      # The options of luxplayer(1), separated by spaces; a value cannot contain a
      # space. -w names the LuxDSP server and -I the stable player ID.
      LUXPLAYER_OPTIONS=-w 192.168.1.10 -I living-room -o default
    ENV
  end

  service do
    run ["/bin/sh", "-c", ". #{etc}/luxplayer/luxplayer.env && exec #{opt_bin}/luxplayer $LUXPLAYER_OPTIONS"]
    keep_alive true
    process_type :interactive
    error_log_path var/"log/luxplayer.log"
  end

  test do
    assert_match "LuxPlayer", shell_output("#{bin}/luxplayer -h 2>&1", 0)
  end
end
