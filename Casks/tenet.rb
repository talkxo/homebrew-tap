# typed: strict
# frozen_string_literal: true

# Homebrew cask for Tenet, published as Casks/tenet.rb in the public tap
# talkxo/homebrew-tap: brew install --cask talkxo/tap/tenet. The disk image is a release there.
cask "tenet" do
  version "1.19"
  sha256 "be45f75e0579ab9bf52ba55a63e869f36b17b3e2e0f60d0cefcccc50e22a2557"

  url "https://github.com/talkxo/homebrew-tap/releases/download/v#{version}/Tenet-#{version}.dmg"
  name "Tenet"
  desc "Markdown notes, with a section for AI agents"
  homepage "https://github.com/talkxo/homebrew-tap"

  # The app updates itself through Sparkle from 1.16; Homebrew leaves it to the app.
  auto_updates true
  depends_on macos: :sonoma

  app "Tenet.app"
  # The tenet command for agents, from inside the app.
  binary "#{appdir}/Tenet.app/Contents/Helpers/tenet"

  zap trash: [
    "~/.config/tenet",
    "~/Library/Application Support/notes",
    "~/Library/Preferences/com.talkxo.tenet.plist",
  ]
end
