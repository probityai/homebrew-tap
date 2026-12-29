# homebrew-tap

Homebrew formulas for the command line tools in the [probityai](https://github.com/probityai) repositories.

For anyone on macOS or Linux who wants these tools on their path without managing a Python environment.

```sh
brew install probityai/tap/probity-verify
brew test probityai/tap/probity-verify
```

The verifier formula keeps its original Homebrew name. It runs the [agent-evidence-verify](https://pypi.org/project/agent-evidence-verify/) reader under the `probity-verify` command.

Each formula installs its pinned PyPI release into a separate virtual environment. CI builds every formula from source on macOS and Linux. To check an installation, run `brew test` with the same formula name.

| Formula | Commands tested by CI | Source |
| --- | --- | --- |
| [`probity-verify`](Formula/probity-verify.rb) | `probity-verify` | [probityai/probity](https://github.com/probityai/probity/tree/main/packages/probity-verify) |
| [`agent-evidence-vectors`](Formula/agent-evidence-vectors.rb) | `agent-evidence-vectors`, `agent-evidence-heldout` | [probityai/agent-evidence-vectors](https://github.com/probityai/agent-evidence-vectors) |
| [`agent-evidence-admission`](Formula/agent-evidence-admission.rb) | `agent-evidence-admission` | [probityai/agent-evidence-vectors/packages/admission](https://github.com/probityai/agent-evidence-vectors/tree/main/packages/admission) |
| [`agent-evidence-observer`](Formula/agent-evidence-observer.rb) | `agent-evidence-observer` | [probityai/probity](https://github.com/probityai/probity/tree/main/packages/agent-evidence-observer) |

Run `agent-evidence-vectors` with no arguments to check the bundled cases against the reference verifier. The command prints one PASS or FAIL row per case.

```sh
brew install probityai/tap/agent-evidence-vectors
agent-evidence-vectors
```

For new Python projects, run `python -m pip install agent-evidence-verify`. Existing Python projects can keep the `probity-verify` compatibility package while they migrate. Issues with a tool belong in its source repository. Issues with a formula belong here.
