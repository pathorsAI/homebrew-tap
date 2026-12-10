# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.7.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.7.1/linerelay-darwin-arm64.gz"
      sha256 "0e927dadeb931d17a3806a98d06939d85d63aad5da92c1441cf319f81f36d697"
    else
      url "https://assets.pathors.com/linerelay/0.7.1/linerelay-darwin-x64.gz"
      sha256 "9a5fae4473006b6e3baf454454c3032d94b639065bbdc3dd261e450a5d07570b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.7.1/linerelay-linux-arm64.gz"
      sha256 "7603987ae05f6fa9f40eed88747a9481de654f159a9e3dfd1e75ccfa160d50d5"
    else
      url "https://assets.pathors.com/linerelay/0.7.1/linerelay-linux-x64.gz"
      sha256 "dd8d2866f428ffe6f67c0b100d83ecb190b05c8a2c60d594bc914a7c507d1f3d"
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
