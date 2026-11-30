# AGENTS.md

Guidance for AI coding agents (Claude Code, Codex, Copilot, ...) working in this repository.

## AI policy

Read the [policy on generative AI](doc/ai_policy.rst). In short:

* Do not open issues or pull requests, and do not comment on them, on your own.
  A person must check the change and submit it.
* Do not commit, push, delete files or remove directories unless explicitly asked.
* The pull request must disclose that AI was used, which tool and for which part.

## Files

* `ontologies/panet/` and `ontologies/nexus/` are copies of upstream ontologies: do not edit them.
* `src/esrf_ontologies/db/*.json` and `doc/_ext/techniques.json` are generated: do not edit them by hand.
  After changing an `.owl` file, regenerate them with `python ontologies/parse.py`.

## Commands

```bash
pip install -e .[dev]           # development install
python ontologies/parse.py      # regenerate the JSON files from the ontologies
pytest src                      # tests
pre-commit run --all-files      # ruff and ontology checks
```
