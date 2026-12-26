#include "purchasestore.h"

#include <QDebug>
#include <QDir>
#include <QFile>
#include <QSaveFile>
#include <QStandardPaths>

PurchaseStore::PurchaseStore(QObject *parent)
    : QObject(parent)
{
}

QString PurchaseStore::filePath() const
{
    const QString folder = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir().mkpath(folder);
    return folder + "/purchases.json";
}

QString PurchaseStore::loadJson() const
{
    QFile file(filePath());
    if (!file.exists())
        return QString();

    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << "Could not read" << filePath();
        return QStringLiteral("ERROR");
    }
    return QString::fromUtf8(file.readAll());
}

bool PurchaseStore::saveJson(const QString &json) const
{
    QSaveFile file(filePath());
    if (!file.open(QIODevice::WriteOnly)) {
        qWarning() << "Could not open for writing:" << filePath();
        return false;
    }
    file.write(json.toUtf8());
    return file.commit();
}