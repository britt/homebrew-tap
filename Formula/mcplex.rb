# Written by scripts/homebrew-formula.ts in britt/mcplex, and committed to
# this tap by the mcplex release workflow on every version tag. Do not edit
# it by hand: the next release overwrites it.
class Mcplex < Formula
  desc "MCP proxy that handles OAuth for your agents"
  homepage "https://github.com/britt/mcplex"

  on_macos do
    on_arm do
      url "https://github.com/britt/mcplex/releases/download/v0.0.1/mcplex-darwin-arm64"
      sha256 "bb50571dd9ba5e16940988034b42f07f20e5b9f00a9a5fde81be4aaebcefc4ea"
    end
    on_intel do
      url "https://github.com/britt/mcplex/releases/download/v0.0.1/mcplex-darwin-x64"
      sha256 "d9226b40789a5acc6026bdf4487c807bfa7756e5094dfe106a8f0d05d8d76513"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/britt/mcplex/releases/download/v0.0.1/mcplex-linux-arm64"
      sha256 "f540c7d8d0295ff98766e742fd7352d5cfa93225d32b77941ff6318dd76bf087"
    end
    on_intel do
      url "https://github.com/britt/mcplex/releases/download/v0.0.1/mcplex-linux-x64"
      sha256 "dd0932ba7f6e0e1533d10e36cda3e539cc605a94630f8096cf54937695b82a56"
    end
  end

  def install
    binary = Dir["mcplex-*"].first
    odie "the download holds no mcplex binary" if binary.nil?
    # A download that is not an archive is staged without its execute bit.
    chmod 0755, binary
    bin.install binary => "mcplex"
  end

  test do
    assert_equal "mcplex #{version}", shell_output("#{bin}/mcplex --version").strip
  end
end
