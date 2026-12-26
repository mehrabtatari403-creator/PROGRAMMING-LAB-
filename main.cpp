#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "productstore.h"
#include "purchasestore.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    ProductStore productStore;
    PurchaseStore purchaseStore;

    engine.rootContext()->setContextProperty("productStore", &productStore);
    engine.rootContext()->setContextProperty("purchaseStore", &purchaseStore);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("GroceryPOS", "Main");

    return QGuiApplication::exec();
}
