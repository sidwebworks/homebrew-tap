class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.21.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.21.0/nit-darwin-arm64.tar.gz"
      sha256 "5038d4008144dc53b42199262c5f76b52411cb8d3db987b13fd6fe3d952a5819"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.21.0/nit-darwin-x64.tar.gz"
      sha256 "e5b1cee02842a6a789e04dc0c6cd76bd943842d4a4c45a3eec32c8b2a75c9956"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.21.0/nit-linux-arm64.tar.gz"
      sha256 "6e45b32495b8ec4b29bbddde6aa38c4ab5c3113e3abb74f4f61cd598f7e74d7f"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.21.0/nit-linux-x64.tar.gz"
      sha256 "709c46ae970b184658dbda642da0c45395b1411eb0cf01b5c44cfcb5cd744e24"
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
