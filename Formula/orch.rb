class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.8.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.8.1/orch-aarch64-apple-darwin"
      sha256 "d025c6300c472671e286713f862678612ddd9eef59ade47857671d6803fdbe22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.8.1/orch-aarch64-unknown-linux-gnu"
      sha256 "b8f04cf9b39b0d06f25acf0ef72c0c005eed491d28fdf02375fc37752bf84ed5"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.8.1/orch-x86_64-unknown-linux-gnu"
      sha256 "b0125dd3eaa2c3bb82db70320212a2d116864ac2f0fb37eb28cbcb8d82ec5ece"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
