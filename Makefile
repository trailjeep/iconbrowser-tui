PREFIX?=/usr
BINDIR=${PREFIX}/bin

all:
	@echo Run \'make install\' to install iconbrowser-tui on your device

install:
	@mkdir -p $(DESTDIR)$(BINDIR)
	@cp iconbrowser-tui $(DESTDIR)$(BINDIR)/iconbrowser-tui
	@chmod 755 $(DESTDIR)$(BINDIR)/iconbrowser-tui
	@echo iconbrowser-tui has been installed on your device


uninstall:
	@rm -rf $(DESTDIR)$(BINDIR)/iconbrowser-tui
	@rmdir -p --ignore-fail-on-non-empty $(DESTDIR)$(BINDIR)
	@echo iconbrowser-tui has been removed from your device

local_install:
	@read -p "Local binaries path: " lbin_path && ln -sf $$(pwd)/iconbrowser-tui $$lbin_path
	@echo iconbrowser-tui has been locally installed on your device

local_uninstall:
	@read -p "Local binaries path: " lbin_path && rm -f $$lbin_path/iconbrowser-tui
	@echo iconbrowser-tui has been locally uninstalled from your device
