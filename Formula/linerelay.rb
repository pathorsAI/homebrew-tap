# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.17.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.17.0/linerelay-darwin-arm64.gz"
      sha256 "3e7d37fe3b2d47953c76b50f91804646b44db9cb7ad37e4bc62df9e47f3eb808"
    else
      url "https://assets.pathors.com/linerelay/0.17.0/linerelay-darwin-x64.gz"
      sha256 "0d41329551ea44c080c3e7d6f1bd44388f1af09507190e0817bb7af2e6a3eb13"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.17.0/linerelay-linux-arm64.gz"
      sha256 "6f84c16ecca270753de6831aa28ec8615eb786e48a06e11df1444858f0a779c0"
    else
      url "https://assets.pathors.com/linerelay/0.17.0/linerelay-linux-x64.gz"
      sha256 "a8deff220e08a3530a8d2684cc38939617534570a54b4cadcb36214f47b468c3"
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
