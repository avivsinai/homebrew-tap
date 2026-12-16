# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.11/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "70738627b1296a6f3aaaa37d4fd4dbeafb1be063fc45a875df3b3b87d6f2abac"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.11/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "500532b208b779aa9ba2bc069b40452d5883eb591594b04d8c8242b043c5b78e"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.11/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0424c9387c79c191c97af84f8bbb55cb9c89425face780815d0624579c40e05"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.11/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c36378b1f5e8af386a4c3ba3a6096117dcb4af514f989ddf33e7259ec307cb9b"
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
