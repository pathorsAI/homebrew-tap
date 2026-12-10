# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.7.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.7.0/linerelay-darwin-arm64.gz"
      sha256 "98448fac3700aa282d5a2cd5ffb9a60d5b127fe30d2b8d3f9a04a545281271f5"
    else
      url "https://assets.pathors.com/linerelay/0.7.0/linerelay-darwin-x64.gz"
      sha256 "83c1a136251910fa4109dd2d19c294d3773b0a8619a9e3c26f4be350f20b686d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.7.0/linerelay-linux-arm64.gz"
      sha256 "3331f5b9ffa513833d776eb806b3c4181ef3a295224fa7bbac54f3f3055c6bea"
    else
      url "https://assets.pathors.com/linerelay/0.7.0/linerelay-linux-x64.gz"
      sha256 "193d64b46ec9c0739ae8ceb90ff97ec000037d5f174e946115cbdb521a79c5e3"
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
