# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.14.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.5/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "258c368ce8f9da482b20615f14f4b710d6a067f853b24767e4d6b131907ed4c6"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.5/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "939eec6b037c72ecd22b5a6eb26a450714c7e55e2a83280c9363f54ab5f986e3"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.5/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "321b1b7b947bee976185e91a8014e678160f74964d7587883bad9b50b02e4b7e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.14.5/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a526b6c31fb7fbed22774747dec19d0cc3ac6a6f139a9dc5036a79b71384d078"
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
