# SPDX-FileCopyrightText: 2026 Simone Filippini <info@simonefilippini.it>
# SPDX-License-Identifier: GPL-3.0-or-later

cask "luxdsp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.9"
  sha256 arm:   "bb6dc318a723224fac5b4468a95d0d942e85235b93619ec8a6297ae7ea60a9a0",
         intel: "39505a263c3221de69873a1e984768e2d9dde5d39badcc16b7517203c9ce8946"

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
