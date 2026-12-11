# typed: false
# frozen_string_literal: true

class Shaon < Formula
  desc "Automate Hilanet attendance, payslips, salary, and reports for your own account"
  homepage "https://github.com/avivsinai/shaon"
  version "0.12.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.2/shaon-x86_64-apple-darwin.tar.gz"
      sha256 "784776b1a98ab2c6d0f6e4b1be7832a59ab30c2f4ee3ef9976774f800cdcd5e0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.2/shaon-aarch64-apple-darwin.tar.gz"
      sha256 "df59b131856282e063fe9821fe0ee37c831c59e69572b3716b116820b08c67ed"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.2/shaon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55f963bfb38801323e8ce86284a045379a80de7e440430e223261d87129cc8da"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/shaon/releases/download/v0.12.2/shaon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e29c1dd9c8e7b9bdd3012a43da8e6cf678043c41f991a1d6b06b4f051e8608b"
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
