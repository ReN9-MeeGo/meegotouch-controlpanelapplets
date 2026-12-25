include applet.mk
NAME    := libwallpaperapplet2.so
QTMODS  := core gui dbus
SRCDIRS := src/wallpaperapplet2 src
STYLES  := wallpaperviewwidgetstyle
UNITS   := debug wallpaperconfiguration wallpaperutils wallpaperworkerthread gridimagewidget \
           wallpaperdescriptor_p wallpaperdescriptor wallpaperlist wallpapercellcreator wallpapermodel \
           wallpaperbusinesslogic wallpaperapplet wallpaperwidget wallpaperlistsheet wallpapereditorsheet \
           wallpaperviewwidget wallpaperitrans wallpaperimagecontentprovider moc_gridimagewidget \
           moc_wallpaperdescriptor moc_wallpapermodel moc_wallpaperlist moc_wallpaperbusinesslogic \
           moc_wallpaperapplet moc_wallpaperwidget moc_wallpaperlistsheet moc_wallpapereditorsheet \
           moc_wallpaperviewwidgetstyle moc_wallpaperviewwidget moc_wallpaperitrans moc_wallpaperimagecontentprovider_p \
           moc_wallpaperimagecontentprovider gen_wallpaperviewwidgetstyledata
# gives the operand order of one compare in QList<QUrl>::append()
XFLAGS_wallpapermodel := -include MWidget
