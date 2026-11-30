doom.zip: fbdoom/fbdoom/fbdoom startdoom.sh doom.wad
	rm -rf root
	mkdir -p root/.doom
	install fbdoom/fbdoom/fbdoom root/.doom/fbdoom
	install startdoom.sh root/.doom/doom
	cp doom.wad root/.doom/doom.wad
	cd root && zip -r ../doom.zip .
	rm -rf root

clean:
	rm -rf fbdoom nugget-y1 doom.wad root doom.zip freedoom-0.13.0

nugget-y1:
	rm -rf nugget-y1
	git clone https://github.com/norocoral/nugget-y1 fbdoom/nugget-y1
	cd fbdoom/nugget-y1 && git checkout 270317b97da1f715ed70e7e8bc34e9feb57e355c

fbdoom: fbdoom_y1.patch nugget-y1
	rm -rf fbdoom
	git clone https://github.com/maximevince/fbDOOM.git fbdoom
	cd fbdoom && git checkout e52885ff8a4cba99586c33b09339a9a56a69c041
	cd fbdoom && git apply ../fbdoom_y1.patch

fbdoom/fbdoom/fbdoom: fbdoom
	cd fbdoom/fbdoom && make CROSS_COMPILE=arm-linux-gnueabihf-

doom.wad:
	wget https://github.com/freedoom/freedoom/releases/download/v0.13.0/freedoom-0.13.0.zip
	unzip freedoom-0.13.0.zip
	mv freedoom-0.13.0/freedoom1.wad fbdoom/doom.wad
	rm -rf freedoom-0.13.0 freedoom-0.13.0.zip
