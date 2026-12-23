# Contributing to mink

Thank you for your interest in contributing to mink. Be respectful,
constructive, and professional.


## Building

mink is built with the newest released Mach compiler that the `mach` range in
`mach.toml` allows, as CI does. mach's install script puts the
compiler in `MACH_INSTALL_DIR`, and `install.ps1` beside it does the same on
Windows. Keep it out of the tree.

```bash
git clone https://github.com/briar-systems/mink.git
cd mink
export MACH_VERSION="$(awk -F'"' '/^\[/{p=($0=="[project]")} p&&/^mach[ \t]*=/{print $2; exit}' mach.toml)"

export MACH_INSTALL_DIR="$PWD/../mach-bin"
curl -fsSL "https://raw.githubusercontent.com/briar-systems/mach/main/dist/install.sh" | sh

../mach-bin/mach dep pull .
../mach-bin/mach build .
```

The library artifact is `libmink`, whose entry is `src/lib/mink.mach`, and the
program artifact is `mink`, whose entry is `src/bin/mink.mach`. A default Linux
x86_64 build writes `out/linux-x86_64/debug/bin/mink`.

Dependencies are `[dep.<name>]` tables in `mach.toml`, and the exact commit of
each is its table's `pin` key. There is no lock file, and `dep/` is ignored.
`mach dep pull .` realizes the pins under `dep/` and `mach dep update` moves
them.


## Checking and formatting

```bash
mach check . -a libmink -a mink
mach fmt --check .
```

The tree is canonical: `mach fmt .` must leave it unchanged before a pull
request is opened. mink implements the format specifications and expects
producers to follow them, and matching another toolchain's output is never a
goal.

CI builds every target once, on linux, then runs the unit tests and the built
program on each host it tests: the program links itself again for every target
and dumps every file of the release, and all hosts must write the same bytes.
A pull request tests linux-x86_64. A release tests every host, and publishes
the very files they ran.


## Branching

- `main` is the only long-lived branch and the target of every pull request.
- `feat/<issue>` and `fix/<issue>` branch off `main` and return to it.
- Releases are `v*` tags on `main`.


## Commits

Commits are small, self-contained, and conventional. The issue number is the
scope:

```
fix(#1234): brief description

Longer explanation if needed.
```

The types are `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `style`,
`ci`, and `perf`. A breaking change marks the type with `!` before the colon:
`feat(#139)!: brief description`. A change with no issue uses `chore: ...` with
no scope, and a release commit is `chore(release): <version>`.


## Pull requests

- Open as a draft targeting `main`, and mark it ready when it is done.
- Link the issue with `Closes #N`.
- Leave `CHANGELOG.md` alone. The changelog is written from the merged
  commits when a release is cut.
- Say briefly what changed and which checks you ran. Every pull request runs
  CI on linux. To test a windows or darwin change before it merges, dispatch
  CI on the branch, which tests every host unless `-f hosts=linux` says
  otherwise.
- Squash merge, so the pull request title is the conventional commit and its
  body the explanation.


## Issues

File issues through the templates and label them across these sets:

- SemVer magnitude: `patch`, `minor`, `major`
- Kind of work: `feature`, `fix`, `removal`, `chore`, `performance`
- Where: `testing`, `tooling`, `doc`
- Severity and state: `critical`, `blocked`, `parked`, `security`
- Discussion: `discussion`

There are no milestones. Work in flight is an open draft pull request, `parked`
marks an issue deliberately set aside until something changes, and every other
open issue is backlog. Themes are epic issues with native sub-issues.


## Versioning

mink follows [semantic versioning](https://semver.org/). A release bump updates
`[project].version` in `mach.toml` in a `chore(release): X.Y.Z` pull request,
and the tag `vX.Y.Z` is created on its merge commit on `main`. CD refuses a tag
that is not on `main`.


## License

By contributing, you agree that your contributions will be licensed under the
[MIT License](LICENSE).
