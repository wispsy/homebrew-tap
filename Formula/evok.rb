class Evok < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python package management and builds"
  homepage "https://github.com/wispsy/evok"
  url "https://files.pythonhosted.org/packages/5c/3c/d1c56d608c44a8ed2b87525b58120f4ccc136f2bb8343497b3082d3adbdf/evok-0.11.0.tar.gz"
  sha256 "c5d88d1eb841494f45bc41d78150dfa687a1bcb0d9322fe5ea7635cc492e54bf"
  license "MIT"

  depends_on "python@3.14"

  resource "evok-build" do
    url "https://files.pythonhosted.org/packages/de/ff/542c193d228b4a79f4ec5fefd1725dd5461f3f18ab139a7cb9f2d4f490e6/evok_build-0.2.2.tar.gz"
    sha256 "8548dfdcf12df61f4e71484e914cbb9c2146dcd37ca2a421a68b58086cb0d94d"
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
