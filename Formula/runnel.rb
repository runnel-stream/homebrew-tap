class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.9"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.9"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.9_darwin_arm64.tar.gz"
      sha256 "0af24d6ed9b71e0b00bd4a9ca6be93b86105d567ad63835a2b0459b165fa9a51"
    end
    on_intel do
      url "#{base}/runnel_0.3.9_darwin_amd64.tar.gz"
      sha256 "45703e0b4113f178f64a49b1cf61047e405e9a618519b9ed1e251eaf5c0ab65f"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.9_linux_arm64.tar.gz"
      sha256 "15014bef6073ede70a41564cc8ec82df9e0403c0a1901d502a99482347121d8b"
    end
    on_intel do
      url "#{base}/runnel_0.3.9_linux_amd64.tar.gz"
      sha256 "12c0787dbc4c4ee578872c086b11261ef8377251f6e4881c7914bfa1e2054332"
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
