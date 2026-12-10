# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.5.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.2/linerelay-darwin-arm64.gz"
      sha256 "3fadef79ba1c2c14be4f6e63818b5b437730eabafe3f8fa81fa1f0c8124624c1"
    else
      url "https://assets.pathors.com/linerelay/0.5.2/linerelay-darwin-x64.gz"
      sha256 "3ed037661b6185fc29190de4b268aedaa233887b097edd2c2b72fda63c4dc7c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.2/linerelay-linux-arm64.gz"
      sha256 "14dc162628973d06b50a423739a1076e1dd8354af73ccb3d15e5e78219bbf419"
    else
      url "https://assets.pathors.com/linerelay/0.5.2/linerelay-linux-x64.gz"
      sha256 "a34a9bbe483d51fe4dab5eb9efcc6f19dabc79a13801ad733563949b4c2ec310"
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
