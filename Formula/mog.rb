class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.4/mog-v0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "93fca3ce9bfcdca2fe242a719a5e313563cbbd944f8480705bf7f62569817263"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.4/mog-v0.3.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bc9a13a4633b22bff4bd76a36298ad51381f96e737ec5ab141a8538334e31ba"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.4/mog-v0.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7919d27870d7f48b29791dc85abbdf53e224c13928f1872a79885980e97afa04"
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
