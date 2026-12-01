cask "solarhell-go2shell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.4"
  sha256 arm:   "9e74f9bc6d57837651f8e8b6af293cbab7f778bf3a764e66ce9e9201e184e915",
         intel: "8e7a2237423096371cad9ae16be9b3300c5bbaa4fc7bf74a5ee1a271c85a3dab"

  url "https://github.com/solarhell/go2shell/releases/download/v#{version}/go2shell-macOS-#{arch}.zip"
  name "go2shell"
  desc "Open terminal from Finder"
  homepage "https://github.com/solarhell/go2shell"

  depends_on macos: :sequoia

  app "go2shell.app"

  caveats do
    <<~EOS
      go2shell is not notarized. On first launch, macOS Gatekeeper may block it.
      To allow it, run:
        xattr -d com.apple.quarantine /Applications/go2shell.app

      Or go to System Settings > Privacy & Security > click "Open Anyway".
    EOS
  end
end
