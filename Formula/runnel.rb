class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.6"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.6"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.6_darwin_arm64.tar.gz"
      sha256 "85cd2366e339bd8cba017de2fe78d2bd318732ce1307a35d83bba341fda2321c"
    end
    on_intel do
      url "#{base}/runnel_0.3.6_darwin_amd64.tar.gz"
      sha256 "ff8404d584255cacc0732d59f2893b605cad06a265147a13df53400c8f3bb46a"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.6_linux_arm64.tar.gz"
      sha256 "8cdcffeabe4cb459d7a7950211a3d9028f5bc13c60cd21532eab84fa58071f1d"
    end
    on_intel do
      url "#{base}/runnel_0.3.6_linux_amd64.tar.gz"
      sha256 "e3fa567f62db336906a801c98bc2dec7bee85328c7d7d8c6d3ce2e1f2f24786f"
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
