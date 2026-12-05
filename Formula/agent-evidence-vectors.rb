class AgentEvidenceVectors < Formula
  include Language::Python::Virtualenv

  desc "Conformance corpora and reference verifiers for agent evidence records"
  homepage "https://github.com/probityai/agent-evidence-vectors"
  url "https://files.pythonhosted.org/packages/ef/35/f1f7718218925ec2f26f058cb64df3d780f6270eb84ed073d8d03cf78b2b/agent_evidence_vectors-0.40.0.tar.gz"
  sha256 "2f69a97b4eecea5dd270a14906dc68615f04bfd85b4f9121290ccc951601bb2f"
  license "Apache-2.0"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    # Runs the bundled conformance vectors against the reference verifier.
    assert_match "PASS", shell_output("#{bin}/agent-evidence-vectors")
    assert_match "usage: agent-evidence-heldout", shell_output("#{bin}/agent-evidence-heldout --help")
  end
end
