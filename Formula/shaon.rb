# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.1/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "2804f8c96fe21949f015849dde3ac6df798d213d6f4cc9693463639358806811"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.1/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "af092b5e5778396e54d4f5900bc328b975dedd233f63bfb616a06d129dd79678"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.1/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfb2d9cabcb8432bb865a9db1b39465a55b7fe24d09dcb31bfecabf27b74f0b8"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.1/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "602c4866d8accabaf2aa2c46d408062f49076d310607efa8f9b38a78e3d1862c"
    end
  end

  def install
    bin.install "shaon"
    generate_completions_from_executable(bin/"shaon", "completions")
  end

  def caveats
    <<~EOS
      macOS may ask you once to approve Keychain access after an upgrade from an
      ad-hoc signed build. Developer ID signed releases keep that approval across
      later upgrades.
    EOS
  end

  test do
    system "#{bin}/shaon", "--version"
  end
end
