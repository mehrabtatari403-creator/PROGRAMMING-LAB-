#include "productstore.h"

#include <QDebug>
#include <QDir>
#include <QFile>
#include <QSaveFile>
#include <QStandardPaths>

ProductStore::ProductStore(QObject *parent)
    : QObject(parent)
{
}

QString ProductStore::filePath() const
{
    const QString folder = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir().mkpath(folder);
    return folder + "/products.json";
}

QString ProductStore::loadJson() const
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

bool ProductStore::saveJson(const QString &json) const
{
    QSaveFile file(filePath());
    if (!file.open(QIODevice::WriteOnly)) {
        qWarning() << "Could not open for writing:" << filePath();
        return false;
    }
    file.write(json.toUtf8());
    return file.commit();
}