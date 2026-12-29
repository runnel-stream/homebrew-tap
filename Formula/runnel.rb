class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.4"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.4"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.4_darwin_arm64.tar.gz"
      sha256 "f705a2ed35fd1ee5475ba40e72415db9ef0240783141bfaab2df431935e589d3"
    end
    on_intel do
      url "#{base}/runnel_0.3.4_darwin_amd64.tar.gz"
      sha256 "e7c68d2bb48a9bc5bda41613aaf64c2c35eb0779a8e7fff5e8e2f3b43983ac75"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.4_linux_arm64.tar.gz"
      sha256 "da96a5997a440af417d4b5cfe832f7daacfad6e590a48f5ffd305d819bde7aff"
    end
    on_intel do
      url "#{base}/runnel_0.3.4_linux_amd64.tar.gz"
      sha256 "5a544f9102c6b580cae73e3629585a589605c66d48d8d00e671dd5e96f7ee58f"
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
