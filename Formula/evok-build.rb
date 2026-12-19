class EvokBuild < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python build backend for Evok"
  homepage "https://github.com/wispsy/evok/tree/main/packages/evok-build"
  url "https://files.pythonhosted.org/packages/d3/55/5f3e1cd4cfeb4d467358615fcd625e650597a4e9c04beef48ae989bb6110/evok_build-0.2.1.tar.gz"
  sha256 "9885a3709665f5a17a766c02b89f73148a4d16fc42fd77b6c9fac3cf4706576f"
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
