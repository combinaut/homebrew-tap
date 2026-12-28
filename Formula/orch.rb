class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.4.0/orch-aarch64-apple-darwin"
      sha256 "8b0e720c9d073aa7025789a8b3f7deb6c7876f8778b0543a692d24110ca959be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.4.0/orch-aarch64-unknown-linux-gnu"
      sha256 "3ba8edfaf6b49d38604dcb0bf0b95d2b621bd303c588e1e702a832fab0ccdbc1"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.4.0/orch-x86_64-unknown-linux-gnu"
      sha256 "769679e02ece130d12b6293a44b0f580d29f0e68bc38a02b82e5d67ff37692af"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
