class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.8.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.8.0/orch-aarch64-apple-darwin"
      sha256 "4a262eb4fbd96ebabac7ed734110c67013758594b08ff90e2cd7077ef6a3a29b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.8.0/orch-aarch64-unknown-linux-gnu"
      sha256 "bb01bf7b5a3d9f1eee8783fc375271ffb8f1f781e62f0070b43b6cb479b4bcd9"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.8.0/orch-x86_64-unknown-linux-gnu"
      sha256 "3427110f6d9fb2cf89ec805edba84d294e19b028ad0cf7a15a50fc45a9b8266d"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
