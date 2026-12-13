# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.115"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.115/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "d686aac094b4f57fe59e6ef5f7712840e5dcba4577d2f1fdcaf7fafef5a1010e"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.115/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "7211a3208b05d6932819c11695da83b545cb16ebe63cfc64d18ac6d5687b0b14"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.115/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32bd1a110bd4fc703e03ba065d816fac5993fa47cff32a21983241ac9c68057b"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.115/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "daf204b519ff8d13d87ed3a445d3cbda3a27f49eed4244634d86602d1673bc27"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.115/yoetz-chatgpt-native-extension-0.5.115.zip"
    sha256 "1254ca092161677ce33f94a23f3491a97964d2db0b698faa3877c7d12bb8deed"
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
