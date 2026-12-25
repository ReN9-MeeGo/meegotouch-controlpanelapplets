include applet.mk
NAME    := libbatteryapplet.so
QTMODS  := core gui dbus
SRCDIRS := src/batteryapplet src
UNITS   := debug batteryapplet batterywidget batterybusinesslogic percentagecontainer slidercontainer \
           batteryimage moc_batteryapplet moc_batterywidget moc_batterybusinesslogic moc_slidercontainer \
           moc_batteryimage
