# typed: strict
# frozen_string_literal: true

# Homebrew cask for Tenet, published as Casks/tenet.rb in the public tap
# talkxo/homebrew-tap: brew install --cask talkxo/tap/tenet. The disk image is a release there.
cask "tenet" do
  version "1.13"
  sha256 "acd8e8ba828cd0e4ac32eeb9c4043f6a6289e616a1f4cd666a49b991b35607c9"

  url "https://github.com/talkxo/homebrew-tap/releases/download/v#{version}/Tenet-#{version}.dmg"
  name "Tenet"
  desc "Markdown notes, with a section for AI agents"
  homepage "https://github.com/talkxo/homebrew-tap"

  depends_on macos: :sonoma

  app "Tenet.app"
  # The tenet command for agents, from inside the app.
  binary "#{appdir}/Tenet.app/Contents/Helpers/tenet"

  zap trash: [
    "~/.config/tenet",
    "~/Library/Application Support/notes",
    "~/Library/Preferences/im.rishi.tenet.plist",
  ]
end
