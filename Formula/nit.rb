class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.16.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.0/nit-darwin-arm64.tar.gz"
      sha256 "85d562ba1bedf294b312164fbe66a098c2be62287049908570ae2e9241185600"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.0/nit-darwin-x64.tar.gz"
      sha256 "52c8ef1dd00007f279c80c18b45c85c8c7a6b3bde6c27117ff6dabc79231d6c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.0/nit-linux-arm64.tar.gz"
      sha256 "4545f2d126175fb17676a5cdf3191709a34e5b067296a590269a3bae7a2f11e1"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.0/nit-linux-x64.tar.gz"
      sha256 "62a7c7babbced6eabd291549146012ff9264eac72a873e13b91fbf45dae09c9c"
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
