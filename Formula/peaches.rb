class Peaches < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python source verification, advice, and test execution"
  homepage "https://github.com/wispsy/peaches"
  url "https://files.pythonhosted.org/packages/14/97/7ce455d940a56e3958fd4c2396e0426c604cff843160e2d63df5c8e600cc/peaches-0.12.0.tar.gz"
  sha256 "a0f53e235855c9efa96e47d195ce8efae338dffb311357a73c53f2e098ef9855"
  license "MIT"

  depends_on "python@3.14"

  resource "evok-build" do
    url "https://files.pythonhosted.org/packages/5b/d4/daf45c533a3fc6836c2113aa3d6800584ecfbf4263c96c48a2d84be9e5a5/evok_build-0.2.2-py3-none-any.whl"
    sha256 "80487c6b32f6600e401c4cc42174f3641552d2d48a548f06bdaf81d1b1c1b3d0"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl"
    sha256 "81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2"
  end

  resource "parse-py3" do
    url "https://files.pythonhosted.org/packages/3c/a5/368b7744ac7fee7eaf4855e999e481609c192024c7466e0e3820165efb73/parse_py3-0.1.1-py3-none-any.whl"
    sha256 "019520a253e378fc11e1e1f6c10312f606cfca10c147f6d4e2e8681b6578f603"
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
