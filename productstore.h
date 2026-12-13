#ifndef PRODUCTSTORE_H
#define PRODUCTSTORE_H

#include <QObject>
#include <QString>

class ProductStore : public QObject
{
    Q_OBJECT
public:
    explicit ProductStore(QObject *parent = nullptr);

    // Full path of products.json (useful to find the file on disk)
    Q_INVOKABLE QString filePath() const;

    // "" = file does not exist yet, "ERROR" = file could not be read
    Q_INVOKABLE QString loadJson() const;

    // Writes the text safely (old file stays intact if writing fails)
    Q_INVOKABLE bool saveJson(const QString &json) const;
};

#endif // PRODUCTSTORE_H