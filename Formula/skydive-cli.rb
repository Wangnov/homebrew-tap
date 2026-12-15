class SkydiveCli < Formula
  desc "Control Skydive on macOS and capture task results for AI agents"
  homepage "https://github.com/Wangnov/skydive-cli"
  url "https://github.com/Wangnov/skydive-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5894d90faaa7491b99466a944e3ed0a49c1e1baeb74e139b873e122728ba6b58"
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
