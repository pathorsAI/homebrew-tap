# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.16.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.16.0/linerelay-darwin-arm64.gz"
      sha256 "86423ec662df563f16ae953279da39161445cfa1480685e2a6e9d309c66e0ac5"
    else
      url "https://assets.pathors.com/linerelay/0.16.0/linerelay-darwin-x64.gz"
      sha256 "d7654fbd9dffeb2500a5ab08bfcf204d0586c372942dfeaa851c1b2fb73db22f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.16.0/linerelay-linux-arm64.gz"
      sha256 "f7850dc32a71ad001298acdd89bcf5c62480de29a75061a2a18629af1338ec7a"
    else
      url "https://assets.pathors.com/linerelay/0.16.0/linerelay-linux-x64.gz"
      sha256 "b924aa639af7a2365c12e74af1d0ece7c687d2d971893094d0091e3094dca67b"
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
