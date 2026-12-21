class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.18.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.1/nit-darwin-arm64.tar.gz"
      sha256 "754a57f2274af7e23a7a4fb91ac0eb133e97fbe1e229a4866ee04dc6713a9dfb"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.1/nit-darwin-x64.tar.gz"
      sha256 "08958d25cf0a93fe5f66a1acdb626c9fdc58a728ef8bb5e9fc9a1a5695484d13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.1/nit-linux-arm64.tar.gz"
      sha256 "c09cd6e0721fc8e61825b279b63c3b3903534002bc1f81b7c61bdda18323dccb"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.18.1/nit-linux-x64.tar.gz"
      sha256 "9f4d6cdcc27ee972ecf52264db38c0a4595250f77134c2fe4b882ad3bea60b22"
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
