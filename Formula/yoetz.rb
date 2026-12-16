# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.125"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.125/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "92dd8bbbf374962978805e02d9777d62ecddeae61d9f069bd0242d154d9c313a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.125/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "f2bbf7f46bbffd8a6871dea7324b5ba681f7d30f93832cbf96faf53bab8952d5"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.125/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bc444414ba07da89c87ba634b765cca6764e212d5e777d6dd3963f859d3d523"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.125/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05a2a1a436cceaf127c69056bc196205c45e49b9e5e95409e0173e5c2dee2b95"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.125/yoetz-chatgpt-native-extension-0.5.125.zip"
    sha256 "817579d89c97e094c01fab559d3529fdbfd4cb487f8a6e070df0a70c50e48010"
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
