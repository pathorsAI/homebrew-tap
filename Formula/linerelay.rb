# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.14.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.14.0/linerelay-darwin-arm64.gz"
      sha256 "367666c2a56da12af34d8aa1da218b04874d23e2f8ef4989ac4419e798917ac9"
    else
      url "https://assets.pathors.com/linerelay/0.14.0/linerelay-darwin-x64.gz"
      sha256 "06a584c5b2d6bdb5e2ef4e8ad176c09f025859e695b16f0f04a8ac542d2308ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.14.0/linerelay-linux-arm64.gz"
      sha256 "2759f2f0ff4c39e69434206c40d4126fbe58e6b7cce4360705515ee74cbc6a7e"
    else
      url "https://assets.pathors.com/linerelay/0.14.0/linerelay-linux-x64.gz"
      sha256 "e6c04ec03454fc01bbc8da25f5756be7bc9974f755c35ae1d9c0d41045d14890"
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
