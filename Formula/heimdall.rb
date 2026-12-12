class Heimdall < Formula
  desc "CLI meeting companion: audio capture, live transcription, Claude analysis, Obsidian notes"
  homepage "https://github.com/0merUfuk/heimdall"
  version "0.1.0"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/0merUfuk/heimdall/releases/download/v0.1.0/heimdall_0.1.0_darwin_arm64.tar.gz"
    sha256 "c26d97d0379ef12d9f3a9015b4ddf5df0ac3b89fbf2e40d844c448783eea7ba8"
  end
  on_intel do
    url "https://github.com/0merUfuk/heimdall/releases/download/v0.1.0/heimdall_0.1.0_darwin_amd64.tar.gz"
    sha256 "a3c781cf9cd74d473b651b79fababf3c66b4ca544e29a9e8538fba509d55f2a0"
  end

  def install
    bin.install "heimdall", "heimdall-audio"
  end

  def caveats
    <<~EOS
      Heimdall needs macOS 14.2 or later for system audio capture.
      Run `heimdall config init` for first-run setup and `heimdall doctor` to check permissions.
      For the fully offline path, also install Whisper: `brew install whisper-cpp`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heimdall version")
  end
end
