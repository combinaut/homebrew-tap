class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.6.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.2/orch-aarch64-apple-darwin"
      sha256 "7d4ea1dd2c08f5ea8c70c676961316d8d33ace6f5d85e6040d3ed255f6d57c03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.2/orch-aarch64-unknown-linux-gnu"
      sha256 "63ff4b237c0d74f26734bc30e8126a05665993b0e8c74352c412c803d8c5f327"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.2/orch-x86_64-unknown-linux-gnu"
      sha256 "139d2940b395e59b863067453ea8e327cb2aae51f3451f225205d31e78213790"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
