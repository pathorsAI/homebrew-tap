# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.18.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.18.0/linerelay-darwin-arm64.gz"
      sha256 "edb14a239500627369e9cc102cda66610667d00b099e812967c66c141188031d"
    else
      url "https://assets.pathors.com/linerelay/0.18.0/linerelay-darwin-x64.gz"
      sha256 "6a262fe84154e1519a65692f4bf8101dd0c5f1863ef9b0fc2b93483b4879d444"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.18.0/linerelay-linux-arm64.gz"
      sha256 "477cdd54d8b117d98aefed6885b0796df5ef06157943078200555d17cd32d63b"
    else
      url "https://assets.pathors.com/linerelay/0.18.0/linerelay-linux-x64.gz"
      sha256 "c7d01ddf7d4e77769cb1531bd751b8dbbe631c81f408e216e1f1652d6a94a261"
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
