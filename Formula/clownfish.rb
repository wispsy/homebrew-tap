class Clownfish < Formula
  include Language::Python::Virtualenv

  desc "Lightweight, zero-dependency modern terminal emulator"
  homepage "https://github.com/wispsy/clownfish"
  url "https://files.pythonhosted.org/packages/80/52/6e3e805386c624931193e937991ab73c43bbb0579ff3a6837220a36e2a31/clownfish-0.8.0.tar.gz"
  sha256 "a124bf59f190850c83159c7f64f0b98cfb9698db463469e480fdfdbf9b8d08ef"
  license "MIT"

  depends_on "python@3.14"
  depends_on "python-tk@3.14"

  resource "published-wheel" do
    url "https://files.pythonhosted.org/packages/d8/f1/06af4717f3f91de7fecb8b829c4f9602d897292899b034d5aa7de24f4d46/clownfish-0.8.0-py3-none-any.whl"
    sha256 "2fd6cb9b4e147cb329d24dbe4fdf699cef422fe275cb7a18d9ad9ca908c10367"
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
