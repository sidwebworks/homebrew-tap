class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.19.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.0/nit-darwin-arm64.tar.gz"
      sha256 "4823a515455c3ec9047835b9b0513f2f5a9863baa3b56603656e1dcc751c985a"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.0/nit-darwin-x64.tar.gz"
      sha256 "205981da390cd4556268102ac46f0b78c0cc9e92adde0fad02961e44945e09c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.0/nit-linux-arm64.tar.gz"
      sha256 "2212323607264625a2f8700317ba6b1bb6ff26f8722123b34a35593f80706b94"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.19.0/nit-linux-x64.tar.gz"
      sha256 "affb5a4b07081d1c5d24867676b7f996849343167c75b3dd66e691245af21e79"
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
