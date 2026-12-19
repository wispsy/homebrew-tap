class Evok < Formula
  include Language::Python::Virtualenv

  desc "Programmable Python package management and builds"
  homepage "https://github.com/wispsy/evok"
  url "https://files.pythonhosted.org/packages/source/e/evok/evok-0.9.0.tar.gz"
  sha256 "9b1950962defdc3a685928f04853ac4792e71ade80389d628643cdfd77c8fc43"
  license "MIT"

  depends_on "python@3.14"

  resource "evok-build" do
    url "https://files.pythonhosted.org/packages/source/e/evok-build/evok_build-0.2.0.tar.gz"
    sha256 "697b08d07fbc9e914eefd135f1e5d7513ab1214a251b77f6f52c9f295497d5fe"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "evok #{version}", shell_output("#{bin}/ev --version")
    assert_match "evok #{version}", shell_output("#{bin}/evok --version")
    assert_match "usage: ev env packages", shell_output("#{bin}/ev env packages --help")
    system libexec/"bin/python", "-c", "import evok; import evok_build"
  end
end
