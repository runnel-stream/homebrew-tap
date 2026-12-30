class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.8"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.8"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.8_darwin_arm64.tar.gz"
      sha256 "d9cc07e901f60f1ad33f8196666d98863eeba768f992c5fd4579d04488bf420d"
    end
    on_intel do
      url "#{base}/runnel_0.3.8_darwin_amd64.tar.gz"
      sha256 "9e6e78cb4c10d557244b7dc1438f95a05979b554d16930ae3257758dfd1237d5"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.8_linux_arm64.tar.gz"
      sha256 "bfbe6c4b2b91cf776bcfc50b627dd0a9b46006bc45b72927b823bd0be450c2a7"
    end
    on_intel do
      url "#{base}/runnel_0.3.8_linux_amd64.tar.gz"
      sha256 "8630241814f5e6eca48f6c7fd61da69701ccc56dfce3f7073001d194b591e747"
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
