class EvokBuild < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python build backend for Evok"
  homepage "https://github.com/wispsy/evok/tree/main/packages/evok-build"
  url "https://files.pythonhosted.org/packages/de/ff/542c193d228b4a79f4ec5fefd1725dd5461f3f18ab139a7cb9f2d4f490e6/evok_build-0.2.2.tar.gz"
  sha256 "8548dfdcf12df61f4e71484e914cbb9c2146dcd37ca2a421a68b58086cb0d94d"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    system libexec/"bin/python", "-c", <<~PYTHON
      from importlib.metadata import version
      from evok_build import Builder, Project

      assert version("evok-build") == "#{version}"
    PYTHON
  end
end
