# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.2.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.2.2/linerelay-darwin-arm64.gz"
      sha256 "5ea91a28c773e488c401dc0439a425e4d155390c669f041998250c95df8b0625"
    else
      url "https://assets.pathors.com/linerelay/0.2.2/linerelay-darwin-x64.gz"
      sha256 "989450b733e139aa186dbfa156082b3da99900ee46cbeadf2d2e6beb3079f5d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.2.2/linerelay-linux-arm64.gz"
      sha256 "6365a46d334ea8a18160f1bc399ccd54decad8efbb423b9767f775e025f57f6a"
    else
      url "https://assets.pathors.com/linerelay/0.2.2/linerelay-linux-x64.gz"
      sha256 "2281483fd02406b3205f841fb867395ba5155d4f3156e5dbf4745a477ee13371"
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
