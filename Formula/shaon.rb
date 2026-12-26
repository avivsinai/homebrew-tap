# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.15.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.1/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "9624eeb421e02e9f40dddb933961850ad73e70781fad12f08510e643a1534aaa"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.1/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "479b5943d2af83748ced59061d5aa9cc88156ace4472abe7bfba084409f0bed1"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.1/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08c0dcb96e6c62b4f4ebb0af6346b8a3fbd098f4c2ef0a3407c0487322ea9be1"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.1/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d20e3b1ff61eab88c59078c875fc2ee11ea15377f515ae9a5a22806c37064226"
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
