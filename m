Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eQtab-0001cu-Lx
	for mharc-grub-devel@gnu.org; Mon, 18 Dec 2017 06:28:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35004)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@verwaltung.uni-muenchen.de>)
	id 1eQtaS-0001cd-W6
	for grub-devel@gnu.org; Mon, 18 Dec 2017 06:28:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@verwaltung.uni-muenchen.de>)
	id 1eQtaQ-0007QL-9l
	for grub-devel@gnu.org; Mon, 18 Dec 2017 06:28:00 -0500
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:8423)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71)
	(envelope-from <Bernhard.Treutwein@verwaltung.uni-muenchen.de>)
	id 1eQtaP-0007Kl-RC
	for grub-devel@gnu.org; Mon, 18 Dec 2017 06:27:58 -0500
X-IronPort-AV: E=McAfee;i="5900,7806,8748"; a="9950833"
X-IronPort-AV: E=Sophos;i="5.45,421,1508796000"; 
   d="scan'208";a="9950833"
Received: from cashts1.zuv.uni-muenchen.de ([10.153.81.103])
	by smtpout2.verwaltung.uni-muenchen.de with
	ESMTP/TLS/DHE-RSA-AES256-SHA; 18 Dec 2017 12:27:54 +0100
Received: from MXS2.zuv.uni-muenchen.de ([fe80::e8db:cdb2:9a:a69f]) by
	CASHTS1.zuv.uni-muenchen.de ([::1]) with mapi id 14.03.0361.001;
	Mon, 18 Dec 2017 12:27:54 +0100
From: Treutwein Bernhard <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: "'grub-devel@gnu.org'" <grub-devel@gnu.org>
Subject: grub.pdf - overfull hboxes - attempt to correct grub.texi
Thread-Topic: grub.pdf - overfull hboxes - attempt to correct grub.texi
Thread-Index: AdN38qoGGn34GBrdQq6yp8t8cuJqqw==
Date: Mon, 18 Dec 2017 11:27:53 +0000
Message-ID: <78A8BD6765DCF048A628A51C3FBD1D765995494D@MXS2.zuv.uni-muenchen.de>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [172.23.100.208]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.7
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Dec 2017 11:28:08 -0000

Hi,

in the current grub.pdf are quite some overfull hboxes.=20
Here is my attempt to insert line-breaks (some of them
do not look very nice, but most of them are ok):

regards
--
  Bernhard=20
---------------------------------------------------------------------------=
-----------cut here ---
--- grub-org.texi	2017-04-25 16:23:16.000000000 +0200
+++ grub.texi	2017-12-18 10:21:15.444608965 +0100
@@ -1261,7 +1261,8 @@
 For example, if you have:
=20
 @verbatim
