class Anycloud < Formula
  desc "Run AI workloads on any cloud account to find the cheapest GPU"
  homepage "https://anycloud.sh"
  version "0.1.86"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.86/anycloud-darwin-arm64.tar.gz"
    sha256 "af246bcb2cf23718e6a3ad368487251c647d6e225dcaaedda6697acc9fec01ee"
  elsif OS.mac?
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.86/anycloud-darwin-x64.tar.gz"
    sha256 "50cbb375652e60b2ee5c686de5f36d4834ccdb94a4835cdedbbd439cff0526de"
  elsif Hardware::CPU.arm?
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.86/anycloud-linux-arm64.tar.gz"
    sha256 "1cd99a7305ccdf09e132e9c8c27b8da14613ef7bc360bce47c9e954a6f97b8c1"
  else
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.86/anycloud-linux-x64.tar.gz"
    sha256 "f1b1976bab4836ef97ef67d038c34d7e951efeddfa3770ca4e2c13c94848e6c7"
  end

  def install
    bin.install "anycloud"
    prefix.install "LICENSE", "NOTICE"
  end

  def caveats
    <<~EOS
      If a local API server is running, run:
        anycloud upgrade
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anycloud --version")
  end
end
