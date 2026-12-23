class Mythoscode < Formula
  desc "MythosCode, a coding agent for the terminal"
  homepage "https://mythoscode.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.1/mythoscode-darwin-arm64"
      sha256 "9453b5989447af8aa2caee29a9b381d1a3765ee02a4af6b54f21045582505f01"
    end
    on_intel do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.1/mythoscode-darwin-x64"
      sha256 "0d421d004179901920c8a7329ac2eab4c0ba59c99b0e671fd52a15a19161b2e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.1/mythoscode-linux-arm64"
      sha256 "e720e0459ead631179f86474b8dc0ac9c68eee5bfa2fab88d57363babf33ddbc"
    end
    on_intel do
      url "https://github.com/juliochwd/mythoscode-releases/releases/download/v0.2.1/mythoscode-linux-x64"
      sha256 "6407baddf3e0206d015f89a546438e46f79a6b5c637b3a860c191b747a7e900c"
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
