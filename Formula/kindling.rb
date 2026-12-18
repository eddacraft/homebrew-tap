# Homebrew formula for kindling.
#
# Publishes alongside anvil in github.com/eddacraft/homebrew-tap (Formula/kindling.rb).
#
#   brew install eddacraft/tap/kindling
#
# Generate version + checksums: ./scripts/generate-homebrew-formula.sh vX.Y.Z --sync-tap
class Kindling < Formula
  desc "Local memory and continuity engine for AI-assisted development"
  homepage "https://github.com/eddacraft/kindling"
  license "Apache-2.0"

  # Bump per release (bare version, no leading "v").
  version "0.5.1"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "86c11d33b867b5a7116fdf9328fcdf064c94f135bdeedd486982a429d4a5c6d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "38fc94f5f0e613df75daf1890b5d2a8c1be9994f966648c88d5db19f43345662"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eeeb930675ec2a05b3e818051f2114ffd1575a0c0778a09a634f2889b1656ae3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5595bd5a8773e94b902c43be9d2584475cf8932bbcf84654666457a48c48ee0d"
    end
  end

  def install
    bin.install "kindling"
  end

  test do
    assert_match "kindling #{version}", shell_output("#{bin}/kindling --version")
  end
end
