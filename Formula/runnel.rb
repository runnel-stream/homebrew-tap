class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.0"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.0"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.0_darwin_arm64.tar.gz"
      sha256 "9e5eb841bf34f8c1fb2938a3f64655f41c4204800797023aca0792f16e81f019"
    end
    on_intel do
      url "#{base}/runnel_0.3.0_darwin_amd64.tar.gz"
      sha256 "138bc28e4e2905837d24099d5a82478c1babac15755688e1e1b9019a1ac055c6"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.0_linux_arm64.tar.gz"
      sha256 "ae02c6d6ca500a8c3395525b8f4d29484fdf34bc1959f2c50dabd3b2546ce78e"
    end
    on_intel do
      url "#{base}/runnel_0.3.0_linux_amd64.tar.gz"
      sha256 "7d2d9cbfdaddfb67e288015372a78efcaa42c1bd86dbab6967c4ebc6a9c65b8c"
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
