# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.130"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.130/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "4630a648c809ad99c6cdf728c3cc9866ca76691446915b9635e4621310d2765a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.130/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "85e890630ebf8463adcef6eb07f2febaef34cf31d4c6ba95e7acc684f62de779"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.130/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e221bb6edb3494de4f939d8774645c9045198bcaef7d46c9cf7c8d2b5d03dae"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.130/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19007a5ade08cc16ef79134b7f57dc96b7746e8c60d8742cb2abbb192f23b3d9"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.130/yoetz-chatgpt-native-extension-0.5.130.zip"
    sha256 "3e126d380affc7ea0b4dfb537876b3d28e823ee177ea94c1f333255c3248a15f"
  end

  def install
    bin.install "yoetz"
    (share/"yoetz").install "scripts", "recipes"
    resource("chatgpt_native_extension").stage do
      (share/"yoetz/extensions/chatgpt-native").install Dir["*"]
    end
  end

  test do
    system "#{bin}/yoetz", "--version"
  end
end
