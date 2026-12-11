class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.15.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.1/nit-darwin-arm64.tar.gz"
      sha256 "4859dd467812a1c53e0a8401db019b592fc615f73613696cc4a9c204e4e5355a"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.1/nit-darwin-x64.tar.gz"
      sha256 "3c14235b4b07ef5f97dd2d061505b331e9125b3be2e750932b1a238207cabfda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.1/nit-linux-arm64.tar.gz"
      sha256 "17c1664cc708d2d45eda759e2ff4ac5136cca78440e3bae9744954e4ad53a08f"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.1/nit-linux-x64.tar.gz"
      sha256 "530769e14d457c8c786ed47bd314262e19cda30d8ccebcc25b446c55c6026fe4"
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
