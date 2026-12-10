# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.105"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.105/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "0c1a14a8f9b67aa54c77906d5f8b2d3e7d06894dfaab1818a207d5dd722fa387"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.105/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "1933a5700d4ae96563094a512164df761f04ffdbef6353838609b9add6635e1e"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.105/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e79aca9d8c60c5804a1420cc1f3f829cc716083af4de3251eba58254da353ccb"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.105/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5afcf41ecccbfd26ec3c2647292fa8c3132b9cd7e416c36039f9547e089ad680"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.105/yoetz-chatgpt-native-extension-0.5.105.zip"
    sha256 "8f365bfbb64f1b46279e21b04c8ac9df237f0597d0bbc95dc779daaf845653fc"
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
