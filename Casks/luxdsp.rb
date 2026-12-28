# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

cask "luxdsp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "bf4078a734854e17e7a377ad7f6720d39e4ab6b614f7ed0c2d026be14333468e",
         intel: "212579d0d033ad74772e9caaa18c81f28972033e0e4943d6854a60a572e683d3"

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
