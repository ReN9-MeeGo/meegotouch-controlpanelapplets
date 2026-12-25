include applet.mk
NAME    := libaboutapplet.so
QTMODS  := core gui network dbus
SRCDIRS := src/aboutapplet src
UNITS   := debug logowidget aboutbusinesslogic aboutapplet aboutwidget moc_logowidget moc_aboutbusinesslogic \
           moc_aboutapplet moc_aboutwidget
