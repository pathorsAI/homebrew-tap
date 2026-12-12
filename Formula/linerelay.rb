# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.9.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.9.0/linerelay-darwin-arm64.gz"
      sha256 "af5bc64a9d9aaf852534a8b332e453cc917ddad2d7aab82ba01793d8d120399b"
    else
      url "https://assets.pathors.com/linerelay/0.9.0/linerelay-darwin-x64.gz"
      sha256 "97783cb2320e37b85047bd46dabde4306a9a9286c2bbfaf71a69ea3f41829483"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.9.0/linerelay-linux-arm64.gz"
      sha256 "b3186cd51bcbe6a95081b20e34c89c4743edd3b3cdeae42ebc98287d07325ca3"
    else
      url "https://assets.pathors.com/linerelay/0.9.0/linerelay-linux-x64.gz"
      sha256 "148561084ab02916de441f095c7407d014852d5a3637744d0b015a5068c21ab9"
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
