# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.116"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.116/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "29ff13660536982d093887569a67909c28a21870cd838d5a727abe5c4051f726"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.116/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "c8fbc4801e122ac03922ce535ed02974dc61a549e43418cd21b6ea7e3e3d8b80"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.116/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5c2473b2ce8d5075271c2c00ef8c4629d571f267749e2057413c05ccffbd58c"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.116/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db5f1d6b87c12a2e0b30c6efbae0b5792912dbf4312fc373d1e87af14448216b"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.116/yoetz-chatgpt-native-extension-0.5.116.zip"
    sha256 "e811a4f0bdcbe3d3a24c8065bf5e86fe51213fa4108a4d6d038bb8cfb281f9c4"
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
