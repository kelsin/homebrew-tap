class SyncRoms < Formula
  include Language::Python::Virtualenv

  desc "Download ROMs and BIOS files from an S3 bucket onto handheld SD cards"
  homepage "https://github.com/kelsin/sync-roms"
  url "https://github.com/kelsin/sync-roms/releases/download/v7.18.0/sync_roms-7.18.0.tar.gz"
  sha256 "9b0e9400af56d095fe0e5194c478f9dabd2a1835161a791447104ae2ec614fd2"
  license :cannot_represent

  depends_on "cryptography"
  depends_on "pillow"
  depends_on "python@3.15"

  pypi_packages exclude_packages: %w[cryptography pillow]

  resource "boto3" do
    url "https://files.pythonhosted.org/packages/82/e9/ded9d29041ee3c66440f3adb57893b988d510d2d03517cba95960d231dd8/boto3-1.45.11-py3-none-any.whl"
    sha256 "288727074da59b1950d4ad9c849511e3240a4d8fc8ab52e15fc01cd417ad0268"
  end

  resource "botocore" do
    url "https://files.pythonhosted.org/packages/83/8b/67ad866223fb88a1f6d30a6f5316a42eeb257366ac2d015c23c2a0cfaa78/botocore-1.45.11-py3-none-any.whl"
    sha256 "43607ae241b05d5e1b71898ab635a921b42a09bdd91f0406389d4395ed552475"
  end

  resource "jmespath" do
    url "https://files.pythonhosted.org/packages/14/2f/967ba146e6d58cf6a652da73885f52fc68001525b4197effc174321d70b4/jmespath-1.1.0-py3-none-any.whl"
    sha256 "a5663118de4908c91729bea0acadca56526eb2698e83de10cd116ae0f4e97c64"
  end

  resource "linkify-it-py" do
    url "https://files.pythonhosted.org/packages/fe/e2/e26daa8172ea1ca04bb6e1f54985f3089b5b1a565de84a0a1b7e28a91c3d/linkify_it_py-2.2.3-py3-none-any.whl"
    sha256 "6f559c39c0a40dcb935f3b1e98c7ee6c82d9f1fe6da4d17bdc7be6276b1a647f"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/18/9e/fe8e0e95757f448e97099819bdfcd0efeea28b85abb4944c13fa9165fe16/markdown_it_py-4.4.0-py3-none-any.whl"
    sha256 "54aabf22be5c222fb6267aa11bed4c616658c7cee1ba0dc9bd87a1e3258395ad"
  end

  resource "mdit-py-plugins" do
    url "https://files.pythonhosted.org/packages/14/48/4e237c2bdf843b527a6f5ef23681974335ff92653b5729290d9d44539916/mdit_py_plugins-0.8.0-py3-none-any.whl"
    sha256 "f8a0ef23a46fd7f647512f9df77b66aefeabd9909ac0fa384ccfa5619c06f31d"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl"
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/f3/6a/0fa5bfa0587d7d9285b6d07bfbd1b27bd73cfd934119bd58998e77550c4d/platformdirs-4.16.0-py3-none-any.whl"
    sha256 "b1e850499b77dd0c1d949a34c72f54efa964c59e66eb94bcc9ea05ceeb33dc18"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/1e/69/7571ad1e4f4bc84a53d917d18e4cf0b75c2c71b2ee5baeb44637a91c47f6/pygments-2.21.1-py3-none-any.whl"
    sha256 "25abec17e464ad42ce80606a0f2f9d9097c59868e168ec41f28620c1d74f15e6"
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
    url "https://files.pythonhosted.org/packages/00/a2/a963e6be366a7252a6a503a6871f6e10d0838ac305ae6371b056dfb487a8/s3transfer-0.19.5-py3-none-any.whl"
    sha256 "0b4f8516a5dda809eba31d0838da0222a267363f9d7666fb7f8e03aeed69790f"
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
