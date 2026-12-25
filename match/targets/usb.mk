include applet.mk
NAME    := libusbapplet.so
QTMODS  := core gui dbus
SRCDIRS := src/usbapplet src
UNITS   := debug usbapplet usbview moc_usbapplet moc_usbview
