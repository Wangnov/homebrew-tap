class SkydiveCli < Formula
  desc "Control OpenAI Skydive on macOS and capture task results for AI agents"
  homepage "https://skydivecli.com/en/"
  url "https://github.com/Wangnov/skydive-cli/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "dd016ccad3378f90bbaaf0d3010b89c40cb45248ada8f6564e11b0a8ee812610"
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
