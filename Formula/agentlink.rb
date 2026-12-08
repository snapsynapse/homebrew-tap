class Agentlink < Formula
  desc "Sync one AGENTS.md to every AI coding tool - symlinks, no codegen"
  homepage "https://agentlink.run/"
  license "MIT"

  # Agentlink is retired; this formula pins the final release.
  deprecate! date: "2026-11-21", because: "is retired and receives no further releases"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/snapsynapse/agentlink/releases/download/v1.0.0/agentlink-darwin-arm64"
      sha256 "9d81cf43f3ef37d8fcba249a2d7da4f40a9890c88ac49fc34ce04bf1fde86cf8"
    else
      url "https://github.com/snapsynapse/agentlink/releases/download/v1.0.0/agentlink-darwin-amd64"
      sha256 "33d6545ec709c760301d42d79c2f39230c19cd60e0a3834475f607cf596013f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/snapsynapse/agentlink/releases/download/v1.0.0/agentlink-linux-arm64"
      sha256 "34ab0fd1c20c3d0a6c08aded096b43c4daf5abfd54bb36658828abba2388404b"
    else
      url "https://github.com/snapsynapse/agentlink/releases/download/v1.0.0/agentlink-linux-amd64"
      sha256 "d41cad29ca2b9484e0f45506383ff7bd9a1f923b56ae02764f0dae09f6935c0c"
    end
  end

  def install
    bin.install Dir["agentlink-*"].first => "agentlink"
  end

  def caveats
    <<~EOS
      Agentlink is retired. If you installed automatic triggers with an
      earlier release, remove them:
        agentlink hooks remove --all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentlink --version")
  end
end
