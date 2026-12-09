# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.4/linerelay-darwin-arm64.gz"
      sha256 "8ce0c9efceedd5ade4ec8ebc9bdee6daaa7e76cad0336d590626ec226eb6a774"
    else
      url "https://assets.pathors.com/linerelay/0.3.4/linerelay-darwin-x64.gz"
      sha256 "ba3e1b9b232af335a05d27389bc92f0321bf0a22d8918591892a7d0d48a0ff6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.4/linerelay-linux-arm64.gz"
      sha256 "6f411732acb50f705b2cd4787b2cab15c40f528ff8e9b5bd412d533e6a44b52c"
    else
      url "https://assets.pathors.com/linerelay/0.3.4/linerelay-linux-x64.gz"
      sha256 "82f7662c6f81462502ec3a11e25b11671f5bf2f2cbd9518b7e1bf00b27b6c322"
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
