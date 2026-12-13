# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.6/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "53bbacd08fe937700b5a2166bb2ef596797bedf0ba32f544579e20c9cbaeb7fa"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.6/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "fc0193bb89e4ce0dda04d6b2459e9096eb985b9f5363bb2e20e73af5b2cc1c32"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.6/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b963c1b4218316171516126a22d36c516eaa16cb4feff056eea1df3ce4ffaea2"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.6/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20616f03b26b99df9dec4d808c0f60a0b3954e900889aa398f798307ae34f62c"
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
