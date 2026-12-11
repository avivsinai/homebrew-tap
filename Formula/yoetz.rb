# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.109"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.109/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "45535bff187e8eeb4b1a5cd6a4e2f20ac25c41e7056b6d567569b0718d753daf"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.109/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "79eee96699c1b9bad7f84fc73e75399e585f2a9c42816370c7543727df2e6b0d"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.109/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22e9cb1cc0982f88f5572450fd270a1d92af72f110e2d9596ba1b38a2ab44993"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.109/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4a41b3932ed37926c46f7c52fab683e017c4847cc3c57585fb1b3d0d87afa02"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.109/yoetz-chatgpt-native-extension-0.5.109.zip"
    sha256 "634cdb89a9c33fbc14dcc394c2fdfb93cb4a94c521ff071387d1d61f024a899c"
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
