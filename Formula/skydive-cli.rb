class SkydiveCli < Formula
  desc "Control OpenAI Skydive on macOS and capture task results for AI agents"
  homepage "https://skydivecli.com/en/"
  url "https://github.com/Wangnov/skydive-cli/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "4b621f6b41f4c546d1f63fa83b78a95927df5c2ccd4e0d205561e0eb67e5d629"
  license "MIT"

  depends_on :macos

  def install
    system "make", "install", "PREFIX=#{prefix}"
    (pkgshare/"skills/skydive").install "skills/skydive/SKILL.md"
    pkgshare.install "install-skill.sh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skydive --version")
  end
end
