class Stoic < Formula
  desc "A spec language for AI coding agents: compiles specs to English, locks the tests they define, and verifies the results"
  homepage "https://stoic-lang.org"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/stoic-lang/stoic/releases/download/v0.1.0/stoic-lang-aarch64-apple-darwin.tar.xz"
      sha256 "1d2d3f2fb1b0a0c505cf2d6e75d23396233d486599f21dda7e1c48fc2c8bbed4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/stoic-lang/stoic/releases/download/v0.1.0/stoic-lang-x86_64-apple-darwin.tar.xz"
      sha256 "bbd9492ca127b40f92f1848b593de94647fe437728bc6ec55967b4031395dad4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/stoic-lang/stoic/releases/download/v0.1.0/stoic-lang-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1c50f4d08961948b9c234d840df3c31d828f57ea1ecce01cdc15afd769165b99"
    end
    if Hardware::CPU.intel?
      url "https://github.com/stoic-lang/stoic/releases/download/v0.1.0/stoic-lang-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9e4c2f931bdf7205e3f5e630a83bc75f0a86532d894d21f7235a30a638baded8"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "stoic"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "stoic"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "stoic"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "stoic"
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
