class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.2"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.2"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.2_darwin_arm64.tar.gz"
      sha256 "61125b159a66e396ca60ffb5e02c591e6ba5e3ba69679a0c5f8626f13e4687e5"
    end
    on_intel do
      url "#{base}/runnel_0.3.2_darwin_amd64.tar.gz"
      sha256 "d11c022c1c28eac73e80a94a88af385091a6270c87ade838de8d97fbd5ea3aaf"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.2_linux_arm64.tar.gz"
      sha256 "3e1c221f75b490cdba28749b836355e3e3c48cdb626984a4d3f3143f7138ffef"
    end
    on_intel do
      url "#{base}/runnel_0.3.2_linux_amd64.tar.gz"
      sha256 "b686ad6a69ef6ac2e1f7579f016d1851f16f5d191de7fc2ae553ece084e7a8de"
    end
  end

  def install
    bin.install "runnel"
  end

  def caveats
    <<~EOS
      Start Runnel on this machine (needs Docker, 4 GB or more given to it):
        runnel up
    EOS
  end

  test do
    assert_match "runnel v#{version}", shell_output("#{bin}/runnel version")
  end
end
