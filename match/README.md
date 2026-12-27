# Matching build of the control panel applets 0.21.13-1+0m8 (Harmattan PR1.3)

The first commit is Nokia's source of 0.21.10-1+0m7 from the PR1.2 source DVD. The commits after it
are the changes up to 0.21.13-1, reconstructed from the binaries: comments, names of local variables
and the wording of the messages are not Nokia's. Installed files that are not code did not change.

    make all-targets                          # build and compare every applet
    make T=display link check V=-v            # one applet, see targets/
    bash tools/cmpfiles.sh PKG/duicontrolpanel-displayapplet_*

The headers of libduicontrolpanel 0.14.7.1 are taken from `../duicontrolpanel-pr13` (`DCPSRC`), the
ones in the SDK are older.

Build facts:

- `-O2 -fno-omit-frame-pointer -fno-strict-overflow -fPIC`, hidden visibility, `--as-needed`,
  release build (`QT_NO_DEBUG`).
- All optional parts of `configure` are on, see `DEFS` in `applet.mk`.
- `compat/` has what the SDK lacks. `thumbnailer/` is from libthumbnailer (LGPL). The headers for
  libprofile, ContentManager and qtsparql-tracker-extensions declare only what is used here, from
  the exported symbols. `mce/` and `devicelock/` add newer constants to the SDK header.

Result: every function is equal. `wallpapermodel.cpp` needs an extra header in front (`XFLAGS_*`) to
get the operand order of one `cmp`. Without it the code is equivalent: only the `bne` after it uses
the flags.

Differences that stay in all applets:

- moc's strings are in another order, because Nokia's moc was built by another compiler.
  `tools/mocdata.py` compares the decoded tables: they are equal.
- The C start-up code comes from another build of the toolchain (28 bytes in `.text`).

Nothing here was run on a device.

Needed next to this repo, all settable on the make command line: the Madde SDK (`MADDE`), the
extracted PR1.3 packages (`PKGS`), the libraries to link with (`LIBDIRS`) and the headers of
libmeegotouch 0.25.10-1 (`MTHDRS`, made by `match/meegotouch-headers.sh` in meegotouchhome-pr13).

## NON_MATCHING

Bug fixes and other changes that do not match Nokia's binary are behind
`#ifdef NON_MATCHING`. It is off by default, and the matching build must stay
without it. The arm64 packages turn it on.
