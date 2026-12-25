# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.129"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.129/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "12ee6b69a448cae8a4fc059d351185f5ffe433b66044ef3849326b6a180b2918"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.129/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "837c4b687cb103ab1e94377425b42af61da127a29799cd624db5ce0edc0b4bbf"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.129/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c24ed3a0ab61508ff1b09e99147f17300f29819c7f6c8668dac49fc811edb519"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.129/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2e8635d0331590115bf8b9b8ba14c2386266a2f5000a3beb1d04a322259b653"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.129/yoetz-chatgpt-native-extension-0.5.129.zip"
    sha256 "58edbd588ccc839400874316b166e779fd79a0d96ecfd64d95466eac459f0e46"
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
