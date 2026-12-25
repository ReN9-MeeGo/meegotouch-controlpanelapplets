include applet.mk
NAME    := libresetapplet.so
QTMODS  := core gui dbus
SRCDIRS := src/resetapplet src
UNITS   := debug resetbusinesslogic resetapplet resetwidget resetbrief moc_resetbusinesslogic moc_resetapplet \
           moc_resetwidget moc_resetbrief
