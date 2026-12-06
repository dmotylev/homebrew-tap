class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.1/mog-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "756dac24684eb0badffb597cc6a7abd3e79e12bc040dad2607590024c97bfa27"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.1/mog-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "efc1e28d363ccc78924cf1e7fd4a12895c3aca71736af69024afae3f51f5b0b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.1/mog-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4739da76749c3a01f7b1a86676c179b93d3ee727fa3053d48387ce8d51a1a905"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.1/mog-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2db4885e04503b463e81d6eff9b9d5e832259d49cffde6febf5e8c89dbb9c4c6"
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
