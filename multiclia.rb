class Multiclia < Formula
  desc "Terminal hub of everyday tools with an AI assistant. MultiCLIA 5.1 Smith-Morra"
  homepage "https://github.com/Akillot/MultiCLIA"
  url "https://github.com/Akillot/MultiCLIA/releases/download/v5.1.0/MultiCLIA-jar-with-dependencies.jar"
  version "5.1.0"
  sha256 "bc7ef9bfa607eb97b72c3c2d11d5eb80e79630b0dc4126154b42abbb994073e8"
  license "MIT"

  depends_on "openjdk"

  def install
    libexec.install "MultiCLIA-jar-with-dependencies.jar"
    bin.write_jar_script libexec/"MultiCLIA-jar-with-dependencies.jar", "multiclia"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/multiclia --version")
  end
end
