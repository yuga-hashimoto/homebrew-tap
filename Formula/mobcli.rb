class Mobcli < Formula
  desc "Token-efficient Android (ADB) & iOS Simulator CLI for AI coding agents"
  homepage "https://github.com/yuga-hashimoto/mobcli"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.2.0/mobcli_0.2.0_darwin_arm64.tar.gz"
      sha256 "d0ec1478ec6b06659514f31f89b53605f564fa9052e15bd99392b0fc13d1b95a"
    else
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.2.0/mobcli_0.2.0_darwin_amd64.tar.gz"
      sha256 "7a4e1a6695958a3f07862a0b4cafb71a0fc9ee43d8cc33d96cd9a0ef50aebd5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.2.0/mobcli_0.2.0_linux_arm64.tar.gz"
      sha256 "b1a89b90739dea5d373d3cd1270b8698ecc1088c265f240881f1499f5ed9e7b1"
    else
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.2.0/mobcli_0.2.0_linux_amd64.tar.gz"
      sha256 "a74ca7f3f29f51218e3e129c1aad46a715e5d4134ff35af5edf5f62ac5e846ea"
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
