class EvokBuild < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python build backend for Evok"
  homepage "https://github.com/wispsy/evok/tree/main/packages/evok-build"
  url "https://files.pythonhosted.org/packages/source/e/evok-build/evok_build-0.2.0.tar.gz"
  sha256 "697b08d07fbc9e914eefd135f1e5d7513ab1214a251b77f6f52c9f295497d5fe"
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
