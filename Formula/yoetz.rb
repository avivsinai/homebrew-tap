# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.113"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.113/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "63cd4aed46ada7b9a809a29deb016723e95771519ba49ab48787fe2027f908a0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.113/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "cc8b3cbfaf477c5b809f31f09ff9f682ba9af6bfb6e6cd0e5deeea3ace844f0a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.113/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64a898c144b5698afb2e6cd2ab442ea2cdb7ea4776cfad38fa2db83f45e7fde6"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.113/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d857b490e481924d7003b0c1b77d7ff182dc616955f8cd20fca4660657b19cc2"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.113/yoetz-chatgpt-native-extension-0.5.113.zip"
    sha256 "d1a60e3b6be816a78cd9212d5f4b34662f5cae51989f2a35fd2292c520610834"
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
