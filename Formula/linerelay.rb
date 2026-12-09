# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.4.0/linerelay-darwin-arm64.gz"
      sha256 "edfa04333a5774372c6a5babb1cf6c905f8196b2596adf761ecf32a2140ec088"
    else
      url "https://assets.pathors.com/linerelay/0.4.0/linerelay-darwin-x64.gz"
      sha256 "4994327b1e9268d77eddd7383d02e0ad485317da8d4f5f874253f14f3150e51f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.4.0/linerelay-linux-arm64.gz"
      sha256 "b8721740eb26018afe85c480cf9f299c44a95505a3b0fb7b03b411a28b97557d"
    else
      url "https://assets.pathors.com/linerelay/0.4.0/linerelay-linux-x64.gz"
      sha256 "89a621972b5c51c93cda43072c93a28d69ef29a6c2cd6f3a8a2cd67eab2ea159"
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
