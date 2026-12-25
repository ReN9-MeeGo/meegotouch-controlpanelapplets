// The SDK has no qtsparql-tracker-extensions headers. Signatures are the
// exported symbols of libqtsparqltrackerlive.so.0.
#ifndef COMPAT_TRACKERLIVEQUERY_H
#define COMPAT_TRACKERLIVEQUERY_H

#include <QObject>
#include <QList>
#include <QStringList>
#include <QVariant>

class QAbstractItemModel;
class QSparqlConnection;
class TrackerLiveQueryPrivate;
class TrackerPartialUpdaterPrivate;

class TrackerPartialUpdater
{
public:
    enum PlaceInSignal { Subject = 0, Object = 1 };

    TrackerPartialUpdater(const QString &updateQuery);
    TrackerPartialUpdater(const TrackerPartialUpdater &other);
    ~TrackerPartialUpdater();
    TrackerPartialUpdater &operator=(const TrackerPartialUpdater &other);

    void watchClass(const QString &className, const QStringList &predicates,
                    const QString &updateConditions, PlaceInSignal place, int identityColumn);

private:
    TrackerPartialUpdaterPrivate *d;
};

class TrackerLiveQuery : public QObject
{
    Q_OBJECT
public:
    struct CollationColumn {
        CollationColumn(int column, QVariant::Type type, Qt::SortOrder order)
            : column(column), type(type), order(order) {}
        int column;
        QVariant::Type type;
        Qt::SortOrder order;
    };

    TrackerLiveQuery(const QString &query, int columnCount, QSparqlConnection &connection);
    ~TrackerLiveQuery();

    void setIdentityColumns(const QList<int> &columns);
    void setCollationColumns(const QList<CollationColumn> &columns);
    void addUpdater(const TrackerPartialUpdater &updater);
    void setUpdatesEnabled(bool enabled);
    QAbstractItemModel *model() const;
    void start();

Q_SIGNALS:
    void initialQueryFinished();

private:
    TrackerLiveQueryPrivate *d;
};

#endif
