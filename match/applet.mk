# what debian/rules, configure and the .pro files give every applet
LDKIND  := -shared -Wl,--as-needed
CODEGEN := -fPIC -fvisibility=hidden -fvisibility-inlines-hidden
# libduicontrolpanel 0.14.7.1 headers from the source: the SDK ones are older
DCPSRC  ?= $(HOME)/MeeGo/duicontrolpanel-pr13
INCS     = -I$(CURDIR)/compat -I$(CURDIR)/compat/thumbnailer -I$(TOP)/src/libmeegocontrol -I$(I)/qt4/quillimagefilter $(addprefix -I$(DCPSRC)/lib/src/,include appletdb widget) $(addprefix -I$(I)/,duicontrolpanel qmsystem2 contentaction QtSparql qt4/QtSystemInfo \
           qt4/QtMobility gallery resource/qt4 resource gstreamer-0.10 glib-2.0 libxml2 dbus-1.0) -I$(SYSROOT)/usr/lib/glib-2.0/include \
           -I$(SYSROOT)/usr/lib/dbus-1.0/include
UP      := ../../
DEFS     = '-DM_LIBRARY_NAME="$(basename $(NAME))"' -DPUBLIC_RELEASE -DQT_PLUGIN -DHAVE_QMSYSTEM -DHAVE_CONTENT_MANAGER -DHAVE_LIBPROFILE -DHAVE_LIBRESOURCEQT \
           -DHAVE_QUILL_FILTER -DHAVE_QUILL_METADATA -DHAVE_QTSPARQL -DHAVE_QTSPARQL_LIVE -DHAVE_CONTENT_ACTION \
           -DHAVE_GALLERYCORE -DHAVE_DEVICELOCK
DEFS    += -DMC_EXPORT= '-DM_APPLICATION_EXTENSION_DIR="/usr/lib/meegotouch/applicationextensions"'
