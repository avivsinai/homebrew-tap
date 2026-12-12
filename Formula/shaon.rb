# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.12.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.3/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "b248a1edd11320520993649183d505c1b2ed0a2b609589ad022a79d5ab14eb04"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.3/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "f552c2fda738c5a91530b55b3401dab6aab7b6c3f61b1aed399e1c87c729125a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.3/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9d7336ae1b4972428062aa7a2d8aa2ac8429cb44ad064372a29b9c809155182"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.3/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8436ae6c27832f9f09f290c76fe1f647e36fb7c02867a029db4833d15685ee8f"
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
