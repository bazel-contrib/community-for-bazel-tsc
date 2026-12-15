# Community for Bazel TSC

This repository holds the governance records of the Community for Bazel
Technical Steering Committee (TSC).

## What's in this repo

- **[CHARTER.md](CHARTER.md):** the LF Projects technical charter.
- **[GOVERNANCE.md](GOVERNANCE.md):** membership rules the charter leaves to
  the TSC. Proposed; it takes effect with the membership amendment to the
  charter.
- **[MEMBERS.md](MEMBERS.md):** current TSC members.
- **[sigs/](sigs/README.md):** the SIG list, charters, and process for starting
  or closing a SIG.
- **[policies/](policies/):** other TSC policies, each added by PR.

## How changes are made

The TSC decides policies and most membership changes by vote. A pull request
records the decision and is merged after any required vote passes.
[GOVERNANCE.md](GOVERNANCE.md) lists the membership changes that do not need a
vote.

## Formatting

Markdown is formatted with Prettier, run through Bazel.

To format every Markdown file, run this from the repo root:

```sh
bazel run //:format
```

To check the formatting, as CI does:

```sh
bazel test //...
```

## Meeting notes and announcements

Meeting notes and announcements are posted in
[GitHub Discussions](https://github.com/cgrindel/community-for-bazel-tsc/discussions).

## Future home

We intend to propose moving this repository to the
[bazel-contrib](https://github.com/bazel-contrib) organization.
