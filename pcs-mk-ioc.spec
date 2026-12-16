# pcs-mk-ioc.spec -- Gemini North M1 primary control system IOC (EPICS 3.14.12.8)
#
# Same model as ag_mk: this IOC stays on EPICS 3.14 / RTEMS 4.10 and builds
# against the frozen 3.14 world published as two shared RPMs:
#
#     rtems410        RTEMS 4.10 cross-toolchain  -> /gem_sw/targetOS/RTEMS/rtems-4.10
#     epics-base-314  EPICS base R3.14.12.8       -> /gem_sw/epics/R3.14.12.8/base
#
# Both install at their ORIGINAL production paths, and the 13 support modules
# vendored under support/ are symlinked into /gem_sw/prod/R3.14.12.8/support by
# build-support.sh. No configure/RELEASE is edited by the build: the files in
# git are byte-identical to the ones production 3-8-2 was built from.
#
# Production target: MVME6100 = RTEMS-beatnik. RTEMS-mvme2307 is also built,
# as it was in production (configure/CONFIG_SITE), but nothing boots it.

%define name    pcs-mk-ioc
%define arch    %(uname -m)

# DEPLOYMENT LAYOUT -- same as ag_mk: no redirector symlink, version from rpm.
#
# The crate's MOTLoad boot script TFTPs this file from the boot server:
#     /gem_sw/prod/redirector/pcs-mk-ioc
# and RTEMS then reads its startup commands from pcs-mk-ioc.cmd. In SVN days
# pcs-mk-ioc was a hand-made symlink into a versioned directory
# (.../ioc/pcs/mk/3-8-2/bin/RTEMS-beatnik/pcs-mk-ioc.boot). This package
# installs REAL FILES at both paths instead, so `dnf upgrade` swaps the boot
# image, `rpm -qf` says what is deployed, and `dnf downgrade` is a rollback.
#
# The IOC tree goes to an UNVERSIONED path; the version belongs to the package.
%define instdir /gem_sw/prod/R3.14.12.8/ioc/pcs/mk
%define bootdir /gem_sw/prod/redirector
%define _prefix %{instdir}

# Cross-compiled RTEMS objects must not go through the debuginfo machinery or
# be stripped -- they are PowerPC and never execute on the build host.
%global _enable_debug_package 0
%global debug_package %{nil}
%global __os_install_post /usr/lib/rpm/brp-compress %{nil}

%define git_hash %(if [ -n "$GIT_HASH" ]; then echo "$GIT_HASH"; else git rev-parse --short HEAD 2>/dev/null || echo nogit; fi)

Summary: Gemini North PCS (M1) IOC (EPICS 3.14.12.8, RTEMS 4.10 / MVME6100 beatnik)
Name:    %{name}
Version: 3.8.2
Release: 0.git.%{git_hash}%{?dist}
License: EPICS Open License
Group:   Applications/Engineering
Source0: %{name}-%{version}.tar.gz
ExclusiveArch: %{arch}
Prefix:  %{_prefix}

## Pinned exactly, with %{?dist}: the rpm-repo is flat, so an unversioned
## dependency resolves to the highest EVR and .el9 sorts above .el8.
## Same NVRs as ag_mk: one shared 3.14 toolchain.
BuildRequires: epics-base-314-devel = 3.14.12.8-3.gem20190703%{?dist}
BuildRequires: rtems410             = 4.10-0.gem20190703%{?dist}
## db/ is NOT source -- it is generated from the .sch schematics by TDCT, a
## Java tool, at build time.
## Production's tdct 2.17.5, NOT the EPICS 7 "tdct" 2.18.6: from the same
## schematics 2.18.6 writes different databases (dropped sub-sheets, extra PP
## links). RULES.Gem finds it through EPICS, set in %build.
BuildRequires: tdct-314 = 2.17.5-0.gem20190703%{?dist}
BuildRequires: java-1.8.0-openjdk-headless
## The sequencer (seq 2-2-5-3) and its SNL compiler need these.
BuildRequires: re2c bison flex
## asyn's host build: rpcgen for the VXI-11 .rpcl files, libtirpc for the
## Sun RPC headers that EL9 removed from glibc (TIRPC=YES in build-support.sh).
BuildRequires: rpcgen libtirpc-devel
BuildRequires: gcc gcc-c++ make

## No runtime Requires: everything shipped here is cross-compiled for the VME
## target and network-booted by the crate; nothing executes on the install host.
AutoReqProv: no

%package devel
Summary: Developer environment hooks for %{name}
Requires: %{name} = %{version}-%{release}
%description devel
Build-environment glue for working on %{name} in the dev container. Contains
nothing the deployed IOC needs.

%description
The M1 primary mirror control system (PCS) IOC for Gemini North,
cross-compiled for RTEMS-beatnik (MVME6100), the board in production.

Self-contained: the 13 EPICS 3.14 support modules it needs are vendored under
support/ and built from source as part of this package.

%prep
%setup -q

%build
# Production's 3.14 build hosts set EPICS=/gem_sw/epics/R3.14.12.8; the Gemini
# RULES.Gem/CONFIG.Gem run $(EPICS)/extensions/src/tdct (tdct-314) through it.
# The build image's ade.sh points EPICS at the EPICS 7 tree instead.
export EPICS=/gem_sw/epics/R3.14.12.8

