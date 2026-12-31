CC = gcc
CFLAGS = -Wall -O2
MINIAUDIO_DIR ?= /opt/src/Data2G/native/third_party/miniaudio
LDFLAGS = -ldl -lpthread -lm

TARGET = et-miniaudio
SRC = main.c
VERSION=1.0.0
INSTALL_DIR = /opt/et-miniaudio-$(VERSION)/bin

.PHONY: all install clean

all: $(TARGET)

$(TARGET): $(SRC) $(MINIAUDIO_DIR)/miniaudio.h
	$(CC) $(CFLAGS) -I$(MINIAUDIO_DIR) -o $(TARGET) $(SRC) $(LDFLAGS)

install: $(TARGET)
	@echo "Installing $(TARGET) to $(INSTALL_DIR)..."
	@mkdir -p $(INSTALL_DIR)
	@cp $(TARGET) $(INSTALL_DIR)/
	@chmod 755 $(INSTALL_DIR)/$(TARGET)
	@echo "Done."

clean:
	rm -f $(TARGET) *.o
