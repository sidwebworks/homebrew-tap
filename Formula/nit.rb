class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://nit.sidwebworks.com"
  version "1.20.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.20.0/nit-darwin-arm64.tar.gz"
      sha256 "24291192c24d856c9af6ceddad386dda918d25621dce2efb57c035d8e96df8f4"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.20.0/nit-darwin-x64.tar.gz"
      sha256 "367bfb5e85b2e459c2a15da97581468e93ae7762294eaa9862587534acd5b62c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.20.0/nit-linux-arm64.tar.gz"
      sha256 "29e67ee30601209ef0bf555430787895b9bc1542223d36d53244d3a654bce1ac"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.20.0/nit-linux-x64.tar.gz"
      sha256 "6ba8152da140c6cc8b455851c672f81f98a24e3d4c3b2c768b386a7975e311bb"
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
