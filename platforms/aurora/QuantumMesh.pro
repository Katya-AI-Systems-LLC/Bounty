TEMPLATE = app
TARGET = quantum-mesh
QT += core quick network bluetooth
CONFIG += c++17

SOURCES += \
    src/main.cpp \
    src/meshmanager.cpp

HEADERS += \
    include/meshmanager.h

RESOURCES += \
    resources/resources.qrc

# Aurora OS specific
target.path = /usr/bin
INSTALLS += target

# Sailfish OS
SAILFISHAPP_ICONS = 86x86 108x108 128x128 256x256

