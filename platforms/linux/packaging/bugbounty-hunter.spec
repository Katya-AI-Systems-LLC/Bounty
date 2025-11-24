Name:           bugbounty-hunter
Version:        1.0.0
Release:        1%{?dist}
Summary:        Cross-platform bug hunting and bug bounty management application

License:        MIT
URL:            https://bugbountyhunter.com
Source0:        %{name}-%{version}.tar.gz

BuildRequires:  cmake >= 3.20
BuildRequires:  gcc-c++ >= 10
BuildRequires:  gtk4-devel
BuildRequires:  glib2-devel
Requires:       glibc >= 2.31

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
mkdir -p %{buildroot}/usr/share/icons/hicolor/256x256/apps
cp build/BugBountyHunter %{buildroot}/usr/bin/bugbounty-hunter
cp bugbounty-hunter.desktop %{buildroot}/usr/share/applications/
# cp icon.png %{buildroot}/usr/share/icons/hicolor/256x256/apps/

%files
/usr/bin/bugbounty-hunter
/usr/share/applications/bugbounty-hunter.desktop
# /usr/share/icons/hicolor/256x256/apps/icon.png

%changelog
* $(date +"%a %b %d %Y") Bug Bounty Hunter Team <dev@bugbountyhunter.com> - 1.0.0-1
- Initial release

