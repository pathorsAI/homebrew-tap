# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.7.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.7.2/linerelay-darwin-arm64.gz"
      sha256 "27f86b9b9911ec039f32d3d3e7cc893d8bfedf5d2938b4b0ef6fcf7a933cb468"
    else
      url "https://assets.pathors.com/linerelay/0.7.2/linerelay-darwin-x64.gz"
      sha256 "405cd8b299d4fd0b9b5dc3c8dccdad8ba117e11e75e7383f5ccc1c80aef3c593"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.7.2/linerelay-linux-arm64.gz"
      sha256 "a09e37b7f34a3758617d12475bb05014053fb740b47e2e21c937c85bd96f58ba"
    else
      url "https://assets.pathors.com/linerelay/0.7.2/linerelay-linux-x64.gz"
      sha256 "e34c70e1dd5e2ff480bde5740d8c28652385d37f93d28aba6d4b2e4d9de783db"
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
