class Anycloud < Formula
  desc "Run AI workloads on any cloud account to find the cheapest GPU"
  homepage "https://anycloud.sh"
  version "0.1.85"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.85/anycloud-darwin-arm64.tar.gz"
    sha256 "a646278c8407082838bd9e6ef801f0e0ecb8053fb66b2bc8ae6d7dd2d13fd57f"
  elsif OS.mac?
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.85/anycloud-darwin-x64.tar.gz"
    sha256 "34f0465d569c762302894d86cae8de08a42b6ecc21c26326d7aea81d17279798"
  elsif Hardware::CPU.arm?
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.85/anycloud-linux-arm64.tar.gz"
    sha256 "47cc42d3629949f71e7cf935fd7752900f065af5a2e41ecb32e64dc76489379a"
  else
    url "https://github.com/anycloud-sh/releases/releases/download/v0.1.85/anycloud-linux-x64.tar.gz"
    sha256 "988a2e882daa12c65d6f9013fce9d499d6da590a5b1f788ad873c44124f9d08b"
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
