class Paradev < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.0.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-darwin-arm64.tar.gz"
      sha256 "9802385162bb593bba1e5845a3bf0bc5defd49c46ecf573ec766f6379e1aec5c"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-darwin-x64.tar.gz"
      sha256 "097aefb21d557c14a94508c3fc6e8f5f88be76ad6a227416c1b1dcf2220ee21f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-linux-x64.tar.gz"
      sha256 "5755a31a1dd061dbb82dc5760ce936caf47c0e5026a575590eb7d16452d64c01"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-linux-arm64.tar.gz"
      sha256 "9fe6b6d493ca21e33516a9654db9c21c56653f9f5181fb19573224c21fe40795"
    end
  end

  conflicts_with "paradevai/tap/superset", because: "both install the `superset` and `paradev` commands"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/superset"
    bin.install_symlink libexec/"bin/superset-host"
    bin.install_symlink libexec/"bin/superset" => "paradev"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/superset --version")
    assert_match version.to_s, shell_output("#{bin}/paradev --version")
  end
end
