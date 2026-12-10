# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.107"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.107/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "f25fda3e096259f35f5ee23210ef1afb64efb373675b9dac22b8ad26ea3cb5f0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.107/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "63f7d6fe4a8999922a0398f90de2b3e3669d7deac74e6a5d2f0d7af8cccd322b"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.107/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03531fcfc7be692577f22b90b1cfd9bc6c68f37aa3c4fd4366737df73b1b4a89"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.107/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d88390fb618186253eff9c246126c3ed97583f04d6d4e76b2ef6a90cac96ee92"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.107/yoetz-chatgpt-native-extension-0.5.107.zip"
    sha256 "978da8c6c3cd1e2a5a0dee2f1112b04072efcb0091acfdc8232387ab0c3cf1d2"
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
