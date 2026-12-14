# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.10/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "e24dcab8b399fe2e01fd056f6452a42b8e613247983dd179591f59485bc266de"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.10/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "cbc500fc4c4c9227180230d6de6c3e8d49fa6ddc8aab1fd67c7f2f0d2a7c247b"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.10/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a25e36d976b58d50ccf634a5c3f106d58ae8d50cc0d278368b5544631212fb0c"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.10/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f92bfb62b863fa28c7620782c6ec77445f66157875a578bf42046464eff41938"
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
