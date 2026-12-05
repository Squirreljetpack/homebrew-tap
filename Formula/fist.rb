class Fist < Formula
  desc "F:st: fast, extensible terminal file manager"
  homepage "https://github.com/Squirreljetpack/fist"
  version "0.0.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.9/fist-aarch64-apple-darwin.tar.xz"
      sha256 "25473c8be4e9cd7a3150b013a3e553cf6f20f7f1937969a2c5f0cf63b3912de0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.9/fist-x86_64-apple-darwin.tar.xz"
      sha256 "9033d5b65712114aa98e6ebb61a933136a753455517c9bc451f6e7fa8e92c71e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.9/fist-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "05db46761fc6f4bbce6b183c22504c6709ff2beca57ec8fcaa6d912684704aed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.9/fist-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bcb1037e47cd8d18a1dbd9ed7f538996bcd60e0edc9ba5763e305acd8103425b"
    end
  end
  license "AGPL-3.0-only"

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
      bin.install "fs"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fs"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "fs"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fs"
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
