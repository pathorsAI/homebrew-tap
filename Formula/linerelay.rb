# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.4.1/linerelay-darwin-arm64.gz"
      sha256 "93ea949677ae5580718e0078b5975a52d930724886e4aac2840cf679321762e5"
    else
      url "https://assets.pathors.com/linerelay/0.4.1/linerelay-darwin-x64.gz"
      sha256 "d3697c2cb9efbc0e0d55d93c672c6146c44e133c85c4f8557cd6f93f535140c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.4.1/linerelay-linux-arm64.gz"
      sha256 "6b2ef4eb26326a79f921bfee45782d95047fc367e149549d17ab3be726b2c951"
    else
      url "https://assets.pathors.com/linerelay/0.4.1/linerelay-linux-x64.gz"
      sha256 "d32a84b93aace9584fcfc650e8842cdcd4b4c2b437d10be17612dedec96a552a"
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
