Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN5ge-0002a8-HE
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 09:26:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN5gc-0002Z6-6F
	for grub-devel@gnu.org; Tue, 22 Dec 2009 09:26:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN5gb-0002Ye-36
	for grub-devel@gnu.org; Tue, 22 Dec 2009 09:26:05 -0500
Received: from [199.232.76.173] (port=42333 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN5ga-0002YQ-UD
	for grub-devel@gnu.org; Tue, 22 Dec 2009 09:26:04 -0500
Received: from qw-out-1920.google.com ([74.125.92.147]:27134)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jan.cm0@gmail.com>) id 1NN5ga-0005v7-6G
	for grub-devel@gnu.org; Tue, 22 Dec 2009 09:26:04 -0500
Received: by qw-out-1920.google.com with SMTP id 5so1237729qwc.24
	for <grub-devel@gnu.org>; Tue, 22 Dec 2009 06:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=5gQUuUDKA+9P/pyIvcE6/P1BuETXiMN75v+tRuY3zDI=;
	b=FTc++KxMYDVwsxKIx0vU8vBGW/nCsQ4+nQUbO4NcjFNZVGgFtW80y1LPP6Bq5J/Z/Q
	/oxuDavTW6+n2XtfL/nw7Da0G2UClGztVOQReFJ6cP0ThgnMRbM5h6JoZRsVkFaU/79T
	mwcwZKll3jAJANs4bvkj4vecARyxGl1dx6uA0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=BjVXnuEZ9C5Aqfo6yClK+sv0DTpiSzYzTnMWg8NNinLE6TuFVKASiSNc1pb1/wPyJU
	7wiqMjw3SAhIXtwGtrhSZpw9ysfuJ/OEv5XIkum/VXBoUcp22Co7AFy5nI9gaGuNPdb2
	hGCvty8aCqyPIglE5BWpfO9vpWQq21xOM7Hkk=
MIME-Version: 1.0
Sender: jan.cm0@gmail.com
Received: by 10.224.50.11 with SMTP id x11mr4542433qaf.248.1261491962189; Tue, 
	22 Dec 2009 06:26:02 -0800 (PST)
In-Reply-To: <mailman.2252.1261462520.1955.grub-devel@gnu.org>
References: <mailman.2252.1261462520.1955.grub-devel@gnu.org>
From: Jan Muszynski <debianbugs@jancm.org>
Date: Tue, 22 Dec 2009 09:25:42 -0500
X-Google-Sender-Auth: d2e3db171b886987
Message-ID: <3823ffe00912220625o289dcb76x49c7b7f9b5486c39@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Fwd: Bug#562036: grub-pc: Add support for GFXPAYLOAD same as for 
	GFXMODE
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Dec 2009 14:26:06 -0000

---------- Forwarded message ----------
From:=A0Jan Muszynski <debianbugs@jancm.org>
To:=A0Debian Bug Tracking System <submit@bugs.debian.org>
Date:=A0Tue, 22 Dec 2009 01:12:54 -0500
Subject:=A0Bug#562036: grub-pc: Add support for GFXPAYLOAD same as for GFXM=
ODE
Package: grub-pc
Version: 1.98~20091210-1
Severity: normal
Tags: patch

Currently console resolution defaults to 640x480, even if GFXMODE is set.
Changing this requires modifying the scripts in /etc/grub.d, which is not
very user friendly and also makes it a pain when the scripts are changed du=
e
to updates.

Instead I would propose to add support for GFXPAYLOAD in /etc/default/grub.
Attached patch should do the job. You'll notice I switched the -e from the
shebang line to an explicit set -e For why see:
=A0http://blog.andrew.net.au/2009/11/20#dash_e_shebang_bad

Need anything further, just holler. I'll have a few more bug reports
(some with patches)
coming up in the near future. I'll wait for the version currently in
incoming first.
(For starters the custom menu entry listed below is ignored, but I
need to look at things closer first)

=A0-jcm

----- Start Patches -----
--- /etc/grub.d/00_header =A0 =A0 =A0 2009-12-14 09:05:26.000000000 -0500
+++ /etc/grub.d/00_header.new =A0 2009-12-21 23:27:41.743930730 -0500
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#! /bin/sh
+set -e

