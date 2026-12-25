include applet.mk
NAME    := libsoundsettingsapplet.so
QTMODS  := core gui dbus
SRCDIRS := src/soundsettingsapplet src
UNITS   := debug drilldownitem trackerconnection profilebackend profiledatainterface alerttone \
           alerttoneappletmaps profilecontainer alerttoneappletwidget alerttonebrowser alerttonebrowsersheet \
           alerttonedefaults alerttonedefaultsmodel alerttonepreview alerttonetoplevel alerttonewidget \
           gconfstringcombo profileintcombo qprofilevalue qtrackedvariant soundsettingsutils \
           soundsettingsapplet alerttonebrowserstylable profilewidgetcontainer moc_drilldownitem \
           moc_trackerconnection moc_profilebackend moc_profiledatainterface moc_alerttone moc_profilecontainer \
           moc_alerttoneappletwidget moc_alerttonebrowser moc_alerttonebrowsersheet moc_alerttonedefaults \
           moc_alerttonedefaultsmodel moc_alerttonepreview moc_alerttonetoplevel moc_alerttonewidget \
           moc_gconfstringcombo moc_profileintcombo moc_qprofilevalue moc_qtrackedvariant \
           moc_soundsettingsapplet moc_alerttonebrowserstylable moc_profilewidgetcontainer
