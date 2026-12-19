class Clownfish < Formula
  include Language::Python::Virtualenv

  desc "Lightweight, zero-dependency modern terminal emulator"
  homepage "https://github.com/wispsy/clownfish"
  url "https://files.pythonhosted.org/packages/a2/35/3904c7420ceac2696160d83ad8b0fea770dc5afd25d8c51bc6c8a1c923ac/clownfish-0.7.1.tar.gz"
  sha256 "fe5a3005e3ec90453c9fbfe0bd2bb3d3061e82e3ce3cf061faba83c90b593c3d"
  license "MIT"

  depends_on "python@3.14"
  depends_on "python-tk@3.14"

  resource "published-wheel" do
    url "https://files.pythonhosted.org/packages/a1/c3/d9627ee2d91df6dddfc14667cfa7373cfdc64776762411da46f36155c88c/clownfish-0.7.1-py3-none-any.whl"
    sha256 "85ba36d850c38fd2d2d3f4ab5a3d4152d7e0cff7053ea68a0f5e5d574a753891"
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
