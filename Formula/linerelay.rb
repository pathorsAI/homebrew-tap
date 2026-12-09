# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.3/linerelay-darwin-arm64.gz"
      sha256 "f3b7775f576a2377b14dea01e93d9ab51447b7adad3c20202c60117a5adec97c"
    else
      url "https://assets.pathors.com/linerelay/0.3.3/linerelay-darwin-x64.gz"
      sha256 "213afc1dfbe12fac96fa835ca726589bf7992db4162ad367ab08306e7f975a80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.3/linerelay-linux-arm64.gz"
      sha256 "5615494ea4d72b796ec066775c893af958e41678f29c96b01fe7352aa42d98f8"
    else
      url "https://assets.pathors.com/linerelay/0.3.3/linerelay-linux-x64.gz"
      sha256 "41cb7ce35b0a38ce6bc73d33ed8de953e5d01b4533404bd81b72e42e10e91e07"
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
