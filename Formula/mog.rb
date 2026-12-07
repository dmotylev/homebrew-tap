class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.5/mog-v0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "16fff54775e7c477bc5300b8ec588705c6cc5bb8234f3b5d9d2ee33a7fceb51b"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.5/mog-v0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "7f557858e39b20a69aa8cb92421f58443f1fca181365c14bd25bda0f8e5e96c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.5/mog-v0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4adf423fdff3eece9498c84cbae01021c8bdfeba0de20ccc2e93e463277c3f1"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.5/mog-v0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4139eb000c9a966faefdd165d8e39b447bce4f7799f2038c2a7b85afaeff4494"
    end
  end

  def install
    bin.install "mog"
  end

  test do
    (testpath/"t.md").write "# Hello\n\nfrom mog\n"
    assert_match "from mog", shell_output("#{bin}/mog --dump 40 t.md")
  end
end
