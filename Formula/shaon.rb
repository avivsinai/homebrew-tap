# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.0/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "51e31108ce2e50c8cf4d073ae2687e0bd7a0b4d884f06bfa58f01eadb74eb4a3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.0/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "ba4869e8cd3c1f4e08b379e69a52a347fe5b40782bd94c9acbd1d077accbc1d3"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.0/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7937aa2dca8eacb3819db0ce183d577a1b9b83ea87f9bb669e1fa129c1bcaeb5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.15.0/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d7104b5bde3cc7a24484d6a2be23e3f5aaec2fe8b6ca2e6b9e8d28f626711e0"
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
