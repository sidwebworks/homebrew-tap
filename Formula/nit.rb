class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.18.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.0/nit-darwin-arm64.tar.gz"
      sha256 "5641e3430ed50c1ef97ff598c6374a94fc675b907083c8e3c00838778323a6af"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.0/nit-darwin-x64.tar.gz"
      sha256 "e300cc9f5cec6a8eb1c610112035d67589c8bfae488c7d04322c53aeaf082f3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.0/nit-linux-arm64.tar.gz"
      sha256 "21f8160546c7e6f9812bfd139f26183a37f951d7ba889e27de3c85f4622ad12c"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.0/nit-linux-x64.tar.gz"
      sha256 "e5742b2a4b971fbb27967902ed2b981337d55c4e341af2820ffb91b190d4c1de"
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
