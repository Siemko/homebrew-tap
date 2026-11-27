class Laziergit < Formula
  desc "Native macOS app with lazygit's functionality"
  homepage "https://github.com/Siemko/laziergit"
  version "0.5.0"
  license "MIT"

  on_arm do
    url "https://github.com/Siemko/laziergit/releases/download/v0.5.0/laziergit-0.5.0-darwin-arm64.tar.gz"
    sha256 "227d5527ca5c6bc87e6f098aadcb15dce2144619cdb376bc7cad1d30c071624a"
  end
  on_intel do
    url "https://github.com/Siemko/laziergit/releases/download/v0.5.0/laziergit-0.5.0-darwin-amd64.tar.gz"
    sha256 "69dcc6edf365f5baaea38b20073b8c61b541a4738bfbec21d5d6883774bb5208"
  end

  depends_on macos: :monterey

  def install
    # Homebrew unpacks into the tarball's one top-level directory, the app.
    (prefix/"laziergit.app").install "Contents"
    bin.write_exec_script prefix/"laziergit.app/Contents/MacOS/laziergit"
  end

  def caveats
    <<~EOS
      Run laziergit in a repository, or put the app in Applications:
        ln -sf #{opt_prefix}/laziergit.app /Applications/laziergit.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/laziergit --version")
  end
end
