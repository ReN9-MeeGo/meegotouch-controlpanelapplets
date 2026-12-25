include applet.mk
NAME    := libdisplayapplet.so
QTMODS  := core gui dbus
SRCDIRS := src/displayapplet src
UNITS   := debug displayapplet displaywidget brightnessbrief displaybusinesslogic moc_displayapplet \
           moc_displaywidget moc_brightnessbrief moc_displaybusinesslogic
