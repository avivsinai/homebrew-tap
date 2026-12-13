# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.112"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.112/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "fcb669266c46b787be87693bbdcc0886950705327da917e4828618da09338cce"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.112/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "2243de62f6b3aaad46d760b1b29fcece2137b78d83262cc214d0a667f257bc0a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.112/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8dd466836c7f665d2fe929a9ca5ecfb0b11416cbc57e843082024c339ce08d6"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.112/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f73e3cdcf1039cb9b1d9769c74bda444f6e14d3e92f0452b2a6aac25946681a"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.112/yoetz-chatgpt-native-extension-0.5.112.zip"
    sha256 "4f5b2c830fdccd143525586b0f2ac74b77eb60e50ab6791b7f999ab873a302dd"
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
