# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.13.0/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "d967cdd083839e73d1fe5fc1a9a3670b2a51f43f95101a4ee27aac1bae2c9208"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.13.0/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "be73358d2f8530c89bce90f74b9c29fcaade71b69d9c1cf966662237177e4e1f"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.13.0/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f59fc7ab8f155ca09bd6d5cdae2e0f1d45a28afc8801a92653984b9aefa12859"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.13.0/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "310fd256c1ff4901db93cfd976c60a95419f8e10aa325718754b50ef9763e95b"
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
