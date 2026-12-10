# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.106"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.106/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "7f2e48231a15f0c479d827ae581a09671b20cef278e6f94c586065d881eb1402"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.106/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "c543af996a108ff60bba002e3bc534d9be644a2ecff8ffbb68972293a177c15c"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.106/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dcf9fa727930ec9700e64b1b7b9eedfba9cc22400356e0af646343341d929d55"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.106/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "881cc3e1fff7e409bd01784c983f3e2e41ce54af83f5b178f2d83ce20dfdadf6"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.106/yoetz-chatgpt-native-extension-0.5.106.zip"
    sha256 "bc4441690eef4aa8bc8765a92c3312ee30442dc39104bf1d62e2a8b1583ee28d"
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
