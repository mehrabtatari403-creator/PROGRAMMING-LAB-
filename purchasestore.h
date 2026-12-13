#ifndef PURCHASESTORE_H
#define PURCHASESTORE_H

#include <QObject>
#include <QString>

class PurchaseStore : public QObject
{
    Q_OBJECT

public:
    explicit PurchaseStore(QObject *parent = nullptr);

    Q_INVOKABLE QString filePath() const;
    Q_INVOKABLE QString loadJson() const;
    Q_INVOKABLE bool saveJson(const QString &json) const;
};

#endif // PURCHASESTORE_H