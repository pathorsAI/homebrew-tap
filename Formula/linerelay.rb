# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.8/linerelay-darwin-arm64.gz"
      sha256 "b3cc661c8661ee2e436dea3ff6e9c40ac9abf94dc1ad9d5ec6b3a1c4edb139a6"
    else
      url "https://assets.pathors.com/linerelay/0.3.8/linerelay-darwin-x64.gz"
      sha256 "a9691e62768b6bcb35fa8b5ce0d2b0853ba1fab8fb628b7644385b2983934840"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.8/linerelay-linux-arm64.gz"
      sha256 "8982a5da6795fbc8bd85f6b89f889327af31e85b3ffcbbe29e602849e569f64f"
    else
      url "https://assets.pathors.com/linerelay/0.3.8/linerelay-linux-x64.gz"
      sha256 "41c8d4ff4d2f364fd508dd6a47d16f458aabb97e175f32f30ad3e2fa39949f77"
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
