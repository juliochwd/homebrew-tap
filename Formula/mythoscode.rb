class Mythoscode < Formula
  desc "MythosCode, a coding agent for the terminal"
  homepage "https://mythoscode.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.0/mythoscode-darwin-arm64"
      sha256 "d2a04b90f0a2515024156c7e18db635a2e7adc235716b919509eca81c5508d5b"
    end
    on_intel do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.0/mythoscode-darwin-x64"
      sha256 "a4ee8b75fdc2f005ddb58b57eb554e9ea1133025cf16dbc801be66113c12befd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.0/mythoscode-linux-arm64"
      sha256 "57cb6a6a09aa6958cabf342613c4c79f47b0c78053b8ab24824407fb59a06f80"
    end
    on_intel do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.0/mythoscode-linux-x64"
      sha256 "4cd9674a9ea6119a1654b0240e2b3cb0c31c8348596264a88722e80d9ee43ce2"
    end
  end

  def install
    target = if OS.mac?
      Hardware::CPU.arm? ? "darwin-arm64" : "darwin-x64"
    else
      Hardware::CPU.arm? ? "linux-arm64" : "linux-x64"
    end
    bin.install "mythoscode-#{target}" => "mythoscode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mythoscode --version")
  end
end
