class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.3"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.3"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.3_darwin_arm64.tar.gz"
      sha256 "a1c51515bbe897c883b0695839f5330a4e22ce2fe1990250dc9ad92413603f2f"
    end
    on_intel do
      url "#{base}/runnel_0.3.3_darwin_amd64.tar.gz"
      sha256 "0fdf7dbc1f667924fb91629debe52fc03e575f303d42032bd898d3ec1a91183f"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.3_linux_arm64.tar.gz"
      sha256 "9922399d833209d73997e583006f105e45384a11c5d3cae898a3c9f1d8ee984c"
    end
    on_intel do
      url "#{base}/runnel_0.3.3_linux_amd64.tar.gz"
      sha256 "8b0af48897030a5329ed4789c4bc6c34ad50ada51e6bcc3a89eda68bb298fd87"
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
