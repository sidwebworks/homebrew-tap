class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.14.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.1/nit-darwin-arm64.tar.gz"
      sha256 "4efe83aab223b9f5699d576081ce4c3b996c8cfaabcc5c35db9a64481aa372a3"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.1/nit-darwin-x64.tar.gz"
      sha256 "dfaa68693d2902bf088886d7c0315258144f3a1b58f8eab5b4f4a1e904966008"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.1/nit-linux-arm64.tar.gz"
      sha256 "140885b8df0ed85606761180842b2b063f681fcd86b2e9f8c43be1d615d1344c"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.1/nit-linux-x64.tar.gz"
      sha256 "6160132def4a9acbdc9a7ce866f3441c15a8fee7da70cdfb252565c33613a907"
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
