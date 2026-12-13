# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.7/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "bb71792cacbd0a1a4048fb54950db52412585be1656854879fe28ab5f6f88c4a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.7/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "76a9db1dd7b7f6852f161ba1608282c5d39256c42b6561cad7aa446860ecff9d"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.7/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "079fe111b86514d4f10c9b6e83f68df395e97df05e9dbfcc864433359e171af8"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.7/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b370b9f8d87730dd8004d0d97b97cf43e29d24b8c78bb9952450271fc23f260"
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
