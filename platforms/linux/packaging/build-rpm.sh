#!/bin/bash
# RPM Package Builder

set -e

VERSION="1.0.0"
PACKAGE_NAME="bugbounty-hunter"
RPM_DIR="rpm-package"

# Create RPM structure
mkdir -p $RPM_DIR/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

# Create spec file
cat > $RPM_DIR/SPECS/${PACKAGE_NAME}.spec << EOF
Name:           $PACKAGE_NAME
Version:        $VERSION
Release:        1%{?dist}
Summary:        Cross-platform bug hunting and bug bounty management application

License:        MIT
URL:            https://bugbountyhunter.com
Source0:        %{name}-%{version}.tar.gz

BuildRequires:  cmake
BuildRequires:  gcc-c++
Requires:       glibc

%description
Bug Bounty Hunter is a comprehensive application for managing bug bounty programs,
conducting OSINT research, and tracking security vulnerabilities.

%prep
%setup -q

%build
cmake -B build -S . -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release

%install
mkdir -p %{buildroot}/usr/bin
mkdir -p %{buildroot}/usr/share/applications
cp build/BugBountyHunter %{buildroot}/usr/bin/bugbounty-hunter
cp bugbounty-hunter.desktop %{buildroot}/usr/share/applications/

%files
/usr/bin/bugbounty-hunter
/usr/share/applications/bugbounty-hunter.desktop

%changelog
* $(date +"%a %b %d %Y") Bug Bounty Hunter Team <dev@bugbountyhunter.com> - $VERSION-1
- Initial release
EOF

# Build RPM
rpmbuild -ba $RPM_DIR/SPECS/${PACKAGE_NAME}.spec --define "_topdir $(pwd)/$RPM_DIR"

echo "RPM package created in $RPM_DIR/RPMS/"

