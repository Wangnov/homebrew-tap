class SkydiveCli < Formula
  desc "Control OpenAI Skydive on macOS and capture task results for AI agents"
  homepage "https://skydivecli.com/en/"
  url "https://github.com/Wangnov/skydive-cli/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "5c0f7e9a7e4c594250f911024871194724464f370e2fe8d8e42024d4d69abb4a"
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
