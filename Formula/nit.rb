class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.15.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.0/nit-darwin-arm64.tar.gz"
      sha256 "84ae12884d3b6c38c8a65b2419b9206b01340e34c3506777c6b02fe10a3f28c3"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.0/nit-darwin-x64.tar.gz"
      sha256 "1db30fad36d24d11fb8da1a8e5fd1c6ee72608e190fb16da8fa70c7d41b7bef8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.0/nit-linux-arm64.tar.gz"
      sha256 "6d5b8049b70c607c0e4b2063806c0df837b07716c4a99d6caa3aaef80871afcb"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.15.0/nit-linux-x64.tar.gz"
      sha256 "2b3312460c4687f8fbb56c4ef13453dfc6b73545090a35d176e0397b2605a96b"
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
