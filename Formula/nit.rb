class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.16.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.1/nit-darwin-arm64.tar.gz"
      sha256 "e198e2fe6f12e14a5bd8792ca768ca1daf0b96da3fd6e204dbfad36f34607416"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.1/nit-darwin-x64.tar.gz"
      sha256 "e6dd0d79c282e0fa0b84f98092567436f3a517b758a70b653282b24d45a9499c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.1/nit-linux-arm64.tar.gz"
      sha256 "911a8852ddfa73d4761844563c34fc20d134b42d47da5ba6092624ba3f927267"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.16.1/nit-linux-x64.tar.gz"
      sha256 "276ed71ed912bbaaa3c968e7b4908c9fa2d2f0d5df0d4dc30e6bc4a66df8877f"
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
