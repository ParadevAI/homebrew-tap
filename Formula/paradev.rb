class Paradev < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.0.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-arm64.tar.gz"
      sha256 "f57f97f8c1b01c0c55c7fbcbe6c6ef21a7afe18175e11f3e72f89a40963f8367"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-x64.tar.gz"
      sha256 "157e5ae6a492a63f654d15ad1fb8dc14b1e2d841f94a2a4b79cab1c2d553d268"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-x64.tar.gz"
      sha256 "2fbb34b48097ed361e4d7dcf7f002772c14a1da2dc1eb2f529af54b095b37884"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-arm64.tar.gz"
      sha256 "7640351a9955f101f0191e8b60c1eab5a3b6a82dfe77bd53d50cc9d674060347"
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
