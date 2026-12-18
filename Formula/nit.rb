class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.17.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.1/nit-darwin-arm64.tar.gz"
      sha256 "910e333bb2e8db76059dba8eaf3625075bbf080d82a61e97b7d42c87484a9dc1"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.1/nit-darwin-x64.tar.gz"
      sha256 "486d6bc81c296fc45fc8d4026dcfd868774c7efea1f871982d4f3b1d53572967"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.1/nit-linux-arm64.tar.gz"
      sha256 "675b09ab00452923d3a280553f23e07f0520993ba54482f9040650f0b05bd4c2"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.17.1/nit-linux-x64.tar.gz"
      sha256 "a7e9a7a20f4f5c453d2356264841d91f62df119d9edae4584a1652d96b8b675b"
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
