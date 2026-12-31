class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.11"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.11"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.11_darwin_arm64.tar.gz"
      sha256 "9da4ee9bcde40eef50e0572ef891e437f43ba7155a526ff90935838d9d65dc00"
    end
    on_intel do
      url "#{base}/runnel_0.3.11_darwin_amd64.tar.gz"
      sha256 "b07ad96a47cb5648a3a060fe0dcfb6129ad086fbb2055fbc3e14a26d655e4fe9"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.11_linux_arm64.tar.gz"
      sha256 "e4316cfa9bdcdbbfe027df67c8612b0e9998143e744783909099be29cbcd55dc"
    end
    on_intel do
      url "#{base}/runnel_0.3.11_linux_amd64.tar.gz"
      sha256 "2bee760e2986637cfbfa81abe8147580f7d449598fd4e085d4240e01096fe5b7"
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
