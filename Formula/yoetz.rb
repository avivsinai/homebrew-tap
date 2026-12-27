# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.131"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.131/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "dc5991d4789ffd4ba755ff114f4aebb6d32a1932eda3c70bc316b543f691ffd0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.131/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "9ddc46c73ea5ad2c7713a98e20d7c9861adc283e73f0bad099784f9dbfcc8358"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.131/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1ed7ec0ed0f028f672dce7e48c384110890fc521d5e1b5accc4e219545a26ab"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.131/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ebdd40a7a44a96c5099d8a69f6b193db4c6b6a8f1495449827753e8c6327830c"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.131/yoetz-chatgpt-native-extension-0.5.131.zip"
    sha256 "c5fb7abbb17ce49cf572dbeda2b0262e5cfa227399f458fd37c43b1465bb4a93"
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
