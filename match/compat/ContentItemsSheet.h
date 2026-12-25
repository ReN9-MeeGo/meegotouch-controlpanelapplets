// The SDK has no ContentManager headers. Signatures are the exported symbols
// of libcontentmanager.so.0; the size comes from operator new in the applet.
#ifndef COMPAT_CONTENTITEMSSHEET_H
#define COMPAT_CONTENTITEMSSHEET_H

#include <MSheet>
#include <QStringList>

class ContentItemsSheet : public MSheet
{
    Q_OBJECT

public:
    ContentItemsSheet();
    virtual ~ContentItemsSheet();

    void initialize(QStringList &selectedItems, bool singleSelection);
    void setInvertedLayout(bool inverted);
    void setContentTypes(const QStringList &contentTypes);

signals:
    void doneClicked();
    void itemClicked(const QString &item);

private:
    void *d_ptr;
};

#endif
