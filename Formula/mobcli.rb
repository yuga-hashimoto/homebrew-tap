class Mobcli < Formula
  desc "Token-efficient Android (ADB) & iOS Simulator CLI for AI coding agents"
  homepage "https://github.com/yuga-hashimoto/mobcli"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.3.0/mobcli_0.3.0_darwin_arm64.tar.gz"
      sha256 "094e704d6f0a667735897a4eeb369d7c970607e72a4f26d413af9060f0bb9dfc"
    else
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.3.0/mobcli_0.3.0_darwin_amd64.tar.gz"
      sha256 "5df84566b6dc00bd52fe0298b1e6d7e60fcd37ff3ad6438efb108e3961b4bb64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.3.0/mobcli_0.3.0_linux_arm64.tar.gz"
      sha256 "85e6600de93a88b4070523ded6e96c515c410a0dfb0b717437a813f80460f03a"
    else
      url "https://github.com/yuga-hashimoto/mobcli/releases/download/v0.3.0/mobcli_0.3.0_linux_amd64.tar.gz"
      sha256 "aca23fc47dba98e1b70c60ed1cad7e1736ee03e089581da6869779830388051a"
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
