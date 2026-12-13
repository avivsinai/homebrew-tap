# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.0/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "58da414d233fd6625847e5a6d4e96cda1827c4b7695405d0d5f2f9a714b58516"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.0/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "2b253b2460c07a884710c4577b24263abded3f646a077bcbcf5b3cb359fe47c4"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.0/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a491ce7de740e6ff5c62207194d6d60bf0a27cbd352ff52372f99970fa5eec3a"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.0/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25494642e6eca5c9df92b586e51bf7f73b2027bdd52123dd7552005958b7ef71"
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
