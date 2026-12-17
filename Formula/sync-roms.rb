class SyncRoms < Formula
  include Language::Python::Virtualenv

  desc "Download ROMs and BIOS files from an S3 bucket onto handheld SD cards"
  homepage "https://github.com/kelsin/sync-roms"
  url "https://github.com/kelsin/sync-roms/releases/download/v7.14.0/sync_roms-7.14.0.tar.gz"
  sha256 "01ad27eaaff69da053c26ba6f82302c0f299fecf632a3b2438cdeaf9727e174c"
  license :cannot_represent

  depends_on "cryptography"
  depends_on "pillow"
  depends_on "python@3.15"

  pypi_packages exclude_packages: %w[cryptography pillow]

  resource "boto3" do
    url "https://files.pythonhosted.org/packages/57/4f/08ea355686fc41c6ddda144a28d85162403f546360c5aa1db8e0941fa41e/boto3-1.45.1-py3-none-any.whl"
    sha256 "d8fbe5594a579a03c796b0639ee73186c625c7ed631b157294fce5aa7c1d5bc7"
  end

  resource "botocore" do
    url "https://files.pythonhosted.org/packages/37/02/88c7694ad5294031d838eccd76435e02fee730db8feb09368a00600d7b9e/botocore-1.45.1-py3-none-any.whl"
    sha256 "d833853ec5bf8d2385d2dd5e322082503471c3061e3111bbb610cd42e6f041f8"
  end

  resource "jmespath" do
    url "https://files.pythonhosted.org/packages/14/2f/967ba146e6d58cf6a652da73885f52fc68001525b4197effc174321d70b4/jmespath-1.1.0-py3-none-any.whl"
    sha256 "a5663118de4908c91729bea0acadca56526eb2698e83de10cd116ae0f4e97c64"
  end

  resource "linkify-it-py" do
    url "https://files.pythonhosted.org/packages/1f/83/e125b3abf61031699c393be8209a4f6aeda3e165d95bf50b52a3ba9e9118/linkify_it_py-2.2.1-py3-none-any.whl"
    sha256 "ad74eb256c2a9512b08a6996607ab18f572a77b0b1b8ca89a39325be6d2a7be7"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/c9/31/5f0ac2f1a1c67423c995c731a11cd4ad05d081a2be969d74f868bdb9cc70/markdown_it_py-4.3.0-py3-none-any.whl"
    sha256 "7aa1511a46c39138de78d9eba92ce47e63124d8003fc98b3a351909e04239efa"
  end

  resource "mdit-py-plugins" do
    url "https://files.pythonhosted.org/packages/4d/d3/d07e61326f150944ead0da9d0b39fb20d7fa367bbc951b10fca6bb1c7382/mdit_py_plugins-0.7.0-py3-none-any.whl"
    sha256 "7f8e30403f3dd8bfe3afcdcbc6e61066d3f2e714167507b9c26eb385ec399353"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl"
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/7f/ce/807b8c140698bef8dcd0d878ac05772db37971ba7c31f735aaba62632987/platformdirs-4.15.1-py3-none-any.whl"
    sha256 "0240841bd188c9faa801d410c660650f3996f9e88c630ac94a3e7d9649f0b630"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/71/46/17f022dd3e953bf20a04a028a21ec746d942f8d2af30fa0f124fa0e6a684/pygments-2.21.0-py3-none-any.whl"
    sha256 "2363c69b61c4a97c838da3b130dcd6468f4848992b21a82f2a63ec34377137d9"
  end

  resource "python-dateutil" do
    url "https://files.pythonhosted.org/packages/2f/a9/52b89563d154433d79b51ed1eb4842bf7334cb2696891a7fe135618853d7/python_dateutil-4.0.0-py3-none-any.whl"
    sha256 "a5e246f79eb80475e691bf93862cead98decd8a498cf53ba0516fcdc0f50dc1c"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl"
    sha256 "33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb"
  end

  resource "s3transfer" do
    url "https://files.pythonhosted.org/packages/8a/ed/8594f59638e7c96391c6faa86ed7ff69c08ee18cc384af3cfcb374b711ab/s3transfer-0.19.4-py3-none-any.whl"
    sha256 "9c2dbe1969cf080cbe1da01a99e96875c790dd4c98cfcc87b6f78a88b7b1d34b"
  end

  resource "textual" do
    url "https://files.pythonhosted.org/packages/fb/be/35261223d9416a0751cdff1c7b4a6f881387218a12d439fe22fefebc8c04/textual-8.2.8-py3-none-any.whl"
    sha256 "267375fd402dc8d981457212efa71f0e3365fd17bba144ba9bb3ed7563cb374a"
  end

  resource "textual-image" do
    url "https://files.pythonhosted.org/packages/74/48/517cf9b8414351105d4b1212cc2279b189bee1d87ab9e823cf53f18ab5ac/textual_image-0.14.4-py3-none-any.whl"
    sha256 "d5e1c5f55a67c2b800042da73a8303eb1977f59e6f7526adc65021395b879d78"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl"
    sha256 "481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8"
  end

  resource "tzdata" do
    url "https://files.pythonhosted.org/packages/0a/66/9a06c2227fedfd4919f0eaaa8b94377d9730882a7e4f95823c9a331ab5e1/tzdata-2026.6-py2.py3-none-any.whl"
    sha256 "0a10eec6e13ef16b627fabed9a5f2ba61a62b1c67f327305f4e7e412a70b4aec"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/2a/6c/4df62db7d535c9b55abf7dfc92f86f15234eb82f7f45ce9ffc2be9f70743/urllib3-2.8.1-py3-none-any.whl"
    sha256 "12e17a1ecf5a4b92c85b50e43c624b039033bf0ffadb98f77cd8e53fa57b0435"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "Anbernic", shell_output("#{bin}/sync-roms --devices")
  end
end
