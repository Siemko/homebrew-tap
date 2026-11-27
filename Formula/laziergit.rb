class Laziergit < Formula
  desc "Native macOS app with lazygit's functionality"
  homepage "https://github.com/Siemko/laziergit"
  version "0.5.2"
  license "MIT"

  on_arm do
    url "https://github.com/Siemko/laziergit/releases/download/v0.5.2/laziergit-0.5.2-darwin-arm64.tar.gz"
    sha256 "4e033f883f40065f54f01510a04c05a1d2e16ca676326d435f2bb74a8406992c"
  end
  on_intel do
    url "https://github.com/Siemko/laziergit/releases/download/v0.5.2/laziergit-0.5.2-darwin-amd64.tar.gz"
    sha256 "c32776101ed457aa0428cb558831a617a203463c1cdb4b01da496b294a541454"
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
