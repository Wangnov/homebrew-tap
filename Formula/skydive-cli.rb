class SkydiveCli < Formula
  desc "Control OpenAI Skydive on macOS and capture task results for AI agents"
  homepage "https://skydivecli.com/en/"
  url "https://github.com/Wangnov/skydive-cli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "dcdbab888b8ecdb43da4abec09133d701bad2927e3322ee8b5abc6c270511ee8"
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
