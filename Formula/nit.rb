class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.18.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.3/nit-darwin-arm64.tar.gz"
      sha256 "28eb5213a64b90d4d7f21fa0b0f16f484a5aed27e116829e8b0fe447d865794b"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.3/nit-darwin-x64.tar.gz"
      sha256 "cf49d5ed6b312059a0071c628e6bcc9298a149f96e9da070e083bd577fb1f833"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.3/nit-linux-arm64.tar.gz"
      sha256 "2368745222b47dd22ca083b9e876ac92da5280b61e3c69f8970d36bb6f1fb419"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.3/nit-linux-x64.tar.gz"
      sha256 "622a15f66a9653e9d9851368c828a66144ac129b638a51b660d570367bc29075"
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
