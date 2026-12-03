cask "solarhell-go2shell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.5"
  sha256 arm:   "bd4f7c83b3214bffdfb4583966a3a63d83d1fac935b400215349636d6a421d9f",
         intel: "45fb98b27e5725a8b1d3479decc8b6c737af60c916eed435642dd4d49128de86"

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
