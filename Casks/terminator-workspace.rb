# Generated from packaging/homebrew/terminator-workspace.rb.in in
# https://github.com/aiman2039/terminator by the release workflow (or
# `cargo xtask package-manifests`). Edit the template, not this file.
cask "terminator-workspace" do
  version "0.227.0"
  sha256 "fd6c9f82ab7f32eeccc8f361d67940df76cf38ba071948c0c882e4edb141f8e5"

  url "https://github.com/aiman2039/terminator/releases/download/v0.227.0/terminator-v0.227.0-macos.dmg"
  name "Terminator"
  desc "Native terminal workspace with persistent sessions and agent hooks"
  homepage "https://github.com/aiman2039/terminator"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  # Sparkle updates the app itself; Homebrew does not upgrade it.
  auto_updates true

  app "Terminator.app"
  binary "#{appdir}/Terminator.app/Contents/MacOS/terminator-hook"

  # No zap stanza: sessions, scrollback and settings stay unless the user
  # removes them on purpose.
end
