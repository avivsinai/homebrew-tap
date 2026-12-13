# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.2/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "7a9cbc17049fce124f6775ec9b6ad5e155aa77901c6eebcfa3a01ca958844db0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.2/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "d3a57e5718892ba2834945b3b5e06a4d21e56834edc277b2c7bbedff6d49bac4"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.2/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4efa09db04c664f05c84ff090d5f0f6418bfb07ffa00b51d8393591f09e8638d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.2/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92dfdb23f89cf3f61066f85bac7f22fff145d0e4d171c5f385e53627994ee386"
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
