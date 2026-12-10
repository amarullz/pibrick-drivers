# SPDX-License-Identifier: GPL-3.0-or-later

TARGET := pibrick-kbd.sh
TARGET2 := pibrick-led.sh

PREFIX  ?= /usr
BINDIR  ?= $(PREFIX)/local/bin

.PHONY: all install uninstall clean

all: $(TARGET) $(TARGET2)

install: $(TARGET) $(TARGET2)
	install -D -m 0755 \
		$(TARGET) \
		$(DESTDIR)$(BINDIR)/pibrick-kbd
	install -D -m 0755 \
		$(TARGET2) \
		$(DESTDIR)$(BINDIR)/pibrick-led

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/pibrick-kbd
	rm -f $(DESTDIR)$(BINDIR)/pibrick-led

clean:
	@:
