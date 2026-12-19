# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

cask "luxdsp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.8"
  sha256 arm:   "e9425ae8595d00382ffb452084a0dfcc395e18ee2149462a8024f60d5975c462",
         intel: "58c9afe50a5e3b5d11f8cc85b943886a9c58c5890b37de14f0ad4d52b08a501f"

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
