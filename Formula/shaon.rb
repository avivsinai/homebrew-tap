# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.12.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.1/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "99bf0fcee194516d513be4de78b92aac61924a92a3af81f4e8194614916d37e3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.1/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "91ac9ce7f3e00ec3c77b0cde09ece8c09faff9b791c74c9aadde9bf5d4ea1bb0"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.1/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddde002225e0c908abaa902752b6ff5e8b6c8c225f679875f2b29ce4e9db61e7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.1/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1984f7448f1947b874694b35db6f1faa3ef7e4c7eabab43cabe5bc360507cc27"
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
