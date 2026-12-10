# ----------------------------
# Makefile Options
# ----------------------------

NAME = MP84
# ICON = icon.png
DESCRIPTION = "Turn a TI-84 Plus CE into a MP3 player"
COMPRESSED = NO

CFLAGS = -Wall -Wextra -Oz
CXXFLAGS = -Wall -Wextra -Oz

# ----------------------------

include $(shell cedev-config --makefile)
