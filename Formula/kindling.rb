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
  version "0.5.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "08be1b3607f6aad5b214ce6faf77041d94fdd3b14649aa1fe2239b1b869ba489"
    end
    if Hardware::CPU.intel?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "be56ccd057632d3000444f204b363112ab88c07c251eeeacadb4bfc774a2dd72"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa29c9ac092c7a2f31b6c9dd964c4c1af86efa9d4c68616a07fdb0a4c2519abd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/eddacraft/kindling/releases/download/v#{version}/kindling-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e35aac6ba1f9d31f03a03bff20bd20aa0eb833ba046b9fc3e03a28b94c5ca00"
    end
  end

  def install
    bin.install "kindling"
  end

  test do
    assert_match "kindling #{version}", shell_output("#{bin}/kindling --version")
  end
end
