class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.5"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.5"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.5_darwin_arm64.tar.gz"
      sha256 "f3444d3858030dab130c9ba5027d678fb268c9841788f276986f24815d4e4e61"
    end
    on_intel do
      url "#{base}/runnel_0.3.5_darwin_amd64.tar.gz"
      sha256 "fb3e851f22289086b5eb2ef48d10d1820a82749a0655d8db6b673a9f002b2b4e"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.5_linux_arm64.tar.gz"
      sha256 "fd7a746cccf94c3d0e6e244ebbbfd6234b246b79f40b313d8525d2daf6307f4b"
    end
    on_intel do
      url "#{base}/runnel_0.3.5_linux_amd64.tar.gz"
      sha256 "ae733cbfee00cc6c21f5038d3462a7c6e9aeb9115afaf6b7ba5914f2656820c8"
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
