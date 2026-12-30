class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.7.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.7.0/orch-aarch64-apple-darwin"
      sha256 "fde02b7eaa45d0c3c00522f7b3af859491c1e903c9234190979e8178a95c9ab2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.7.0/orch-aarch64-unknown-linux-gnu"
      sha256 "487939d0529cfad5ceac1a10be282f87ecc312ffde077df09b60a544229d6b09"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.7.0/orch-x86_64-unknown-linux-gnu"
      sha256 "ec39303e7dac708bc5b718e4110b72cbc68d265d557e64238751a34a41fbeadd"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
