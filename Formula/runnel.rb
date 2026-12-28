class Runnel < Formula
  desc "Pipeline engine for Kubernetes that an AI agent can operate"
  homepage "https://runnel.stream"
  license "Apache-2.0"
  version "0.3.1"

  base = "https://github.com/runnel-stream/runnel/releases/download/v0.3.1"

  on_macos do
    on_arm do
      url "#{base}/runnel_0.3.1_darwin_arm64.tar.gz"
      sha256 "61e954b9cb8eef1aa10f2aca6a05514644121e6efc9c65cfca89c776be3d39e5"
    end
    on_intel do
      url "#{base}/runnel_0.3.1_darwin_amd64.tar.gz"
      sha256 "aee87010019c6cf178122052d4218657439df7b3b0a3134e98639207a9ffc585"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/runnel_0.3.1_linux_arm64.tar.gz"
      sha256 "8c7728f74020148169522340b753f65e304e21472215a3e466fd32bd28cfdb06"
    end
    on_intel do
      url "#{base}/runnel_0.3.1_linux_amd64.tar.gz"
      sha256 "7d25e0af06073ded3e5224d42f40a3eec9dc85b352b3014b68abcfaf36ac1b6f"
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
