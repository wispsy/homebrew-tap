class Peaches < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python source verification, advice, and test execution"
  homepage "https://github.com/wispsy/peaches"
  url "https://files.pythonhosted.org/packages/12/80/94646ee79ddb9d5d9279091e330c8a82b1d75409a24a5e39ee6d1c8a6482/peaches-0.8.1.tar.gz"
  sha256 "7eaecec6f14c67cce1720873c81e89ecd6a8ebb3edc66e91fde2f6ffc2f48210"
  license "MIT"

  depends_on "python@3.14"

  resource "evok-build" do
    url "https://files.pythonhosted.org/packages/26/05/8afc2bd5551be8e37558b8a1fafbc38e05ff3b5ab4638d2b0ceab8d04aa1/evok_build-0.2.1-py3-none-any.whl"
    sha256 "0f98a772d1bedcf3bec4c530119e179c9dfb4677bea33d929fbd1f6cf3d56fb2"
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
