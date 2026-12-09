# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.4.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.4.2/linerelay-darwin-arm64.gz"
      sha256 "8ad47c692ae5fa7632781b99919019fa589cabc6b09a037f2bfd451fca55717c"
    else
      url "https://assets.pathors.com/linerelay/0.4.2/linerelay-darwin-x64.gz"
      sha256 "64028aac3bf7e0c0d3eaaee13a70da63d4b60cf0678034e02b6ec7b21f8d54db"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.4.2/linerelay-linux-arm64.gz"
      sha256 "172ad747caae4bc80d8685b7b223addc471a9e34b62ffda5afc902e8b509c16f"
    else
      url "https://assets.pathors.com/linerelay/0.4.2/linerelay-linux-x64.gz"
      sha256 "31df8fd41d43be8d650527f4a8cd38e17bf3920467db98a99a50567bf2551c1c"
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
