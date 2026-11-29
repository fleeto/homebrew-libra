class Libra < Formula
  desc "AI agent-native version control system with Git on-disk compatibility"
  homepage "https://github.com/libra-tools/libra"
  version "0.30.767"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.libra.tools/libra/releases/v0.30.767/libra-darwin-arm64",
        using: :nounzip
    sha256 "3a94763eff098aa3e08447e8306759db94e3a185f71b1d61bb676b9fabde9091"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://download.libra.tools/libra/releases/v0.30.767/libra-linux-amd64",
        using: :nounzip
    sha256 "b513377f7af490aac60ba35f1198f8f92305946c2c891051a193139b3d4c800b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://download.libra.tools/libra/releases/v0.30.767/libra-linux-arm64",
        using: :nounzip
    sha256 "59faca460a99213b2008510dc5153c03bf30dd9bb2bfc680f01eaa4aadf93f47"
  else
    odie "Libra does not publish a Homebrew binary for this platform yet."
  end

  def install
    binary = Dir["libra-*"].first
    odie "Downloaded Libra binary was not staged" unless binary

    chmod 0755, binary
    bin.install binary => "libra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/libra --version")
  end
end
