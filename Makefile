# dmenu - dynamic menu
include src/config.mk

.PHONY: all prepare clean install uninstall dist

all: prepare
	$(MAKE) -C build all

prepare:
	bash kit/build.sh

clean:
	@if test -f build/.dmenu-inputs && ! test -L build; then rm -rf build; fi
	rm -f dmenu-$(VERSION).tar.gz

install:
	@test -x build/dmenu && test -x build/stest || { echo 'Run make first.' >&2; exit 1; }
	install -Dm755 -t "$(DESTDIR)$(PREFIX)/bin" build/dmenu build/dmenu_path build/dmenu_run build/stest
	install -Dm644 -t "$(DESTDIR)$(MANPREFIX)/man1" build/dmenu.1 build/stest.1
	sed -i 's/VERSION/$(VERSION)/g' "$(DESTDIR)$(MANPREFIX)/man1/dmenu.1" "$(DESTDIR)$(MANPREFIX)/man1/stest.1"

uninstall:
	rm -f "$(DESTDIR)$(PREFIX)/bin/dmenu" "$(DESTDIR)$(PREFIX)/bin/dmenu_path" \
		"$(DESTDIR)$(PREFIX)/bin/dmenu_run" "$(DESTDIR)$(PREFIX)/bin/stest" \
		"$(DESTDIR)$(MANPREFIX)/man1/dmenu.1" "$(DESTDIR)$(MANPREFIX)/man1/stest.1"

dist:
	tar --transform='s,^,dmenu-$(VERSION)/,' -czf dmenu-$(VERSION).tar.gz Makefile README.md src kit patch
