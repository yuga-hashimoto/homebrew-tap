class Testslim < Formula
  desc "Compress verbose test & build logs by 80-95% for AI coding agents"
  homepage "https://github.com/yuga-hashimoto/testslim"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.3.0/testslim_0.3.0_darwin_arm64.tar.gz"
      sha256 "55dfc5643419e914b7e7ecbbb80d37fc30dbab85e884b086bd11ad6fc181c1b4"
    else
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.3.0/testslim_0.3.0_darwin_amd64.tar.gz"
      sha256 "6228e93d439c4c8713fa5dc37fe0f03aed9bbaec7b05dd073c0e5f16884bba62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.3.0/testslim_0.3.0_linux_arm64.tar.gz"
      sha256 "15056bdae7657e60991bde855ee6be3d6b93ef7b87b7e4c88892184cb1fa0cec"
    else
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.3.0/testslim_0.3.0_linux_amd64.tar.gz"
      sha256 "8cf50a5f791f50d6e935d805b8284500fb5099b743ad75e0508b8d245aa4b1ae"
    end
  end

  def install
    bin.install "testslim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/testslim --version")
  end
end
