class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.14.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.2/nit-darwin-arm64.tar.gz"
      sha256 "f2d8c9546af4973b3cd2f978ae009665e78419b31940a24b0c1dfe48038e9afe"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.2/nit-darwin-x64.tar.gz"
      sha256 "f1a6030c8038a3a7362fe4ca6ec1be357d12759af75926df2e68e085814b7381"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.2/nit-linux-arm64.tar.gz"
      sha256 "b67b026e44e5557f15edaec6b43950216e13f6ffa838b60eb4085d6e19f48567"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.14.2/nit-linux-x64.tar.gz"
      sha256 "0dbe2e6023cd1bd6694795e85e7fe514fbe0042c45209f2e7b5700270a6da820"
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
