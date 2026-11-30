class Nit < Formula
  desc "Keyboard-first local code review, with Claude as a second reader"
  homepage "https://sidwebworks.com/things/nit"
  version "1.13.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.13.0/nit-darwin-arm64.tar.gz"
      sha256 "69bbf529bb844e42f907a2a59ee63d4f2d6f8aeda469809c4580f637660caa49"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.13.0/nit-darwin-x64.tar.gz"
      sha256 "12b7a788868053345cc3f3749cd7e2083d3428d7053ffde4fa2125ead3945f25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sidwebworks/nit/releases/download/v1.13.0/nit-linux-arm64.tar.gz"
      sha256 "51acb6bdbb36ff285813bf227fb6b3b714cb278094ff45a377ed7b1db99a606e"
    end
    on_intel do
      url "https://github.com/sidwebworks/nit/releases/download/v1.13.0/nit-linux-x64.tar.gz"
      sha256 "8b55602ebda0c9870edabe8c6ef8f9db12952ef8295fc7286a260af36e616a7d"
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