-menuentry 'Example GNU/Linux distribution' --class gnu-linux --id example-=
gnu-linux {
+menuentry 'Example GNU/Linux distribution' \
+	  --class gnu-linux --id example-gnu-linux {
 	...
 }
 @end verbatim
@@ -1357,7 +1358,8 @@
 @samp{util/spkmodem-recv.c} and run:
=20
 @example
-parecord --channels=3D1 --rate=3D48000 --format=3Ds16le | ./spkmodem-recv
+parecord --channels=3D1 --rate=3D48000 --format=3Ds16le |\
+                  ./spkmodem-recv
 @end example
=20
 The default is to use the platform's native terminal output.
@@ -1785,12 +1787,17 @@
=20
 menuentry "FreeBSD" @{
           insmod zfs
-          search --set=3Droot --label freepool --hint hd0,msdos7
+          search --set=3Droot --label freepool \
+	  		--hint hd0,msdos7
           kfreebsd /freebsd@@/boot/kernel/kernel
-          kfreebsd_module_elf /freebsd@@/boot/kernel/opensolaris.ko
-          kfreebsd_module_elf /freebsd@@/boot/kernel/zfs.ko
-          kfreebsd_module /freebsd@@/boot/zfs/zpool.cache type=3D/boot/zfs=
/zpool.cache
-          set kFreeBSD.vfs.root.mountfrom=3Dzfs:freepool/freebsd
+          kfreebsd_module_elf \
+	  	/freebsd@@/boot/kernel/opensolaris.ko
+          kfreebsd_module_elf \
+	  	/freebsd@@/boot/kernel/zfs.ko
+          kfreebsd_module /freebsd@@/boot/zfs/zpool.cache \
+	  	type=3D/boot/zfs/zpool.cache
+          set  kFreeBSD.vfs.root.mountfrom=3D\
+\	\	zfs:freepool/freebsd
           set kFreeBSD.hw.psm.synaptics_support=3D1
 @}
=20
@@ -1801,20 +1808,26 @@
=20
 menuentry "Fedora 16 installer" @{
           search --set=3Droot --label GRUB --hint hd0,msdos5
-          linux /fedora/vmlinuz lang=3Den_US keymap=3Dsg resolution=3D1280=
x800
+          linux /fedora/vmlinuz lang=3Den_US keymap=3Dsg \
+	  	resolution=3D1280x800
           initrd /fedora/initrd.img
 @}
=20
 menuentry "Fedora rawhide installer" @{
           search --set=3Droot --label GRUB --hint hd0,msdos5
-          linux /fedora/vmlinuz repo=3Dftp://mirror.switch.ch/mirror/fedor=
a/linux/development/rawhide/x86_64 lang=3Den_US keymap=3Dsg resolution=3D12=
80x800
+          linux /fedora/vmlinuz \
+	  	repo=3Dftp://mirror.switch.ch/mirror/fedora/\
+\	\	\	linux/development/rawhide/x86_64 \
+		lang=3Den_US keymap=3Dsg resolution=3D1280x800
           initrd /fedora/initrd.img
 @}
=20
 menuentry "Debian sid installer" @{
           search --set=3Droot --label GRUB --hint hd0,msdos5
-          linux /debian/dists/sid/main/installer-amd64/current/images/hd-m=
edia/vmlinuz
-          initrd /debian/dists/sid/main/installer-amd64/current/images/hd-=
media/initrd.gz
+          linux /debian/dists/sid/main/installer-amd64/\
+\	\	current/images/hd-media/vmlinuz
+          initrd /debian/dists/sid/main/installer-amd64/\
+\	\	current/images/hd-media/initrd.gz
 @}
=20
 @end example
@@ -1882,7 +1895,8 @@
         set prefix=3D($root)/boot/grub
         configfile /boot/grub/example/test2.cfg
     else
-        echo "Could not find an example configuration file!"
+        echo \
+	  "Could not find an example configuration file!"
     fi
 fi
 @end group
@@ -2392,7 +2406,8 @@
=20
 @example
 @group
-grub-mknetdir --net-directory=3D/srv/tftp --subdir=3D/boot/grub -d /usr/li=
b/grub/<platform>
+grub-mknetdir --net-directory=3D/srv/tftp \
+	      --subdir=3D/boot/grub -d /usr/lib/grub/<platform>
 @end group
 @end example
=20
@@ -2400,7 +2415,8 @@
=20
 @example
 @group
-grub-mknetdir --net-directory=3D/srv/tftp --subdir=3D/boot/grub -d /usr/li=
b/grub/i386-pc
+grub-mknetdir --net-directory=3D/srv/tftp \
+	      --subdir=3D/boot/grub -d /usr/lib/grub/i386-pc
 @end group
 @end example
=20
@@ -2554,13 +2570,13 @@
 To discover the address do the following:
 @itemize
 @item boot normally
-@item
+@item enter manually:
 @example
 sudo modprobe nvram
 sudo cat /dev/nvram | xxd > normal_button.txt
 @end example
 @item boot using vendor button
-@item
+@item enter manually:
 @example
 sudo modprobe nvram
 sudo cat /dev/nvram | xxd > normal_vendor.txt
@@ -2764,7 +2780,8 @@
 The device syntax is like this:
=20
 @example
-@code{(@var{device}[,@var{partmap-name1}@var{part-num1}[,@var{partmap-name=
2}@var{part-num2}[,...]]])}
+@code{(@var{device}[,@var{partmap-name1}@var{part-num1}\
+	[,@var{partmap-name2}@var{part-num2}[,...]]])}
 @end example
=20
 @samp{[]} means the parameter is optional. @var{device} depends on the dis=
k
@@ -2796,7 +2813,8 @@
 (cryptouuid/123456789abcdef0123456789abcdef0)
 (mduuid/123456789abcdef0123456789abcdef0)
 (lvm/system-root)
-(lvmid/F1ikgD-2RES-306G-il9M-7iwa-4NKW-EbV1NV/eLGuCQ-L4Ka-XUgR-sjtJ-ffch-b=
ajr-fCNfz5)
+(lvmid/F1ikgD-2RES-306G-il9M-7iwa-4NKW-EbV1NV\
+/eLGuCQ-L4Ka-XUgR-sjtJ-ffch-bajr-fCNfz5)
 (md/myraid)
 (md/0)
 (ieee1275/disk2)
@@ -3226,7 +3244,9 @@
 For example, if you have:
=20
 @verbatim
-menuentry 'Example GNU/Linux distribution' --class gnu-linux --id example-=
gnu-linux {
+menuentry 'Example GNU/Linux distribution' \
+		--class gnu-linux \
+		--id example-gnu-linux {
 	...
 }
 @end verbatim
@@ -5523,7 +5543,8 @@
 @example
 @group
 set superusers=3D"root"
-password_pbkdf2 root grub.pbkdf2.sha512.10000.biglongstring
+password_pbkdf2 root \
+	grub.pbkdf2.sha512.10000.biglongstring
 password user1 insecure
=20
 menuentry "May be run by any user" --unrestricted @{
@@ -5536,7 +5557,8 @@
 	linux /vmlinuz single
 @}
=20
-menuentry "May be run by user1 or a superuser" --users user1 @{
+menuentry "May be run by user1 or a superuser" \
+	--users user1 @{
 	set root=3D(hd0,2)
 	chainloader +1
 @}
@@ -5601,10 +5623,13 @@
=20
 @example
 @group
-# Edit /dev/shm/passphrase.txt to contain your signing key's passphrase
-for i in `find /boot -name "*.cfg" -or -name "*.lst" -or \
-  -name "*.mod" -or -name "vmlinuz*" -or -name "initrd*" -or \
-  -name "grubenv"`;
+# Edit /dev/shm/passphrase.txt to contain your signing=20
+# key's passphrase
+for i in `find /boot -name "*.cfg" \
+	-or -name "*.lst" \
+	-or -name "*.mod" -or -name "vmlinuz*" \
+	-or -name "initrd*" \
+	-or -name "grubenv"`;
 do
   gpg --batch --detach-sign --passphrase-fd 0 $i < \
     /dev/shm/passphrase.txt
@@ -5941,7 +5966,7 @@
=20
 Following variables must be defined:
=20
-@multitable  @columnfractions .30 .65
+@multitable  @columnfractions .38 .60
 @item GRUB_PAYLOADS_DIR @tab directory containing the required kernels
 @item GRUB_CBFSTOOL @tab cbfstool from Coreboot package (for coreboot plat=
form only)
 @item GRUB_COREBOOT_ROM @tab empty Coreboot ROM--- grub-org.texi	2017-04-2=
5 16:23:16.000000000 +0200
+++ grub.texi	2017-12-18 10:21:15.444608965 +0100
@@ -1261,7 +1261,8 @@
 For example, if you have:
=20
 @verbatim
-menuentry 'Example GNU/Linux distribution' --class gnu-linux --id example-=
gnu-linux {
+menuentry 'Example GNU/Linux distribution' \
+	  --class gnu-linux --id example-gnu-linux {
 	...
 }
 @end verbatim
@@ -1357,7 +1358,8 @@
 @samp{util/spkmodem-recv.c} and run:
=20
 @example
-parecord --channels=3D1 --rate=3D48000 --format=3Ds16le | ./spkmodem-recv
+parecord --channels=3D1 --rate=3D48000 --format=3Ds16le |\
+                  ./spkmodem-recv
 @end example
=20
 The default is to use the platform's native terminal output.
@@ -1785,12 +1787,17 @@
=20
 menuentry "FreeBSD" @{
           insmod zfs
-          search --set=3Droot --label freepool --hint hd0,msdos7
+          search --set=3Droot --label freepool \
+	  		--hint hd0,msdos7
           kfreebsd /freebsd@@/boot/kernel/kernel
-          kfreebsd_module_elf /freebsd@@/boot/kernel/opensolaris.ko
-          kfreebsd_module_elf /freebsd@@/boot/kernel/zfs.ko
-          kfreebsd_module /freebsd@@/boot/zfs/zpool.cache type=3D/boot/zfs=
/zpool.cache
-          set kFreeBSD.vfs.root.mountfrom=3Dzfs:freepool/freebsd
+          kfreebsd_module_elf \
+	  	/freebsd@@/boot/kernel/opensolaris.ko
+          kfreebsd_module_elf \
+	  	/freebsd@@/boot/kernel/zfs.ko
+          kfreebsd_module /freebsd@@/boot/zfs/zpool.cache \
+	  	type=3D/boot/zfs/zpool.cache
+          set  kFreeBSD.vfs.root.mountfrom=3D\
+\	\	zfs:freepool/freebsd
           set kFreeBSD.hw.psm.synaptics_support=3D1
 @}
=20
@@ -1801,20 +1808,26 @@
=20
 menuentry "Fedora 16 installer" @{
           search --set=3Droot --label GRUB --hint hd0,msdos5
-          linux /fedora/vmlinuz lang=3Den_US keymap=3Dsg resolution=3D1280=
x800
+          linux /fedora/vmlinuz lang=3Den_US keymap=3Dsg \
+	  	resolution=3D1280x800
           initrd /fedora/initrd.img
 @}
=20
 menuentry "Fedora rawhide installer" @{
           search --set=3Droot --label GRUB --hint hd0,msdos5
-          linux /fedora/vmlinuz repo=3Dftp://mirror.switch.ch/mirror/fedor=
a/linux/development/rawhide/x86_64 lang=3Den_US keymap=3Dsg resolution=3D12=
80x800
+          linux /fedora/vmlinuz \
+	  	repo=3Dftp://mirror.switch.ch/mirror/fedora/\
+\	\	\	linux/development/rawhide/x86_64 \
+		lang=3Den_US keymap=3Dsg resolution=3D1280x800
           initrd /fedora/initrd.img
 @}
=20
 menuentry "Debian sid installer" @{
           search --set=3Droot --label GRUB --hint hd0,msdos5
-          linux /debian/dists/sid/main/installer-amd64/current/images/hd-m=
edia/vmlinuz
-          initrd /debian/dists/sid/main/installer-amd64/current/images/hd-=
media/initrd.gz
+          linux /debian/dists/sid/main/installer-amd64/\
+\	\	current/images/hd-media/vmlinuz
+          initrd /debian/dists/sid/main/installer-amd64/\
+\	\	current/images/hd-media/initrd.gz
 @}
=20
 @end example
@@ -1882,7 +1895,8 @@
         set prefix=3D($root)/boot/grub
         configfile /boot/grub/example/test2.cfg
     else
-        echo "Could not find an example configuration file!"
+        echo \
+	  "Could not find an example configuration file!"
     fi
 fi
 @end group
@@ -2392,7 +2406,8 @@
=20
 @example
 @group
-grub-mknetdir --net-directory=3D/srv/tftp --subdir=3D/boot/grub -d /usr/li=
b/grub/<platform>
+grub-mknetdir --net-directory=3D/srv/tftp \
+	      --subdir=3D/boot/grub -d /usr/lib/grub/<platform>
 @end group
 @end example
=20
@@ -2400,7 +2415,8 @@
=20
 @example
 @group
-grub-mknetdir --net-directory=3D/srv/tftp --subdir=3D/boot/grub -d /usr/li=
b/grub/i386-pc
+grub-mknetdir --net-directory=3D/srv/tftp \
+	      --subdir=3D/boot/grub -d /usr/lib/grub/i386-pc
 @end group
 @end example
=20
@@ -2554,13 +2570,13 @@
 To discover the address do the following:
 @itemize
 @item boot normally
-@item
+@item enter manually:
 @example
 sudo modprobe nvram
 sudo cat /dev/nvram | xxd > normal_button.txt
 @end example
 @item boot using vendor button
-@item
+@item enter manually:
 @example
 sudo modprobe nvram
 sudo cat /dev/nvram | xxd > normal_vendor.txt
@@ -2764,7 +2780,8 @@
 The device syntax is like this:
=20
 @example
-@code{(@var{device}[,@var{partmap-name1}@var{part-num1}[,@var{partmap-name=
2}@var{part-num2}[,...]]])}
+@code{(@var{device}[,@var{partmap-name1}@var{part-num1}\
+	[,@var{partmap-name2}@var{part-num2}[,...]]])}
 @end example
=20
 @samp{[]} means the parameter is optional. @var{device} depends on the dis=
k
@@ -2796,7 +2813,8 @@
 (cryptouuid/123456789abcdef0123456789abcdef0)
 (mduuid/123456789abcdef0123456789abcdef0)
 (lvm/system-root)
-(lvmid/F1ikgD-2RES-306G-il9M-7iwa-4NKW-EbV1NV/eLGuCQ-L4Ka-XUgR-sjtJ-ffch-b=
ajr-fCNfz5)
+(lvmid/F1ikgD-2RES-306G-il9M-7iwa-4NKW-EbV1NV\
+/eLGuCQ-L4Ka-XUgR-sjtJ-ffch-bajr-fCNfz5)
 (md/myraid)
 (md/0)
 (ieee1275/disk2)
@@ -3226,7 +3244,9 @@
 For example, if you have:
=20
 @verbatim
-menuentry 'Example GNU/Linux distribution' --class gnu-linux --id example-=
gnu-linux {
+menuentry 'Example GNU/Linux distribution' \
+		--class gnu-linux \
+		--id example-gnu-linux {
 	...
 }
 @end verbatim
@@ -5523,7 +5543,8 @@
 @example
 @group
 set superusers=3D"root"
-password_pbkdf2 root grub.pbkdf2.sha512.10000.biglongstring
+password_pbkdf2 root \
+	grub.pbkdf2.sha512.10000.biglongstring
 password user1 insecure
=20
 menuentry "May be run by any user" --unrestricted @{
@@ -5536,7 +5557,8 @@
 	linux /vmlinuz single
 @}
=20
-menuentry "May be run by user1 or a superuser" --users user1 @{
+menuentry "May be run by user1 or a superuser" \
+	--users user1 @{
 	set root=3D(hd0,2)
 	chainloader +1
 @}
@@ -5601,10 +5623,13 @@
=20
 @example
 @group
-# Edit /dev/shm/passphrase.txt to contain your signing key's passphrase
-for i in `find /boot -name "*.cfg" -or -name "*.lst" -or \
-  -name "*.mod" -or -name "vmlinuz*" -or -name "initrd*" -or \
-  -name "grubenv"`;
+# Edit /dev/shm/passphrase.txt to contain your signing=20
+# key's passphrase
+for i in `find /boot -name "*.cfg" \
+	-or -name "*.lst" \
+	-or -name "*.mod" -or -name "vmlinuz*" \
+	-or -name "initrd*" \
+	-or -name "grubenv"`;
 do
   gpg --batch --detach-sign --passphrase-fd 0 $i < \
     /dev/shm/passphrase.txt
@@ -5941,7 +5966,7 @@
=20
 Following variables must be defined:
=20
-@multitable  @columnfractions .30 .65
+@multitable  @columnfractions .38 .60
 @item GRUB_PAYLOADS_DIR @tab directory containing the required kernels
 @item GRUB_CBFSTOOL @tab cbfstool from Coreboot package (for coreboot plat=
form only)
 @item GRUB_COREBOOT_ROM @tab empty Coreboot ROM

