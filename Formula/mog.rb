class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.0/mog-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "98fa93a3d11ea6c9e2753830df5f6bfe08c7c7534a923faf31c82ab3571985f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.0/mog-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8cbfce15d8b6c25b0ccf44357d32c78d33da3af02631e43bb9ce2300f0259b26"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.0/mog-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52ae37a193eeb7a8b3fac21178ace5d40b8b14fdfb7daaea25caf7b5af1d03a2"
    end
  end

  def install
    bin.install "mog"
    # Its release signature, which mog checks before restarting
    # as a new version on its own.
    pkgshare.install "mog.minisig2"
  end

  test do
    (testpath/"t.md").write "# Hello\n\nfrom mog\n"
    assert_match "from mog", shell_output("#{bin}/mog --dump 40 t.md")
  end
end
