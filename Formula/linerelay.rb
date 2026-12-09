# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.5/linerelay-darwin-arm64.gz"
      sha256 "79e0c8f61b6c97712300e58812ded78a94c58cef5e85e559f9e36a1852cfc49d"
    else
      url "https://assets.pathors.com/linerelay/0.3.5/linerelay-darwin-x64.gz"
      sha256 "cb306ed61d9e736e4e054e2f6dd66a116a347d3eca059a8a1f4d3b4c99ec9b00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.5/linerelay-linux-arm64.gz"
      sha256 "185511b7deb10b070dc284cd6f0934626cf91f90a9f86009b97cc17be6b7848a"
    else
      url "https://assets.pathors.com/linerelay/0.3.5/linerelay-linux-x64.gz"
      sha256 "a9be8602bcadeb6f835d19a472d1b9a64223ec44fa99fd0d8032ec9d61c2bb06"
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
