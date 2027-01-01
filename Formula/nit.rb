class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.23.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.23.0/nit-darwin-arm64.tar.gz"
      sha256 "c189942f806f4f43aff7623297db37dcf9f984e58f3bea5123cab52f01f11be0"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.23.0/nit-darwin-x64.tar.gz"
      sha256 "15b6b35c3583e10cc38e3239657e03aeca9fd495f1ed48bc90e8384834bb7faa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.23.0/nit-linux-arm64.tar.gz"
      sha256 "ecfd459baa74b8903dc67b31f3e23a13ec23de1d6c78d7fa165e8b049f21b422"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.23.0/nit-linux-x64.tar.gz"
      sha256 "02e06557e900e68f92fd75fe1b0b95e67bb631b39092379badc29f5e7ddf6080"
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
