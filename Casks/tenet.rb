# typed: strict
# frozen_string_literal: true

# Homebrew cask for Tenet, published as Casks/tenet.rb in the public tap
# talkxo/homebrew-tap: brew install --cask talkxo/tap/tenet. The disk image is a release there.
cask "tenet" do
  version "1.14"
  sha256 "fc0b65e3ded639aa11d471af20842bfff4487525f50295050e6addbc9352c1b0"

  url "https://github.com/talkxo/homebrew-tap/releases/download/v#{version}/Tenet-#{version}.dmg"
  name "Tenet"
  desc "Markdown notes, with a section for AI agents"
  homepage "https://github.com/talkxo/homebrew-tap"

  depends_on macos: ">= :sonoma"

  app "Tenet.app"
  # The tenet command for agents, from inside the app.
  binary "#{appdir}/Tenet.app/Contents/Helpers/tenet"

  zap trash: [
    "~/.config/tenet",
    "~/Library/Application Support/notes",
    "~/Library/Preferences/com.talkxo.tenet.plist",
  ]
end
