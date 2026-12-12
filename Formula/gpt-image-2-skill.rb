class GptImage2Skill < Formula
  desc "Agent-first GPT Image 2 CLI and installable skill runtime."
  homepage "https://github.com/Wangnov/gpt-image-2-skill"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Wangnov/gpt-image-2-skill/releases/download/v0.8.1/gpt-image-2-skill-aarch64-apple-darwin.tar.xz"
      sha256 "3e444e2f787f52d791737c8d3376c98d78de102211b9abf7732fb1f90dc532a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Wangnov/gpt-image-2-skill/releases/download/v0.8.1/gpt-image-2-skill-x86_64-apple-darwin.tar.xz"
      sha256 "2a60158250d3864b4c81aef1feccfdeadef91d215baff8d0fed5a0e57ae5d87b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Wangnov/gpt-image-2-skill/releases/download/v0.8.1/gpt-image-2-skill-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "11c9c04c80adbec9e3674154e01e806649f8b66a1cbf723b549be225f3308f38"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Wangnov/gpt-image-2-skill/releases/download/v0.8.1/gpt-image-2-skill-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d0b25be518fb934012e6b2e5ae123e8b180163891dbbc57ae1d0532215402221"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-pc-windows-gnu":             {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "gpt-image-2-skill"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gpt-image-2-skill"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gpt-image-2-skill"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gpt-image-2-skill"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
