# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.8/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "41ba9f0bd3cae5792eee1c87f3408611a17b4d9ead7a9a30a6d746d27ca6be19"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.8/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "c247cc8c8a00f3d006a2eeebfc34b18ceae012d0f26c98348a6e7c61e0df7807"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.8/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d4cd90439f32729c2ebee76897247c9ea1379dc05d16834969c3d997abe3707"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.8/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c0a1f79448ce94e965debf29d7367d11f9dfcec3e18e6f963143e75e0be2368"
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
