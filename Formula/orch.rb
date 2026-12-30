class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.6.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.0/orch-aarch64-apple-darwin"
      sha256 "40b07d744187e9fe915497696a4d26b0d33c4720a1c1faf23a0357161919b825"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.0/orch-aarch64-unknown-linux-gnu"
      sha256 "f1ab3b6ca97e14f4be92e1d30ad74d8347d874653902e3e1716e70278d1a8063"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.0/orch-x86_64-unknown-linux-gnu"
      sha256 "8355d58da22f18683d8e7d40be6952b1869e784910b9dbb3e2e478f9a64a5abd"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
