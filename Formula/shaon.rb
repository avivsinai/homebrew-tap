# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.9/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "e72560f03ca4116126b12869c11bcb49336eb9d7e75455a04f64b2d69ad98f9d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.9/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "9f119b32f2f2cbb6dfe494fd7fbbf61606305f0583fcd00fa2acce6201b47c57"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.9/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e1ae61cd0703e5012c3d58db8ad956b2616eccf6f807e9add9980edb9ee573d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.9/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3068895a8bdacb115021f5a4646c1ed85d0c862155b4d5ca2e54b97639c9b026"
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
