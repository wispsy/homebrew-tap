class Peaches < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python source verification, advice, and test execution"
  homepage "https://github.com/wispsy/peaches"
  url "https://files.pythonhosted.org/packages/source/p/peaches/peaches-0.8.0.tar.gz"
  sha256 "8afb2c9d2516938fb784025ac45c9152e6f4d6d48ca75f3be96a70093d5e9d05"
  license "MIT"

  depends_on "python@3.14"

  resource "evok-build" do
    url "https://files.pythonhosted.org/packages/c1/ff/28edca24b791f368cd0bce19bdeefc213ae81c3ef558ac715c90b8d6fcef/evok_build-0.2.0-py3-none-any.whl"
    sha256 "6d63ddd589efb10136fa724483ac89955664404253cb7bd2035e648f62ad1940"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl"
    sha256 "81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2"
  end

  resource "parse-py3" do
    url "https://files.pythonhosted.org/packages/62/67/848010fecd908c0db65acdd42d84257acf23c9dfd5ba75d425fec24cb9b5/parse_py3-0.1.0-py3-none-any.whl"
    sha256 "d5946ff37190b7cafbd4c38afeb86b16d2aaee122a4423c6a4fa4b1c9866bcd3"
  end

  def install
    venv = virtualenv_create(libexec, "python3.14", system_site_packages: false)
    venv.pip_install resources
    venv.pip_install_and_link buildpath, build_isolation: false
  end

  test do
    (testpath/"example.py").write("print('hello')\n")
    system bin/"peaches", "check", "example.py"
    system libexec/"bin/python", "-c",
           "from importlib.metadata import version; assert version('peaches') == '#{version}'"
  end
end
