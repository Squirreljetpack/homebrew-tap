class Fist < Formula
  desc "F:st: fast, extensible terminal file manager"
  homepage "https://github.com/Squirreljetpack/fist"
  version "0.0.10"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.10/fist-aarch64-apple-darwin.tar.xz"
      sha256 "0b1df6e8f7ea175be47473d04e87aad8923b99e663fe517ce154bb4994d57cff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.10/fist-x86_64-apple-darwin.tar.xz"
      sha256 "ecb48f2b4da7ac845f933c66f6de988378f27f8a59f49389a44be9818ace694c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.10/fist-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "896b80ca11bb9c585ce081cc7bf3a18823af6f5736dbf3631c5494e06675d816"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Squirreljetpack/fist/releases/download/v0.0.10/fist-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "60cd87f897ed5d7ed7c0a492e2d61dc747db3fafcfe1df1d15f7bc41278c0481"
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
