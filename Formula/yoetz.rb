# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.123"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.123/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "e718466e76aa3d916eb74d5a9b238df2819fc8fdbc2762ef2461fda73ecfec48"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.123/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "32b80c73af382857185ef5517e52022c0fbc0decb74a19c07d0e132b06e08699"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.123/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5de9d39508b75dc2d3c60bc3ca107776394473ddfdce5669d396d322efaea097"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.123/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3449ecc2f93727a3b1d9eaabf4068787fe4ab38825e591e91f099fb9e416b95"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.123/yoetz-chatgpt-native-extension-0.5.123.zip"
    sha256 "1a6bf59a743ebf3abd80dd0f29fd8ffb0a463f021a1ab1ac3a150a75429041f1"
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
