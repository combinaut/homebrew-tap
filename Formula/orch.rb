class Orch < Formula
  desc "Agent orchestration tools"
  homepage "https://github.com/combinaut/ai-agent-orchestration"
  version "1.6.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.1/orch-aarch64-apple-darwin"
      sha256 "df5226cd93a568f3012302d5fbc3b86d5b03d8d13863a0365a317639b94f9b55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.1/orch-aarch64-unknown-linux-gnu"
      sha256 "2f05dc6e46bc27963694c009b464d08243980713b6b009f8415f7d3c45416cc9"
    end
    on_intel do
      url "https://github.com/combinaut/ai-agent-orchestration/releases/download/v1.6.1/orch-x86_64-unknown-linux-gnu"
      sha256 "02a6a2402cb19cd8b383aeefd4bb78b297272c78639c2aa511f174de4b474952"
    end
  end

  def install
    bin.install Dir["orch-*"].fetch(0) => "orch"
  end

  test do
    assert_equal "orch #{version}", shell_output("#{bin}/orch --version").strip
  end
end