=A0# grub-mkconfig helper script.
=A0# Copyright (C) 2006,2007,2008,2009 =A0Free Software Foundation, Inc.
@@ -36,6 +37,7 @@
=A0if [ "x${GRUB_DEFAULT}" =3D "x" ] ; then GRUB_DEFAULT=3D0 ; fi
=A0if [ "x${GRUB_TIMEOUT}" =3D "x" ] ; then GRUB_TIMEOUT=3D5 ; fi
=A0if [ "x${GRUB_GFXMODE}" =3D "x" ] ; then GRUB_GFXMODE=3D640x480 ; fi
+if [ "x${GRUB_GFXPAYLOAD}" =3D "x" ] ; then GRUB_GFXPAYLOAD=3D${GRUB_GFXMO=
DE} ; fi

=A0cat << EOF
=A0set default=3D${GRUB_DEFAULT}
@@ -78,6 +80,7 @@
=A0 =A0 cat << EOF
=A0if loadfont `make_system_path_relative_to_its_root ${GRUB_FONT_PATH}` ; =
then
=A0 set gfxmode=3D${GRUB_GFXMODE}
+ =A0set gfxpayload=3D${GRUB_GFXPAYLOAD}
=A0 insmod gfxterm
=A0 insmod ${GRUB_VIDEO_BACKEND}
=A0 if terminal_output gfxterm ; then true ; else
--- /usr/sbin/grub-mkconfig =A0 =A0 2009-12-14 09:05:26.000000000 -0500
+++ /usr/sbin/grub-mkconfig.new 2009-12-21 23:28:06.119931605 -0500
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#! /bin/sh
+set -e

=A0# Generate grub.cfg by inspecting /boot contents.
=A0# Copyright (C) 2006,2007,2008,2009 Free Software Foundation, Inc.
@@ -224,6 +225,7 @@
=A0 GRUB_DISABLE_LINUX_UUID \
=A0 GRUB_DISABLE_LINUX_RECOVERY \
=A0 GRUB_GFXMODE \
+ =A0GRUB_GFXPAYLOAD \
=A0 GRUB_DISABLE_OS_PROBER

=A0if test "x${grub_cfg}" !=3D "x"; then
--- /usr/share/grub/default/grub =A0 =A0 =A0 =A02009-12-09 18:47:36.0000000=
00 -0500
+++ /usr/share/grub/default/grub.new =A0 =A02009-12-21 23:55:39.510931300 -=
0500
@@ -15,6 +15,10 @@
=A0# you can see them in real GRUB with the command `vbeinfo'
=A0#GRUB_GFXMODE=3D640x480

+# The resolution used on the console. The default will be the same as
GRUB_GFXMODE
+# The same modes as for GRUB_GFXMODE are valid here, with the
addition of the "keep" keyword.
+#GRUB_GFXPAYLOAD=3Dkeep
+
=A0# Uncomment if you don't want GRUB to pass "root=3DUUID=3Dxxx" parameter=
 to Linux
=A0#GRUB_DISABLE_LINUX_UUID=3Dtrue
----- End Patches -----




-- Package-specific info:

*********************** BEGIN /proc/mounts
/dev/mapper/serenityVG1-debian--root / ext4
rw,noatime,errors=3Dremount-ro,barrier=3D0,nodelalloc,stripe=3D48,data=3Djo=
urnal
0 0
/dev/sde1 /boot ext3 rw,noatime,errors=3Dcontinue,user_xattr,acl,data=3Djou=
rnal 0 0
/dev/mapper/serenityVG2-home /home ext4
rw,noatime,barrier=3D0,nodelalloc,stripe=3D32,data=3Djournal 0 0
/dev/mapper/serenityVG1-postgres.data /srv/postgresql ext4
rw,noatime,barrier=3D0,stripe=3D48,data=3Dwriteback 0 0
/dev/mapper/serenityVG1-postgres.xlog
/srv/postgresql/8.4/poker/pg_xlog ext4
rw,noatime,barrier=3D0,data=3Dwriteback 0 0
/dev/sda4 /var/lib/backuppc ext4
rw,nosuid,nodev,noatime,barrier=3D1,data=3Dordered 0 0
/dev/sdb5 /media/music ext4 rw,noatime,barrier=3D1,nodelalloc,data=3Djourna=
l 0 0
/dev/sde3 /media/music.work ext4
rw,noatime,barrier=3D1,nodelalloc,data=3Djournal 0 0
*********************** END /proc/mounts

*********************** BEGIN /boot/grub/device.map
(hd0) =A0 /dev/sde
(hd1) =A0 /dev/sda
(hd2) =A0 /dev/sdb
(hd3) =A0 /dev/sdc
(hd4) =A0 /dev/sdd
*********************** END /boot/grub/device.map

