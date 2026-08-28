Name:       harbour-custom-keyboard

Summary:    Custom Keyboard
Version:    26.08
Release:    4
License:    LICENSE
URL:        https://www.stoefelz.com/
Source0:    %{name}-%{version}.tar.bz2
Requires:   sailfishsilica-qt5 >= 0.10.9
BuildRequires:  pkgconfig(sailfishapp) >= 1.0.2
BuildRequires:  pkgconfig(Qt5Core)
BuildRequires:  pkgconfig(Qt5Qml)
BuildRequires:  pkgconfig(Qt5Quick)
BuildRequires:  desktop-file-utils

%description
Create your own keyboard


%prep
%setup -q -n %{name}-%{version}

%build

%qmake5 

%make_build


%install
%qmake5_install



desktop-file-install --delete-original         --dir %{buildroot}%{_datadir}/applications                %{buildroot}%{_datadir}/applications/*.desktop

%files
%defattr(-,root,root,-)
%{_datadir}/%{name}/translations
%{_bindir}/%{name}
%{_datadir}/%{name}
%{_datadir}/applications/%{name}.desktop
%{_datadir}/icons/hicolor/*/apps/%{name}.png

/usr/share/maliit/plugins/com/jolla/layouts/custom-keyboard.qml
/usr/share/maliit/plugins/com/jolla/layouts/CursorSpacebarKey.qml
/usr/share/maliit/plugins/com/jolla/layouts/FastBackspaceKey.qml
/usr/share/maliit/plugins/com/jolla/layouts/custom-keyboard.conf
