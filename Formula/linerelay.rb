# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.5.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.1/linerelay-darwin-arm64.gz"
      sha256 "8c19be9a97640cd84668cf74a18cded0d8ac11daadc60a94e9d92ebe0ee4b7f1"
    else
      url "https://assets.pathors.com/linerelay/0.5.1/linerelay-darwin-x64.gz"
      sha256 "9b600d630e98db1a27779a699fd0b72ae6fd54d979b29b339298924bf8d901e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.1/linerelay-linux-arm64.gz"
      sha256 "ca4e2ee9c22182522fde3ef94b750c061a36a380e46dd3f6260d649f452c72b5"
    else
      url "https://assets.pathors.com/linerelay/0.5.1/linerelay-linux-x64.gz"
      sha256 "b052ef48caa23f3509d5fb3e0c23953f5bfdde3dbd998006525ef5227858b998"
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