*********************** BEGIN /boot/grub/grub.cfg
#
# DO NOT EDIT THIS FILE
#
# It is automatically generated by /usr/sbin/grub-mkconfig using templates
# from /etc/grub.d and settings from /etc/default/grub
#

### BEGIN /etc/grub.d/00_header ###
set default=3D0
insmod ext2
set root=3D(hd0,1)
search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1847c411ad30
if loadfont /grub/unicode.pf2 ; then
=A0set gfxmode=3D640x480
=A0insmod gfxterm
=A0insmod vbe
=A0if terminal_output gfxterm ; then true ; else
=A0 =A0# For backward compatibility with versions of terminal.mod that don'=
t
=A0 =A0# understand terminal_output
=A0 =A0terminal gfxterm
=A0fi
fi
set locale_dir=3D/boot/grub/locale
set lang=3Den
insmod gettext
set timeout=3D5
### END /etc/grub.d/00_header ###

### BEGIN /etc/grub.d/00_header.new ###
set default=3D0
insmod ext2
set root=3D(hd0,1)
search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1847c411ad30
if loadfont /grub/unicode.pf2 ; then
=A0set gfxmode=3D640x480
=A0set gfxpayload=3D640x480
=A0insmod gfxterm
=A0insmod vbe
=A0if terminal_output gfxterm ; then true ; else
=A0 =A0# For backward compatibility with versions of terminal.mod that don'=
t
=A0 =A0# understand terminal_output
=A0 =A0terminal gfxterm
=A0fi
fi
set locale_dir=3D/boot/grub/locale
set lang=3Den
insmod gettext
set timeout=3D5
### END /etc/grub.d/00_header.new ###

### BEGIN /etc/grub.d/05_debian_theme ###
insmod ext2
set root=3D(hd0,1)
search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1847c411ad30
insmod png
if background_image /grub/moreblue-orbit-grub.png ; then
=A0set color_normal=3Dblack/black
=A0set color_highlight=3Dmagenta/black
else
=A0set menu_color_normal=3Dcyan/blue
=A0set menu_color_highlight=3Dwhite/blue
fi
### END /etc/grub.d/05_debian_theme ###

### BEGIN /etc/grub.d/05_debian_theme.new ###
insmod ext2
set root=3D(hd0,1)
search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1847c411ad30
insmod png
if background_image /grub2-background/MilkyWay.png ; then
=A0set color_normal=3Dyellow/black
=A0set color_highlight=3Dlight-red/black
else
=A0set menu_color_normal=3Dcyan/blue
=A0set menu_color_highlight=3Dwhite/blue
fi
### END /etc/grub.d/05_debian_theme.new ###

### BEGIN /etc/grub.d/10_linux ###
menuentry "GNU/Linux, with Linux 2.6.32.2+00.amd64.fbcondecor" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32.2+00.amd64.fbcondecor
root=3D/dev/mapper/serenityVG1-debian--root ro
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32.2+00.amd64.fbcondecor
}
menuentry "GNU/Linux, with Linux 2.6.32.2+00.amd64.fbcondecor (recovery mod=
e)" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32.2+00.amd64.fbcondecor
root=3D/dev/mapper/serenityVG1-debian--root ro single
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32.2+00.amd64.fbcondecor
}
menuentry "GNU/Linux, with Linux 2.6.32.1+00.amd64.fbcondecor" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32.1+00.amd64.fbcondecor
root=3D/dev/mapper/serenityVG1-debian--root ro
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32.1+00.amd64.fbcondecor
}
menuentry "GNU/Linux, with Linux 2.6.32.1+00.amd64.fbcondecor (recovery mod=
e)" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32.1+00.amd64.fbcondecor
root=3D/dev/mapper/serenityVG1-debian--root ro single
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32.1+00.amd64.fbcondecor
}
menuentry "GNU/Linux, with Linux 2.6.32-trunk-amd64" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32-trunk-amd64
root=3D/dev/mapper/serenityVG1-debian--root ro
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32-trunk-amd64
}
menuentry "GNU/Linux, with Linux 2.6.32-trunk-amd64 (recovery mode)" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32-trunk-amd64
root=3D/dev/mapper/serenityVG1-debian--root ro single
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32-trunk-amd64
}
menuentry "GNU/Linux, with Linux 2.6.32+01.amd64.fbcondecor" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32+01.amd64.fbcondecor
root=3D/dev/mapper/serenityVG1-debian--root ro
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32+01.amd64.fbcondecor
}
menuentry "GNU/Linux, with Linux 2.6.32+01.amd64.fbcondecor (recovery mode)=
" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux =A0 //vmlinuz-2.6.32+01.amd64.fbcondecor
root=3D/dev/mapper/serenityVG1-debian--root ro single
=A0 =A0 =A0 =A0initrd =A0//initrd.img-2.6.32+01.amd64.fbcondecor
}
### END /etc/grub.d/10_linux ###

