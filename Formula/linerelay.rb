# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.11.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.11.0/linerelay-darwin-arm64.gz"
      sha256 "d461dd75296e86f6af9da605c029c9aa011db4e95e4360dbe2246f685251a37d"
    else
      url "https://assets.pathors.com/linerelay/0.11.0/linerelay-darwin-x64.gz"
      sha256 "f44e67612c5ca926c751e198dd1e706351c0f23f6662d169e52f16c9edc09e75"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.11.0/linerelay-linux-arm64.gz"
      sha256 "81a650f43963d65433025b1e5ad5676cefca0431f8e33df77eba50fa69d1d0dc"
    else
      url "https://assets.pathors.com/linerelay/0.11.0/linerelay-linux-x64.gz"
      sha256 "055b045af9b9d7c00d9d14b3132d5676743200c1be53da51468f817b93c94d8f"
    end
  end

  def install
    # Homebrew gunzips the single-file download to linerelay-<os>-<arch>.
    binary = Dir["linerelay*"].first
    chmod 0755, binary
    bin.install binary => "linerelay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linerelay version")
  end

  service do
    run [opt_bin/"linerelay", "serve"]
    environment_variables LINERELAY_AUTO_UPDATE: "0"
    keep_alive true
    working_dir var
  end

  def caveats
    <<~EOS
      This formula is one way to run LineRelay. Do not also install the curl
      package or a systemd unit: two nodes on one LINE login get that login
      kicked off. LINERELAY_AUTO_UPDATE is off so Homebrew owns upgrades.
    EOS
  end
end
