class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.19.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.1/nit-darwin-arm64.tar.gz"
      sha256 "61139631e8402e536a8c0160479c86acab54c497553c2ac4b74729316308a715"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.1/nit-darwin-x64.tar.gz"
      sha256 "1e99b61b013b338c5b862d23b89291e4f77a59353dbc0c0642d008a0113133bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.1/nit-linux-arm64.tar.gz"
      sha256 "8682502b9759f857545c6038d702fd4b70a080ce6d96f75f918859b381281b63"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.1/nit-linux-x64.tar.gz"
      sha256 "7df661124b909056379a80a1bca118c7a1a4b4a6c1d59f6a0c029ed8cdf745fb"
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
