class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.17.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.0/nit-darwin-arm64.tar.gz"
      sha256 "e65c3a987a59f6224c772d99de2da526d5e8087d69196378c9989d19a2829a7b"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.0/nit-darwin-x64.tar.gz"
      sha256 "2d62761fcc1793599561d3d681c4578de58af880914a91ddafbcfbe7e924aa48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.0/nit-linux-arm64.tar.gz"
      sha256 "1a338ff7c33fe361c1ab2d8b415a01c7bf7b8221ab091d2d5d3a637ab535c7b7"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.0/nit-linux-x64.tar.gz"
      sha256 "7a49b25511c20f8d4f8bd9a91845b6731b205e70daf2d0cf6c1da7d61992110d"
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
