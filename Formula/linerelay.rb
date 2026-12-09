# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.6/linerelay-darwin-arm64.gz"
      sha256 "bdcca8f96db862537527cb31ac50f365c39730409547befa8dd0be53e0b63c58"
    else
      url "https://assets.pathors.com/linerelay/0.3.6/linerelay-darwin-x64.gz"
      sha256 "7fc26cc0943e62c210d04650d77923a778680b37d63f13d18771c68bb7f9e5e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.6/linerelay-linux-arm64.gz"
      sha256 "edb420b42fb0061e8c589795d7134caedee6c996869f8474ec92787be826c8e6"
    else
      url "https://assets.pathors.com/linerelay/0.3.6/linerelay-linux-x64.gz"
      sha256 "8371f07cedd66fd848c55ed63772305a15660e54b93d41ed42ba354df8b4b217"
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
