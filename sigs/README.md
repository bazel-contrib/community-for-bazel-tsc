# Special Interest Groups

SIGs bring people together to collaborate on a well-defined area of Bazel.
They work in public and need community members ready to contribute. A SIG is
not a support forum; a mailing list alone is not a reason to start one.

## Current SIGs

- [Android](android-sig/CHARTER.md)
- [Bazel IntelliJ IDE plug-in](bazel-intellij/CHARTER.md)
- [Rules Authors](rules-authors/CHARTER.md)

These charters and templates were moved from
[`bazelbuild/community`](https://github.com/bazelbuild/community/tree/main/sigs).
SIG leads are responsible for keeping their charters current.

## Start a SIG

1. Talk with interested community members. Identify the shared work, likely
   goals, contributors, and resources the group will need. Check that at least
   two people are willing to lead and that there is enough interest to sustain
   the group.
2. Draft a charter using the
   [SIG charter template](templates/SIG-charter-template.md) and complete the
   [SIG request template](templates/SIG-request-template.md). Each SIG needs a
   publicly accessible mailing list. Regular calls and chat are optional.
3. Open a PR adding the proposed charter under `sigs/` and include the
   completed request in the PR description. The TSC reviews and decides whether
   to onboard the SIG. TSC approval of the PR records the decision.
4. After approval, set up the agreed resources, post the charter to the mailing
   list, and announce the SIG to the Bazel community.

Before opening a formal proposal, consult the Bazel product team at
<product@bazel.build>. Proposals may need discussion and revision before the
TSC decides.

SIG charters must name an administrator and at least one lead. These roles may
be held by the same person. Charters must follow the
[Bazel Code of Conduct](https://github.com/bazelbuild/bazel/blob/HEAD/CODE_OF_CONDUCT.md).
Membership may be open or subject to approval by the SIG administrator.

## Close a SIG

A SIG may propose to close itself, or the TSC may propose closing an inactive
SIG that no longer has a useful purpose or interested community. Propose the
change in a PR explaining the closure. The TSC decides whether to offboard the
SIG; TSC approval of the PR records the decision. Keep the charter in this repo
for the record and remove the SIG from the current list above.
