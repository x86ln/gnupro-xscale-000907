# gnupro-xscale-000907

The source of Cygnus/Red Hat's GNUPro toolchain for Intel XScale (gcc 2.96, binutils, gas, ld, gdb and the rest of
the Cygnus tree), on the `xscale-000907` branch, recovered from Red Hat's internal CVS repository in December 2026.

| Tag | What it is | gcc identifies itself as |
|---|---|---|
| [`as-received`](../../tree/as-received) | the `xscale-000907` branch through its last commit (top ChangeLog entry 31 August 2001), plus its two release diffs, exactly as received | `2.96-xscale-010827` |
| [`xscale-010413-release`](../../tree/xscale-010413-release) | the 13 April 2001 release: `xscale-010413-release.diff` applied in reverse (108 files) | `2.9-xscale-010413` |
| [`xscale-010827-release`](../../tree/xscale-010827-release) | the 27 August 2001 release: `xscale-010827-release.diff` applied in reverse (44 files) | `2.9-xscale-010827` |

The released compilers call themselves `2.9-xscale-…`; the `2.96` in the branch's version string came after the last
release. The tree is under [`xscale-000907-branch/`](xscale-000907-branch/), with 29 `ChangeLog.Cygnus` files.

## Where it came from

In December 2026 Brendan Conoboy of Red Hat, with Matt Galgoci and Mike Reamy, found a NetApp holding a complete copy of
the Cygnus-era GNUPro CVS repository. The repository as a whole can't be published (its head branch carries other
projects' work behind redact markers), but the gnupro and xscale sources were released publicly at the time, and
Brendan sent each branch through the last commit the releases were built from, with a diff from the branch to each
release tag. The xscale branch was cut about a month before the PlayStation 2's EE branch. Its sibling is published as
[gnupro-00r1](https://github.com/x86ln/gnupro-00r1).

## Why it matters

Cygnus built many embedded compilers from its internal gcc 2.96 tree of 2000, among them the PlayStation 2's EE
compiler, `ee-gcc 2.96-ee-001003-1`, whose source was never released. This branch, named for 7 September 2000 and closest
in time to it, shows how Cygnus's 2.96 code generation changed for an embedded target in those months.

## Verifying it

```
sha256  52485f38efb8f63f8537d485aba205ab2f7a2326d0304857eecfb34d292fe5ec  xscale-000907-branch.tar.xz
```

`git archive as-received` gives back the archive's 20,354 files byte for byte, with their executable bits. Git does
not keep empty directories (23, left by the CVS checkout), file owners or timestamps; the archive is the reference for
those. It has no symbolic links. The archive is also preserved at the Internet Archive:
[gnupro-00r1-xscale-sources-2001](https://archive.org/details/gnupro-00r1-xscale-sources-2001).

To reproduce a release yourself: `cd xscale-000907-branch && patch -R -p0 < ../xscale-010413-release.diff` (or the
010827 diff, from a fresh copy).

## Licence

This is free software. The parts carry their own licences, the GNU General Public License and the GNU Library General
Public License (`COPYING`, `COPYING.LIB` at the top and in each part), with newlib's notice in `COPYING.NEWLIB`.
Each file's own notice governs it.

## Thanks

To Brendan Conoboy, Matt Galgoci and Mike Reamy of Red Hat, who found this and sent it, and to the many people whose
work is recorded in its ChangeLogs.

Preserved and published by Sham Hatwitch.
