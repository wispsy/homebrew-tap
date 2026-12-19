class Evok < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python package management and builds"
  homepage "https://github.com/wispsy/evok"
  url "https://files.pythonhosted.org/packages/5e/a4/25372d5af48319465e9aae84a36a739b96e369407f2f19e3afd20b3c648b/evok-0.9.1.tar.gz"
  sha256 "145049cd88d822cd195528b1c3fb7674d7ec28ff9de3b4b969adf263902f6c0c"
  license "MIT"

  depends_on "python@3.14"

  resource "evok-build" do
    url "https://files.pythonhosted.org/packages/d3/55/5f3e1cd4cfeb4d467358615fcd625e650597a4e9c04beef48ae989bb6110/evok_build-0.2.1.tar.gz"
    sha256 "9885a3709665f5a17a766c02b89f73148a4d16fc42fd77b6c9fac3cf4706576f"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "evok #{version}", shell_output("#{bin}/ev --version")
    assert_match "evok #{version}", shell_output("#{bin}/evok --version")
    assert_match "usage: ev env packages", shell_output("#{bin}/ev env packages --help")
    system libexec/"bin/python", "-c", "import evok; import evok_build"
  end
end
