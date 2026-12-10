# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.0/linerelay-darwin-arm64.gz"
      sha256 "38273ca7864c67d4a859ff60261bcc1e021e6e921bb0fc7aa3c5cbefa33de9a0"
    else
      url "https://assets.pathors.com/linerelay/0.5.0/linerelay-darwin-x64.gz"
      sha256 "acd44adc2d5f2bccf9f23ae94c9a220c83f6639e91f8570c682ca55fd7b7cc00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.0/linerelay-linux-arm64.gz"
      sha256 "0d767859ccceb5ed1d65b2fb03584889228f36d4eb7254b44dc6fb455b2447f9"
    else
      url "https://assets.pathors.com/linerelay/0.5.0/linerelay-linux-x64.gz"
      sha256 "c67e389e8af903d642a042e63ef3801b2b892dc9fb845dc04f9cb94f1d3f9af1"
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
