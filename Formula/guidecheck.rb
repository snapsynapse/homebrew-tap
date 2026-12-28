class Guidecheck < Formula
  include Language::Python::Virtualenv

  desc "Verify assistant guides and scan instruction files for hidden characters"
  homepage "https://guidecheck.org/"
  url "https://github.com/snapsynapse/guidecheck/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "c770e814770b799a9f0f40578d22e130408b2e957aed81edace869e434364479"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
    # Keep the pre-2.0.0 command name working.
    (bin/"guidecheck-verify").write <<~SH
      #!/bin/sh
      exec "#{libexec}/bin/python" -m guidecheck_verify "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/guidecheck --version")

    (testpath/"hidden.md").write "Install\u200b the tool.\n"
    assert_match "surface.invisible-unicode.zero-width",
                 shell_output("#{bin}/guidecheck scan #{testpath}/hidden.md", 1)

    (testpath/"assistant-guide.txt").write "café\n"
    output = shell_output("#{bin}/guidecheck-verify #{testpath}/assistant-guide.txt", 1)
    assert_match "byte-profile.non-ascii-byte", output
  end
end
