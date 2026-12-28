class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.3.1/orch-aarch64-apple-darwin"
      sha256 "b8652eadb58dd3af6506531ed6647dc17ac11a3e3a13293a2f0a9b1c67f93bfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.3.1/orch-aarch64-unknown-linux-gnu"
      sha256 "1657675a2f5a4dc46ed12b9d862fb07930fc87570c5b59af810086bd109446a4"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.3.1/orch-x86_64-unknown-linux-gnu"
      sha256 "52c3c190e9a70bb9e6d7158dbb3e2efe79b578fcf26809b138a10ebde5f44164"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
