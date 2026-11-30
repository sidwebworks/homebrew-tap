class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.14.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.0/nit-darwin-arm64.tar.gz"
      sha256 "65b1863f41de7d1952e7c9848b11e8a8f71ff30efce1b2e01ff41c34d5ac1b36"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.0/nit-darwin-x64.tar.gz"
      sha256 "e0f3e18f3990441982a4f3a0697ba9229469441c51dcf308d0e03098d966166f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.0/nit-linux-arm64.tar.gz"
      sha256 "f982cd45087ff0326d1d1e03d2b6eb311d8303388d652ea5b8b0aaec07e8f818"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.0/nit-linux-x64.tar.gz"
      sha256 "dbc8e2b4ad7e9d821ad857197a34ca36ae74759e530dbfe90e7d8f73b8eb80c4"
    end
  end

  def install
    bin.install "nit"
  end

  def caveats
    "Claude features need Claude Code: https://claude.com/claude-code"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nit --version")
  end
end
