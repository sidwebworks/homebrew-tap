class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.18.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.2/nit-darwin-arm64.tar.gz"
      sha256 "044c762d43b24dec938459e1ecdb3e14465cd492ecd0d4c0db661eba7c6d0ed7"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.2/nit-darwin-x64.tar.gz"
      sha256 "e5ec7c359eae9013ec73b3658b351aecc635dc48722745a80003a5e70dbd8182"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.2/nit-linux-arm64.tar.gz"
      sha256 "2c16d4636e229a3614ee2c392ff5ca67d60dfc4e829614751ace545c9789baf0"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.2/nit-linux-x64.tar.gz"
      sha256 "0c36b498e0a644aa2762055fe381954699042733ea6a9ec83130f962d597c12c"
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
