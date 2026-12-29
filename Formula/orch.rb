class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.5.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.5.0/orch-aarch64-apple-darwin"
      sha256 "a65337fc6a5c3a4850611a6a813205a48babeabf7256445cca1aee1a3c6fe8f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.5.0/orch-aarch64-unknown-linux-gnu"
      sha256 "11b2e547859b67dcf277adf1d479413031c2f3a042c562771a036438acfcd213"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.5.0/orch-x86_64-unknown-linux-gnu"
      sha256 "a0d0bb8c4b5ae6a7ae30f90a169b00d235ab763885c055d63df6f6f32fbacb0e"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
