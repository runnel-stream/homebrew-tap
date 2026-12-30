class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.7"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.7"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.7_darwin_arm64.tar.gz"
      sha256 "1bd9d45ab6fdf82e551216a7e17d210c2f3657768fd7efac46d2d09d2a027278"
    end
    on_intel do
      url "#{base}/runnel_0.3.7_darwin_amd64.tar.gz"
      sha256 "b23608bfc92f09a8680c13f46418c50d6368274e6aa24de3b063a8ab9aa2c711"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.7_linux_arm64.tar.gz"
      sha256 "78d35750375fe36a1831d9a37239599de641ea31cd4dcc9f4cd5ab83ced46f86"
    end
    on_intel do
      url "#{base}/runnel_0.3.7_linux_amd64.tar.gz"
      sha256 "f3ddee67fcb0a4446445ab9a49630e0c83fa1e5d656909963d9a15dedf384942"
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
