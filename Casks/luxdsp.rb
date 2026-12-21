# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

cask "luxdsp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "588ee619fe8c634ed9b239509be0325f016cf9f947585ce57e78b220737ada6c",
         intel: "013be08a35e63d98cca648c80c40f36f114bcada47daa73d43b7c55b602f6e4d"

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
