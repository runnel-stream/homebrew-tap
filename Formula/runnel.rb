class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.10"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.10"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.10_darwin_arm64.tar.gz"
      sha256 "49ec1cc656416beebe332bde6f7868a5cc9aef1207b14723bdf2b9ee1c4255d2"
    end
    on_intel do
      url "#{base}/runnel_0.3.10_darwin_amd64.tar.gz"
      sha256 "33f4b4b8d6d8f0956450b61b735d8c17995bf3f9148c0c9904f3a85686d6701d"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.10_linux_arm64.tar.gz"
      sha256 "39d567d9847ffd34e680f644ff604e0a3a5863841907ab67d8bc0ce20e9cc803"
    end
    on_intel do
      url "#{base}/runnel_0.3.10_linux_amd64.tar.gz"
      sha256 "c63156a8304de539f97b01bdd4fa5f7fcb30d707b997053737ebdb91c5a77fd7"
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
