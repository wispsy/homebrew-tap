class Immunity < Formula
  include Language::Python::Virtualenv

  desc "Ahead-of-time (AOT) compiled Zsh plugin manager in Python"
  homepage "https://github.com/wispsy/immunity"
  url "https://files.pythonhosted.org/packages/source/i/immunity/immunity-0.2.0.tar.gz"
  sha256 "4fecbffe2f3ce63c597aa1a425af625345e50789d0b2737be305f4865190137c"
  license "MIT"

  depends_on "python@3.14"

  resource "evok-build" do
    url "https://files.pythonhosted.org/packages/c1/ff/28edca24b791f368cd0bce19bdeefc213ae81c3ef558ac715c90b8d6fcef/evok_build-0.2.0-py3-none-any.whl"
    sha256 "6d63ddd589efb10136fa724483ac89955664404253cb7bd2035e648f62ad1940"
  end

  def install
    venv = virtualenv_create(libexec, "python3.14", system_site_packages: false)
    venv.pip_install resources
    venv.pip_install_and_link buildpath, build_isolation: false
  end

  test do
    assert_match "immunity #{version}", shell_output("#{bin}/immunity --version")
    assert_match "Immunity Zsh Integration", shell_output("#{bin}/immunity init")
    system libexec/"bin/python", "-c", "import immunity; assert immunity.__version__ == '#{version}'"
  end
end
