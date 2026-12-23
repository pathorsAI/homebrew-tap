# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.19.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.19.0/linerelay-darwin-arm64.gz"
      sha256 "0cfe8c4623f89da64ab0bd34b961deed760d4749e45fdef4ee181ce1d5aef6b7"
    else
      url "https://assets.pathors.com/linerelay/0.19.0/linerelay-darwin-x64.gz"
      sha256 "0359df94f043858a66d7286894fcdc1354598e40c22f9ae03ccae040d3e7660d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.19.0/linerelay-linux-arm64.gz"
      sha256 "9591de05cc0c0a28aeebf6dcc505263e5d28928ab50fb663e536c30872374f39"
    else
      url "https://assets.pathors.com/linerelay/0.19.0/linerelay-linux-x64.gz"
      sha256 "886008d2d6af899cf45bdaeaaaa359dbf5e7f021b470162a3f7b88ca5784dcc1"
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
