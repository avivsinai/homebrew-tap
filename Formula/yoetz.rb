# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.121"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.121/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "6819f8897cafdfafef5991aaab40db05ff5c3f56976020f6d65c763901284188"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.121/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "9aa49afd42887e390526e72b1e024e5197fdf9f54993f62a0a1adf53addb96fc"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.121/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "886e1be0121a21bf6209eafff0ceb6b5cc0c4838a3752efdafda3f94853f0576"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.121/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1fab3e50a698bdd37251443d3033708165de97a62cf1424d2beddba5c8fdd15b"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.121/yoetz-chatgpt-native-extension-0.5.121.zip"
    sha256 "43903189a589f582af564b09d7e36e03a0cb12efb6a6599a56521f73a7ddc9b9"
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
