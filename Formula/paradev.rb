class Paradev < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.0.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-arm64.tar.gz"
      sha256 "e1e02a003938a5f506c706693f69da9b42d1475ee987e16a811821bb08fb0bfb"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-x64.tar.gz"
      sha256 "c7f36bff2cd666b70cb3df69a2078d7611400856282e45c2c970b829ddb8adaf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-x64.tar.gz"
      sha256 "300c5e7e07dbed85b91757c0104b0608b370ed4f8380c05da3f98c5213a56374"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-arm64.tar.gz"
      sha256 "066f4f20d0683f97ffd76cba5ae0e22d8f16b0242bb48fdf280cf6130e962cfb"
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
