class Multiclia < Formula
  desc "Terminal tools with an AI assistant and a bench to compare AI models"
  homepage "https://github.com/nickzozulia/multiCLIA"
  version "5.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickzozulia/multiCLIA/releases/download/v5.2.0/multiclia-5.2.0-macos-arm64.tar.gz"
      sha256 "e3b699bf00f876f699b5a952ad03cf5b1a3bd104f7e6b1b0442b1ceb1b516441"
    end
    on_intel do
      url "https://github.com/nickzozulia/multiCLIA/releases/download/v5.2.0/multiclia-5.2.0-macos-x64.tar.gz"
      sha256 "84240413d1bd4049c5642b1c5ab5942f9ed037830492ca917f4fbec06a301213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickzozulia/multiCLIA/releases/download/v5.2.0/multiclia-5.2.0-linux-arm64.tar.gz"
      sha256 "ba79d40140b3dc076d1ee831a0f56fcdcdc6717750606940ebf3b903bcf6021e"
    end
    on_intel do
      url "https://github.com/nickzozulia/multiCLIA/releases/download/v5.2.0/multiclia-5.2.0-linux-x64.tar.gz"
      sha256 "48b32b31f7a498c5e5beec1aa0af79fce06127e3ab8a86612dcc2b9c69f546ad"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/multiclia"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/multiclia --version")
  end
end
