class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.22.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.22.0/nit-darwin-arm64.tar.gz"
      sha256 "2872cda848b22d79a3319c8b055821f2a9c9e686dfc1af8f660afa16e7d60199"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.22.0/nit-darwin-x64.tar.gz"
      sha256 "07a2308793ab766c05cd20db11722f97a6743a0e1426c2bca3a423a51961cd84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.22.0/nit-linux-arm64.tar.gz"
      sha256 "d21362869cc2a8f6c059f187b20b200bbb2b6955a4253f2911da863d07b2203d"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.22.0/nit-linux-x64.tar.gz"
      sha256 "5be5cbbe5f431cd3ef61ca2eb838aede56a2fc3552a5ee392a3dc68e83d18ce0"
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
