# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

cask "luxcontroller" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "08cb3b4e8dac3a8a966c8300e09db4c4fe8ea8dd193f4cb05cceb2e3b3b463a6",
         intel: "7d4f29f41d7f6ef81084c5e592c74b0eec798389e12987a9bd990f9a2896e5ec"

  url "https://github.com/LuxHPA/luxcontroller/releases/download/#{version}/luxcontroller-macos-#{arch}.dmg"
  name "LuxController"
  desc "Web controller of Lux High Precision Audio"
  homepage "https://luxhpa.github.io/"

  depends_on :macos

  app "LuxController.app"

  # The app is not notarized: without the quarantine of the download it opens like any other
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LuxController.app"]
  end

  zap trash: "~/Library/Application Support/LuxController"
end
