class Laziergit < Formula
  desc "Native macOS app with lazygit's functionality"
  homepage "https://github.com/Siemko/laziergit"
  version "0.4.0"
  license "MIT"

  on_arm do
    url "https://github.com/Siemko/laziergit/releases/download/v0.4.0/laziergit-0.4.0-darwin-arm64.tar.gz"
    sha256 "8a53549af6b28d4f11d668a05060ac889b74ed7950d44ae9407e077154102166"
  end
  on_intel do
    url "https://github.com/Siemko/laziergit/releases/download/v0.4.0/laziergit-0.4.0-darwin-amd64.tar.gz"
    sha256 "0b2cd993d4510078b356f3da19c9ebdc9a70139b85b5f37ee8f25328936767d2"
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
