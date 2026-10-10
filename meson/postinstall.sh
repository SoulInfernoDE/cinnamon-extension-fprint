#!/bin/sh
# The override only takes effect once the schema database is recompiled.
# Package managers set DESTDIR and do this themselves.
if [ -z "$DESTDIR" ]; then
  echo "Compiling GSettings schemas..."
  glib-compile-schemas "${MESON_INSTALL_PREFIX}/share/glib-2.0/schemas"
fi
