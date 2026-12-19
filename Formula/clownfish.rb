class Clownfish < Formula
  include Language::Python::Virtualenv

  desc "Lightweight, zero-dependency modern terminal emulator"
  homepage "https://github.com/wispsy/clownfish"
  url "https://files.pythonhosted.org/packages/source/c/clownfish/clownfish-0.7.0.tar.gz"
  sha256 "a5a59f1bde70f7260c3b8827c229b619da4298d10561cee2e0470cfe7dc11371"
  license "MIT"
  revision 1

  depends_on "python@3.14"
  depends_on "python-tk@3.14"

  resource "published-wheel" do
    url "https://files.pythonhosted.org/packages/5b/9a/f3e788a921685ecda6da9e0b48b25dd858a992ec89bfec83841c96707d04/clownfish-0.7.0-py3-none-any.whl"
    sha256 "4b1d033323f293259bc371c96868d3a0a30b0bb63920bd798ae532ab50e4b73b"
  end

  def install
    venv = virtualenv_create(libexec, "python3.14", system_site_packages: false)
    venv.pip_install_and_link resource("published-wheel")
  end

  test do
    assert_match "clownfish #{version}", shell_output("#{bin}/clownfish --version")
    system libexec/"bin/python", "-c", "import tkinter; import clownfish"
  end
end
