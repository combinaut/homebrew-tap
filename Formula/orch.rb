class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.5.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.5.1/orch-aarch64-apple-darwin"
      sha256 "81bf10ac9c51fc65864077fdacb6e99dcaa1df600c9de149da8dfa308ddbd79e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.5.1/orch-aarch64-unknown-linux-gnu"
      sha256 "3163203f161f60196b2f9969c8e8430a55e84af3c552a5db8d3b80a5c3d6bc98"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.5.1/orch-x86_64-unknown-linux-gnu"
      sha256 "4ed228fa53fa10be745159a9564004349b106ccc63ab774d34aa2f717457c1df"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
