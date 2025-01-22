#
# Regular cron jobs for the gnome-shell-extension-lockkeys package.
#
0 4	* * *	root	[ -x /usr/bin/gnome-shell-extension-lockkeys_maintenance ] && /usr/bin/gnome-shell-extension-lockkeys_maintenance
