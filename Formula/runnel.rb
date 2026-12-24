class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  version "0.1.0"

  base = "https://github.com/runnel-stream/homebrew-tap/releases/download/v0.1.0"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.1.0_darwin_arm64.tar.gz"
      sha256 "68b4b131eb8ee6aa50bf79d52d34db36aab57791a41bdf8b043543c3a6d2525b"
    end
    on_intel do
      url "#{base}/runnel_0.1.0_darwin_amd64.tar.gz"
      sha256 "24e68613d6f9fe7a996d5b0faa89ead9567cf15996395ebb1267dcf036e1db8a"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.1.0_linux_arm64.tar.gz"
      sha256 "b3fa3db3183c9292d11b104e0b2a19f15efaae47d06cefab7c5e9d9111af44eb"
    end
    on_intel do
      url "#{base}/runnel_0.1.0_linux_amd64.tar.gz"
      sha256 "58ef685d28bfa5b39ac7b66e9b00e23cfcfdab6e8f315ea070060bf446cc634e"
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
    assert_match "runnel up", shell_output("#{bin}/runnel help 2>&1")
  end
end
