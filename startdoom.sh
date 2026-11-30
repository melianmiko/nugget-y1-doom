#!/bin/sh
DIR=/sdcard/.doom
$DIR/fbdoom -iwad $DIR/doom.wad > $DIR/doom.log
exec /mnt/sdcard/.rockbox/rockbox
