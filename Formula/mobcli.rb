class Mobcli < Formula
  desc "Token-efficient Android (ADB) & iOS Simulator CLI for AI coding agents"
  homepage "https://github.com/yuga-hashimoto/mobcli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.1.0/mobcli_0.1.0_darwin_arm64.tar.gz"
      sha256 "57fbc897cf6874f461b8ff41666ec5ac70276d94750d7512f67b109bdaaf217f"
    else
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.1.0/mobcli_0.1.0_darwin_amd64.tar.gz"
      sha256 "52e18c91927f8f3c3f49591814c25894f64384de1d2520a78466fd49e140d132"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.1.0/mobcli_0.1.0_linux_arm64.tar.gz"
      sha256 "02d900cbd3c1e775c77d14a3190da081e1a6501741b937c6fae6a9bca8fe11ff"
    else
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.1.0/mobcli_0.1.0_linux_amd64.tar.gz"
      sha256 "ad71a8d734f03d9a777d8a63c6a5281802882f80a056391e613b7ae6fbce95b6"
    end
  end

  def install
    bin.install "mobcli"
    pkgshare.install "SKILL.md" if File.exist?("SKILL.md")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobcli --version")
  end
end
