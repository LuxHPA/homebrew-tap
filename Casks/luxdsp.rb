# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

cask "luxdsp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.10"
  sha256 arm:   "ad93541446a7ff25a4ac9204ffea8491458c59148fe34bfa4710af883acc3042",
         intel: "eee214deee643aa14fcf9e2967fdfc16545d8a99fddac9f4caa7e672e3690fa2"

  url "https://github.com/LuxHPA/luxdsp/releases/download/#{version}/luxdsp-macos-#{arch}.dmg"
  name "LuxDSP"
  desc "Server of Lux High Precision Audio"
  homepage "https://luxhpa.github.io/"

  depends_on :macos

  app "LuxDSP.app"

  # The app is not notarized: without the quarantine of the download it opens like any other
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LuxDSP.app"]
  end

  zap trash: "~/Library/Application Support/LuxDSP"
end
