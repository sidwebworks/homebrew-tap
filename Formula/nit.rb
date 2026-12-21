class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.18.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.4/nit-darwin-arm64.tar.gz"
      sha256 "e70d49ff56ab82e14b013013dcceed721d378a089989a1a25b26981934c1da39"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.4/nit-darwin-x64.tar.gz"
      sha256 "2195bbde16d70b3ac94a5a93e8fdd99a7d52ac4167e615a7ff9494c99483af88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.4/nit-linux-arm64.tar.gz"
      sha256 "0f580d8d77d209855c4e989ac04b23793874b5796f68b43326abc0f6de2d668d"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.4/nit-linux-x64.tar.gz"
      sha256 "9e3cd211ed773b9278b84e1822c8e2ac60dfc0d7249304f9f80412295c9bee66"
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
