class ProbityVerify < Formula
  include Language::Python::Virtualenv

  desc "Check claims against pinned evidence offline, with replayable decisions"
  homepage "https://github.com/probityai/probity/tree/main/packages/probity-verify"
  url "https://files.pythonhosted.org/packages/b9/12/1ddddb84979b5f6cbe102d2505e795dc264c489c25e413604cfd487a7fe4/probity_verify-0.5.2.tar.gz"
  sha256 "e995158e0e30b713826237410728a81e00bdae7fc35d2598f88ed2f5dd43a5d6"
  license "Apache-2.0"

  depends_on "cryptography"
  depends_on "libyaml"
  depends_on "python@3.14"

  resource "agent-evidence-verify" do
    url "https://files.pythonhosted.org/packages/a8/6f/514e589d26aec58394f562309a2272f72edbe5496f8240b217c07c2c0dde/agent_evidence_verify-0.14.0.tar.gz"
    sha256 "73e76251a687b989cce959f0c7a629d498fa10abe131e965e20737468f986036"
  end

  resource "agent-evidence-vocabulary" do
    url "https://files.pythonhosted.org/packages/25/5c/150344bc7e76ce60b7fb4977d6c731e79f7b233ebc0ca0fdb6fda57e7d15/agent_evidence_vocabulary-0.9.0.tar.gz"
    sha256 "9958330e3f67a25d9625395078c8335af61b716ca897090386e597d1134a9c9f"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage: agent-evidence-verify", shell_output("#{bin}/probity-verify --help")
    system libexec/"bin/python", "-c", "import agent_evidence_verify"
  end
end
