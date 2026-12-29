# homebrew-tap

Homebrew formulas for the command line tools in the [probityai](https://github.com/probityai) repositories.

For anyone on macOS or Linux who wants these tools on their path without managing a Python environment.

```sh
brew install probityai/tap/probity-verify
```

The verifier formula keeps its original Homebrew name. It includes the current Python reader, [agent-evidence-verify](https://pypi.org/project/agent-evidence-verify/), and preserves older commands.

Each formula installs one pinned PyPI release into its own virtual environment. `brew test` runs the tool, and CI builds and tests every formula from source on macOS and Linux.

| Formula | Commands | Source |
| --- | --- | --- |
| [`probity-verify`](Formula/probity-verify.rb) | `probity-verify`, `probity-bundle`, `probity-index` | [probityai/probity](https://github.com/probityai/probity/tree/main/packages/probity-verify) |
| [`agent-evidence-vectors`](Formula/agent-evidence-vectors.rb) | `agent-evidence-vectors`, `agent-evidence-heldout` | [probityai/agent-evidence-vectors](https://github.com/probityai/agent-evidence-vectors) |
| [`agent-evidence-admission`](Formula/agent-evidence-admission.rb) | `agent-evidence-admission` | [probityai/agent-evidence-vectors/packages/admission](https://github.com/probityai/agent-evidence-vectors/tree/main/packages/admission) |
| [`agent-evidence-observer`](Formula/agent-evidence-observer.rb) | `agent-evidence-observer`, `agent-evidence-admit` | [probityai/probity](https://github.com/probityai/probity/tree/main/packages/agent-evidence-observer) |

Running `agent-evidence-vectors` with no arguments checks the bundled conformance vectors against the reference verifier and prints one PASS or FAIL row per vector:

```sh
brew install probityai/tap/agent-evidence-vectors
agent-evidence-vectors
```

For new Python projects, run `python -m pip install agent-evidence-verify`. Existing Python projects can keep the `probity-verify` compatibility package while they migrate. Issues with a tool belong in its source repository. Issues with a formula belong here.
