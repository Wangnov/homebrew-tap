class SkydiveCli < Formula
  desc "Control OpenAI Skydive on macOS and capture task results for AI agents"
  homepage "https://skydivecli.com/en/"
  url "https://github.com/Wangnov/skydive-cli/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "6a40dc6cdfa4db5d6e6961c3aaf657c6b9ce03149bed0f1200d8277e57132f6c"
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
