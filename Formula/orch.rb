class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.9.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.9.0/orch-aarch64-apple-darwin"
      sha256 "3f48d16f2adfc6628e156bf17851a1d9195c0ebf04cea3933700a4609be96ab4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.9.0/orch-aarch64-unknown-linux-gnu"
      sha256 "96478a58370ab102eeca5adc70989dd64eff0743ae6dc02739424c7fd5a80a2f"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.9.0/orch-x86_64-unknown-linux-gnu"
      sha256 "862fddddafdde28a65a2d742843e274777a95de3421d0a2eda4de5e3e33db2b4"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
