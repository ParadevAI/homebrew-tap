class Superset < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.0.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-arm64.tar.gz"
      sha256 "189b4726cf46d85ecdd76e3d6abcd7775bc808d519bc29c9f4d9008e9dd0268f"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-x64.tar.gz"
      sha256 "2f806678a4532b9bbcaf330674f0f3f800de61f1cd5323d53b3d174667ac82e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-x64.tar.gz"
      sha256 "08849ebfc0b3bc21d8e63b2eaa1644233de4b429e6b842efefd604572c5cc10a"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-arm64.tar.gz"
      sha256 "deafcca34dc31bd2ac2c1868811e9a34072b89f6346a724cb11dc56dc39f105d"
    end
  end

  conflicts_with "paradevai/tap/paradev", because: "both install the `superset` and `paradev` commands"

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
