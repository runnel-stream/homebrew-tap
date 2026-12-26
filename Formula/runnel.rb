class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.2.0"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.2.0"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.2.0_darwin_arm64.tar.gz"
      sha256 "fd00017699fbd0cc300590f0b0bcf09e7d5f924490f9e1ee85db28de8556e308"
    end
    on_intel do
      url "#{base}/runnel_0.2.0_darwin_amd64.tar.gz"
      sha256 "ee093642f8544b5d7b5149176c1ee3e6ca35b039b7c28b337b6bcdcf07353a7d"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.2.0_linux_arm64.tar.gz"
      sha256 "9fa53226acdceb408291010d3791253df0d1c6a7fe96a395614905e4f7e88a7f"
    end
    on_intel do
      url "#{base}/runnel_0.2.0_linux_amd64.tar.gz"
      sha256 "b3b6a2851d5d43a96aa40acf8eba9003f08f9f5c71f31db297d59bf3d25034a2"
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