# Build IN PLACE at the install path, as production's gembuild did (it built
# 3-8-2 inside /gem_sw/prod/R3.14.12.8/ioc/pcs/mk/3-8-2). The startup script's
# `cd ${INSTALL}` is TOP, so it then names the deployed path. ag_mk instead sets
# INSTALL_LOCATION in RELEASE.local, but this IOC's configure/RELEASE
# (production's, unedited) does not include RELEASE.local, so that has no
# effect here: the first build cd'd into /root/rpmbuild/BUILD.
# Inside the build container only; nothing outside it is touched.
mkdir -p %{instdir}
cp -a . %{instdir}/
cd %{instdir}
# Stage the vendored support modules into the production paths and build them
# in dependency order, then build the IOC itself.
./build-support.sh
make

%install
export DONT_STRIP=1
rm -rf $RPM_BUILD_ROOT
mkdir -p $RPM_BUILD_ROOT%{instdir} $RPM_BUILD_ROOT%{bootdir}

# data/ holds the 19 aO matrices (*.mat). aoCalc.c reads them at runtime from
# ./data/ relative to the IOC's working directory, so they must ship.
# The tree was built in place at %{instdir} (see %%build).
for d in bin db dbd lib data configure iocBoot; do
    [ -d %{instdir}/$d ] && cp -r %{instdir}/$d $RPM_BUILD_ROOT%{instdir}/
done

# Every database must be complete. TDCT does not fail when it cannot resolve a
# sub-schematic -- it writes a partial .db and exits 0. The floors are
# production 3-8-2's record counts (2026-12-15): losing records fails the build.
for spec in m1:7557 M1:7557 sadtop:27 iocAdminRTEMS:105 timeProbe:1; do
    f=$RPM_BUILD_ROOT%{instdir}/db/${spec%%%%:*}.db; want=${spec##*:}
    got=$(grep -c '^record' "$f" 2>/dev/null || echo 0)
    [ "$got" -ge "$want" ] || { echo "ERROR: ${spec%%%%:*}.db has $got records, expected at least $want" >&2; exit 1; }
done

# All 19 matrices, or the aO calculation fails at runtime, not at build time.
n=$(ls $RPM_BUILD_ROOT%{instdir}/data/*.mat 2>/dev/null | wc -l)
[ "$n" -eq 19 ] || { echo "ERROR: data/ has $n .mat files, expected 19" >&2; exit 1; }

B=$RPM_BUILD_ROOT%{instdir}/bin/RTEMS-beatnik
# The boot image is the deliverable. Fail here rather than ship a package that
# only reveals itself when the crate will not boot.
test -f "$B/pcs-mk-ioc.boot"   || { echo "ERROR: no pcs-mk-ioc.boot built" >&2; exit 1; }
test -f "$B/stpcs-mk-ioc.boot" || { echo "ERROR: no stpcs-mk-ioc.boot built" >&2; exit 1; }

# The startup script must cd to the deployed path: not a versioned one, and
# not the rpmbuild BUILD dir.
grep -qx 'cd %{instdir}' "$B/stpcs-mk-ioc.boot" || {
    echo "ERROR: stpcs-mk-ioc.boot does not cd to %{instdir}" >&2
    grep -n '^cd ' "$B/stpcs-mk-ioc.boot" >&2; exit 1; }
# The startup script must not carry a versioned path any more.
if grep -qE '%{instdir}/[0-9]+-[0-9]+' "$B/stpcs-mk-ioc.boot"; then
    echo "ERROR: stpcs-mk-ioc.boot still has a versioned install path" >&2
    grep -nE '%{instdir}/[0-9]+-[0-9]+' "$B/stpcs-mk-ioc.boot" >&2
    exit 1
fi

# The two files the crate reads at boot. Real files, not symlinks.
cp "$B/pcs-mk-ioc.boot" $RPM_BUILD_ROOT%{bootdir}/pcs-mk-ioc
# RTEMS shell redirect: read startup commands from this file.
echo '< %{instdir}/bin/RTEMS-beatnik/stpcs-mk-ioc.boot' \
    > $RPM_BUILD_ROOT%{bootdir}/pcs-mk-ioc.cmd

# DEV ONLY -- -devel subpackage. Re-points the vendored support symlinks at the
# repo when a developer enters the dev container (see build-support.sh).
mkdir -p $RPM_BUILD_ROOT%{_sysconfdir}/profile.d
cat > $RPM_BUILD_ROOT%{_sysconfdir}/profile.d/pcs-mk-ioc.sh <<'EOF'
for _d in /repo /work; do
    if [ -x "$_d/build-support.sh" ] && [ -d "$_d/support" ]; then
        "$_d/build-support.sh" --stage-only >/dev/null 2>&1 || true
        break
    fi
done
unset _d
EOF

%files
%defattr(-,root,root)
%{instdir}
# Deliberately NOT %config(noreplace): an upgrade must overwrite these, that is
# how a new release moves the crate onto new code.
%{bootdir}/pcs-mk-ioc
%{bootdir}/pcs-mk-ioc.cmd

%files devel
%defattr(-,root,root)
%{_sysconfdir}/profile.d/pcs-mk-ioc.sh

%changelog
* Tue Dec 15 2026 Hawi Stecher - 3.8.2-0
- REL-5084: first GitHub pipeline build, migrated from SVN
  (http://sbfsvn02/gemini-sw/gem/trunk/ioc/pcs/mk) with full history.
  Source = production 3-8-2 (SVN release r6873 = trunk r6872, REL-4322).
- Support modules vendored from their SVN release tags, verified against
  /gem_sw/prod/R3.14.12.8/support.
