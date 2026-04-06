Name:           nfsqa-cthon04
Version:        1.0.0
Release:        1%{?dist}
Summary:        Connectathon NFS test suite (cthon04)
License:        BSD-3-Clause
URL:            https://github.com/phdeniel/cthon04
Source0:        %{name}-%{version}.tar.gz

BuildRequires:  gcc
BuildRequires:  make
BuildRequires:  glibc-devel
BuildRequires:  git

Requires:       nfs-utils

%description
Classic NFS interoperability test suite covering basic filesystem
operations, general load tests, special edge cases, and network
file locking. Requires kernel NFS mount.

%prep
%setup -q

%build
make %{?_smp_mflags}

%install
mkdir -p %{buildroot}/opt/nfsqa/cthon04
cp -a basic general special lock %{buildroot}/opt/nfsqa/cthon04/
cp -a runtests tests.init server %{buildroot}/opt/nfsqa/cthon04/ 2>/dev/null || true
cp -a Makefile %{buildroot}/opt/nfsqa/cthon04/
mkdir -p %{buildroot}%{_bindir}
install -m 755 bin/nfsqa-cthon04-run %{buildroot}%{_bindir}/

%files
/opt/nfsqa/cthon04/
%{_bindir}/nfsqa-cthon04-run

%changelog
* Sat Apr 05 2026 NextNFS QA <nfsqa@localhost> - 1.0.0-1
- Initial RPM packaging of cthon04 for NFS QA testing
