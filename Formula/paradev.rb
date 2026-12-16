class Paradev < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.0.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-arm64.tar.gz"
      sha256 "31609206f84b00ed8f2c0dd777efdd36111d746119680f89215777ac5795944c"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-x64.tar.gz"
      sha256 "94d5331aa523fa7c56266fff3ecc861de2fd1dc52c9e6e98b85d6f32bbb9aa7d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-x64.tar.gz"
      sha256 "a3b9674764bbaa0e5f7da848700092aa867456c44c0bdbcdf7a49f53df261743"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-arm64.tar.gz"
      sha256 "1dae1f1ff5c484623176ae093a17bc23a19eea0e146e2d657621201377661afb"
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
