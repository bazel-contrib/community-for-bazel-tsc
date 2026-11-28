# Community for Bazel TSC

This repository holds the governance records of the Community for Bazel
Technical Steering Committee (TSC).

## What's in this repo

- **[CHARTER.md](CHARTER.md):** the LF Projects technical charter.
- **GOVERNANCE.md:** membership rules the charter leaves to the TSC. Changes
  need a TSC vote. Coming with the membership amendment to the charter.
- **[MEMBERS.md](MEMBERS.md):** current TSC members. Updated by PR after a
  vote.
- **[policies/](policies/):** other TSC policies, each added by PR.

## How changes are made

Changes to membership and policies are made by pull request. A merged pull
request is the record of the decision.

## Formatting and linting

Markdown is formatted with Prettier and linted with Vale. Both run through Bazel.

To format every Markdown file, run this from the repo root:

```sh
bazel run //:format
```

To run the checks, as CI does:

```sh
bazel test //...
```

If Vale flags a name or term that is spelled right, add it to
`tools/lint/vale/config/vocabularies/TSC/accept.txt`.

## Meeting notes and announcements

Meeting notes and announcements are posted in
[GitHub Discussions](https://github.com/cgrindel/community-for-bazel-tsc/discussions).

## Future home

We intend to propose moving this repository to the
[bazel-contrib](https://github.com/bazel-contrib) organization.
