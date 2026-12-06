# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.100"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.100/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "bb1b959e07be785b2b5c0f3afa113523c2d63f83fe0d087339bcf89d4193c3fb"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.100/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "8f7e266c72f0c0066335966792acf5ebd2478e0e1bf6d8645c9364c4a700d18c"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.100/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "371400b66cf763d10a6f50e4dab4f6cea6893086926f6736a42b690998972f8d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.100/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c000da595593566cc9fc8ed19a312cbe90b2b42ea08fbb536c0eb5ee752f4d7"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.100/yoetz-chatgpt-native-extension-0.5.100.zip"
    sha256 "84e590278e7390e7c8f86cebdfdea287e559eb9bb2b2674bc266bc2bf6e200ee"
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
