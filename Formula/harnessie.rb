class Harnessie < Formula
  include Language::Python::Virtualenv

  desc "Brain-agnostic agent harness with ownership and verification gates"
  homepage "https://harnessie.com/"
  url "https://files.pythonhosted.org/packages/99/bc/31a81a43f97a0d390d200d970b1fb62d55253f1ebc92324c30b1f3a0bd86/harnessie-1.7.0.tar.gz"
  sha256 "eef346c46747f1f0be8c8351b1b43a3ded1af5a2356835c3d763dc9a3d7da732"
  license "Apache-2.0"

  depends_on "rust" => :build
  depends_on "libyaml"
  depends_on "python@3.13"

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz"
    sha256 "d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32"
  end

  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz"
    sha256 "0c26707e2efad8aa1bfc5b7ce170f3fccc2e4918ff85989ba9ffa9facb2be326"
  end

  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz"
    sha256 "b540987f239e745613c7a9176f3edb72b832a4ac465cf02712288397832b5e8d"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  resource "referencing" do
    url "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz"
    sha256 "44aefc3142c5b842538163acb373e24cce6632bd54bdb01b21ad5863489f50d8"
  end

  resource "rpds-py" do
    url "https://files.pythonhosted.org/packages/42/68/3bd46b8a5e01d3c2ebdf9c5e9497912e3fe0cde02bac21a7130ca866e403/rpds_py-2026.9.1.tar.gz"
    sha256 "4793ef7f78268b124b73fa933440f01d258bbae01de9fa53e9080c9ab0425a12"
  end

  def install
    virtualenv_install_with_resources system_site_packages: false
  end

  test do
    # Scaffold a project with the guided check skipped, then confirm the
    # scaffold exists and the guided run passes the offline baseline.
    system bin/"harnessie", "init", "demo", "--no-verify"
    assert_path_exists testpath/"demo/config/models.yaml"
    output = shell_output("#{bin}/harnessie init demo 2>&1")
    assert_match "2/2 eval baseline checks passed", output

    (testpath/"ownership/workspace").mkpath
    ownership = shell_output("#{bin}/harnessie --root #{testpath}/ownership ownership safe.txt --agent alice --json")
    assert_match '"allowed": true', ownership
    assert_match '"schema_version": 1', ownership
  end
end