### BEGIN /etc/grub.d/20_memtest86+ ###
menuentry "Memory test (memtest86+)" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux16 /memtest86+.bin
}
menuentry "Memory test (memtest86+, serial console 115200)" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0linux16 /memtest86+.bin console=3DttyS0,115200n8
}
### END /etc/grub.d/20_memtest86+ ###

### BEGIN /etc/grub.d/30_os-prober ###
menuentry "Fedora release 12 (Constantine) (on
/dev/mapper/serenityVG1-fedora.root)" {
=A0 =A0 =A0 =A0set root=3D(serenityVG1-fedora.root)
=A0 =A0 =A0 =A0linux /boot/vmlinuz-2.6.31.5-127.fc12.x86_64
root=3D/dev/mapper/serenityVG1-fedora.root
}
menuentry "Fedora release 12 (Constantine) (on
/dev/mapper/serenityVG1-fedora.root)" {
=A0 =A0 =A0 =A0set root=3D(serenityVG1-fedora.root)
=A0 =A0 =A0 =A0linux /boot/vmlinuz-2.6.31.6-145.fc12.x86_64
root=3D/dev/mapper/serenityVG1-fedora.root
}
### END /etc/grub.d/30_os-prober ###

### BEGIN /etc/grub.d/40_custom ###
# This file provides an easy way to add custom menu entries. =A0Simply type=
 the
# menu entries you want to add after this comment. =A0Be careful not to cha=
nge
# the 'exec tail' line above.
menuentry "Fedora (2.6.31.5-127.fc12.x86_64)" {
=A0 =A0 =A0 =A0insmod ext2
=A0 =A0 =A0 =A0set root=3D(hd0,1)
=A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set f08bb834-f81c-4eac-bdf5-1=
847c411ad30
=A0 =A0 =A0 =A0kernel /fedora/vmlinuz-2.6.31.5-127.fc12.x86_64 ro
root=3D/dev/mapper/serenityVG1-fedora.root hpet=3Dforce clocksource=3Dhpet
printk.time=3D1 noiswmd LANG=3Den_US.UTF-8 SYSFONT=3Dlatarcyrheb-sun16
KEYBOARDTYPE=3Dpc KEYTABLE=3Dus rhgb
=A0 =A0 =A0 =A0initrd /fedora/initramfs-2.6.31.5-127.fc12.x86_64.img
}
### END /etc/grub.d/40_custom ###
*********************** END /boot/grub/grub.cfg

-- System Information:
Debian Release: squeeze/sid
=A0APT prefers testing
=A0APT policy: (900, 'testing'), (100, 'unstable'), (1, 'experimental')
Architecture: amd64 (x86_64)

Kernel: Linux 2.6.32.2+00.amd64.fbcondecor (SMP w/2 CPU cores; PREEMPT)
Locale: LANG=3Den_US.UTF-8, LC_CTYPE=3Den_US.UTF-8 (charmap=3DUTF-8)
Shell: /bin/sh linked to /bin/dash

Versions of packages grub-pc depends on:
ii =A0debconf [debconf-2.0] =A0 =A01.5.28 =A0 =A0 =A0 =A0 =A0Debian configu=
ration management sy
ii =A0grub-common =A0 =A0 =A0 =A0 =A0 =A0 =A01.98~20091210-1 GRand Unified =
Bootloader, version
ii =A0libc6 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A02.10.2-2 =A0 =A0 =A0 =A0=
GNU C Library: Shared libraries
ii =A0ucf =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A03.0025 =A0 =A0 =A0 =A0=
 =A0Update Configuration File: preserv

grub-pc recommends no packages.

Versions of packages grub-pc suggests:
ii =A0desktop-base =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A05.0.5 =A0 =A0 =A0comm=
on files for the Debian Deskto

-- debconf information:
=A0grub2/kfreebsd_cmdline:
* grub2/linux_cmdline: hpet=3Dforce clocksource=3Dhpet printk.time=3D1
splash=3Dverbose,theme:earthrise
* grub-pc/chainload_from_menu.lst: true
=A0grub-pc/kopt_extracted: true
=A0grub-pc/postrm_purge_boot_grub: false
=A0grub2/kfreebsd_cmdline_default: quiet
* grub2/linux_cmdline_default:
* grub-pc/install_devices: /dev/sdd


