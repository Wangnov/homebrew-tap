cask "gpt-image-2" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.1"
  sha256 arm:   "dd259e4d871c27a99b576d031358cefa7b5dd6daabf0d8041690755224f6a2d0",
         intel: "664323868d83197247eb38d3a48dbaf8b0740062395d5805b2a091e2f99f1286"

  url "https://github.com/Wangnov/gpt-image-2-skill/releases/download/v#{version}/GPT.Image.2_#{version}_#{arch}.dmg"
  name "GPT Image 2"
  desc "Desktop image generation and editing for GPT Image 2"
  homepage "https://github.com/Wangnov/gpt-image-2-skill"

  auto_updates true
  depends_on macos: :ventura

  app "GPT Image 2.app"

  preflight_steps do
    run "/bin/sh", args: ["-c", <<~SHELL]
      case "$(/usr/bin/sw_vers -productVersion)" in
        13.[012]|13.[012].*)
          echo "GPT Image 2 requires macOS 13.3 or later." >&2
          exit 1
          ;;
      esac
    SHELL
  end

  zap trash: [
    "~/Library/Application Support/com.wangnov.gpt-image-2",
    "~/Library/Logs/com.wangnov.gpt-image-2",
    "~/Library/Saved Application State/com.wangnov.gpt-image-2.savedState",
  ]
end
