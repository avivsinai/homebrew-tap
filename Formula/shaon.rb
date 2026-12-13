# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.3/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "0b266a24735a7d0690d34513f65568bff1413f791a46da9b3d74ab9ea2159cac"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.3/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "4ed818ebc752967dd67b4732d7d8111e67f71ab27d88df581f85eb4408dd46a7"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.3/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29efa558f86f65c0f9f3b7674ea1c6ad37743b9d106191039076be5348f6b944"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.3/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45a60fd848395ea5b12ffdb0aef441caf2399fcbb2ac5ded9d5b1474ffbd77cf"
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
