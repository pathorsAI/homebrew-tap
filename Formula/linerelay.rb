# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.1/linerelay-darwin-arm64.gz"
      sha256 "cbb522a8c6d828ec1fba70bc6b711d1b276091d635759bd07858d06b0035fdbb"
    else
      url "https://assets.pathors.com/linerelay/0.3.1/linerelay-darwin-x64.gz"
      sha256 "d194dad19b2c585d1857b7c34f201973f0f376947cd879f5f4e153fdf0773b3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.1/linerelay-linux-arm64.gz"
      sha256 "43b5b0c8e585f459ba411aeef7014ce98a3e227a02508a7c2e095da88c1d678f"
    else
      url "https://assets.pathors.com/linerelay/0.3.1/linerelay-linux-x64.gz"
      sha256 "7df6f860c17e84ce0cf5e1e6b02bd8ef71cd93d4cd1e794b07a40bcb265e0a16"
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
