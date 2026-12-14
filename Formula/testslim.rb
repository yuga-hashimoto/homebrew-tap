class Testslim < Formula
  desc "Compress verbose test & build logs by 80-95% for AI coding agents"
  homepage "https://github.com/yuga-hashimoto/testslim"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.2.0/testslim_0.2.0_darwin_arm64.tar.gz"
      sha256 "4d3bcf3d1ac438bf2fd665249e89f9253b3475c01acc5a49eda2abe3350ff27d"
    else
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.2.0/testslim_0.2.0_darwin_amd64.tar.gz"
      sha256 "0b7db7442b70ad85c140d2142bc5e19607d80c675d135bfb03fcfd956966cc45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.2.0/testslim_0.2.0_linux_arm64.tar.gz"
      sha256 "605166a5d84d3f738b52d7fc236b42392cf7cb7d9f6118d7a9dc3a52044c7151"
    else
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.2.0/testslim_0.2.0_linux_amd64.tar.gz"
      sha256 "08af0a22408717a5e7b2eb20b3cb6c8c10e8c023591265cc855082e87e25c0aa"
    end
  end

  def install
    bin.install "testslim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/testslim --version")
  end
end
