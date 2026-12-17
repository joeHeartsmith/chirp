CC := cc

REMOTE := ssh chirp-
HOST_LINUX := linux
HOST_WIN11 := win11
HOST_OBSD := obsd
HOST_FBSD := fbsd
HOST_IOS := ios

start-linux:
	-@utmctl start "Debian 13" > /dev/null 2>&1 || true

start-windows:
	-@utmctl start "Windows 11" > /dev/null 2>&1 || true

start-obsd:
	-@utmctl start "OpenBSD 8.0" > /dev/null 2>&1 || true

start-fbsd:
	-@utmctl start "FreeBSD 15.1" > /dev/null 2>&1 || true

start-all: start-linux start-windows start-obsd start-fbsd

stop-linux:
	-@utmctl suspend "Debian 13" > /dev/null 2>&1 || true

stop-windows:
	-@utmctl suspend "Windows 11" > /dev/null 2>&1 || true

stop-obsd:
	-@utmctl suspend "OpenBSD 8.0" > /dev/null 2>&1 || true

stop-fbsd:
	-@utmctl suspend "FreeBSD 15.1" > /dev/null 2>&1 || true

stop-all: stop-linux stop-windows stop-obsd stop-fbsd

test-linux: start-linux
	@$(REMOTE)$(HOST_LINUX) "uname -a"

test-windows: start-windows
	@$(REMOTE)$(HOST_WIN11) "ver"

test-obsd: start-obsd
	@$(REMOTE)$(HOST_OBSD) "uname -a"

test-fbsd: start-fbsd
	@$(REMOTE)$(HOST_FBSD) "uname -a"

test-ios:
	@$(REMOTE)$(HOST_IOS) "guestshell run uname -a"

test-all: test-windows test-linux test-obsd test-fbsd test-ios
