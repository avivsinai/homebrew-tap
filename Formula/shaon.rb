# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.4/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "e2b8bee40e077730e46cef1f68cdbbbaad1baa15933c68a62be82aa5b0b8e4be"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.4/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "340da2a43655ce1ea61ee488db3dd9663be167d3e1e1e785e78f92d3bb275d74"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.4/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61830b3d888483b60ce663ec8675ce6deb84f56ae3eaab356532b412029ef74b"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.4/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "388b16349b333598daf14eaa86e641075fcfa694377e408882faa57aaeef6cd0"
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
