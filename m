Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KhGbp-00018R-Gm
	for mharc-grub-devel@gnu.org; Sun, 21 Sep 2008 00:31:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KhGbn-00017x-9K
	for grub-devel@gnu.org; Sun, 21 Sep 2008 00:31:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KhGbm-00017j-CA
	for grub-devel@gnu.org; Sun, 21 Sep 2008 00:31:42 -0400
Received: from [199.232.76.173] (port=58831 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KhGbm-00017c-6G
	for grub-devel@gnu.org; Sun, 21 Sep 2008 00:31:42 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:33318)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1KhGbl-0006qA-ON
	for grub-devel@gnu.org; Sun, 21 Sep 2008 00:31:42 -0400
Received: by fg-out-1718.google.com with SMTP id l26so1079729fgb.30
	for <grub-devel@gnu.org>; Sat, 20 Sep 2008 21:31:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=WENODTaFjND5Mce6GhCi6mLjyybLPaFdtmWqikt1IsM=;
	b=pdVIyitZb0w8y763eMT9C7+X4Vw+StM6dXEJ2YDwKk7wrm8phu031rdgFV/BMA7htE
	ac+2+Gmlm6JT16+SbfY+D6GkVEMuSPkYQYaADxE/7yXyUhmEO2+LdSE7ixGgwmmdpKfo
	0fs1ont4tvJsHYyohvSZU80BmFQ0qbG37G14Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=mP3woD1UpVnaQERLfQpgqdbldIx7BquvvYOKo0VydVdwduNzLMqe+MiHbYrsWX/bZK
	jkfd4Nh0jbYDRT2RTRK0WdkElkd2VWFKIzg0Nklo9/q3zI7C3t9wMcFEHqrWnfn5zhSe
	WpeZvH12K8fp9eiUUdcDwpL+vd4E0blHBwyCQ=
Received: by 10.86.66.11 with SMTP id o11mr3584606fga.25.1221971499802;
	Sat, 20 Sep 2008 21:31:39 -0700 (PDT)
Received: by 10.86.79.20 with HTTP; Sat, 20 Sep 2008 21:31:39 -0700 (PDT)
Message-ID: <511f47f50809202131x186ea9c6j4a06c839ed7e928a@mail.gmail.com>
Date: Sun, 21 Sep 2008 10:01:39 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_8502_11408100.1221971499792"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB 1.96 showing wrong hdd
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Sep 2008 04:31:43 -0000

------=_Part_8502_11408100.1221971499792
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi all,
     I am using grub 1.96+20080512-1ubuntu2

 Grub2 is filling in wrong information.

Grub2 menu uses (hd1,1) in grub.cfg (this is done by grub automatically)
while when I use menu.lst which I build by hand things happen rightly.

Due to using (hd1,1) if I go to grub2 menu and click on any of the kernels I
get grub error 15.

This is the content of device map

shirish@Mugglewille:~$ cat /boot/grub/device.map
(fd0) /dev/fd0
(hd1) /dev/sda
(hd0) /dev/sdb

Adding both /boot/grub/grub.cfg as well as /boot/grub/menu.lst so one knows
the difference and can fix the stuff.

Contents of menu.lst

shirish@Mugglewille:~$ cat /boot/grub/menu.lst
# menu.lst - See: grub(8), info grub, update-grub(8)
#            grub-install(8), grub-floppy(8),
#            grub-md5-crypt, /usr/share/doc/grub
#            and /usr/share/doc/grub-doc/.

## default num
# Set the default entry to the entry number NUM. Numbering starts from 0,
and
# the entry number 0 is the default if the command is not used.
#
# You can specify 'saved' instead of a number. In this case, the default
entry
# is the entry saved with the command 'savedefault'.
# WARNING: If you are using dmraid do not change this entry to 'saved' or
your
# array will desync and will not let you boot your system.
default        0

## timeout sec
# Set a timeout, in SEC seconds, before automatically booting the default
entry
# (normally the first entry defined).
timeout        1000

## hiddenmenu
# Hides the menu by default (press ESC to see the menu)
#hiddenmenu

# Pretty colours
color cyan/blue white/blue

## password ['--md5'] passwd
# If used in the first section of a menu file, disable all interactive
editing
# control (menu entry editor and command-line)  and entries protected by the
# command 'lock'
# e.g. password topsecret
#      password --md5 $1$gLhU0/$aW78kHK1QfV3P2b2znUoe/
# password topsecret

#
# examples
#
# title        Windows 95/98/NT/2000
# root        (hd0,0)
# makeactive
# chainloader    +1
#
# title        Linux
# root        (hd0,1)
# kernel    /vmlinuz root=/dev/hda2 ro
#

#
# Put static boot stanzas before and/or after AUTOMAGIC KERNEL LIST

### BEGIN AUTOMAGIC KERNELS LIST
## lines between the AUTOMAGIC KERNELS LIST markers will be modified
## by the debian update-grub script except for the default options below

## DO NOT UNCOMMENT THEM, Just edit them to your needs

## ## Start Default Options ##
## default kernel options
## default kernel options for automagic boot options
## If you want special options for specific kernels use kopt_x_y_z
## where x.y.z is kernel version. Minor versions can be omitted.
## e.g. kopt=root=/dev/hda1 ro
##      kopt_2_6_8=root=/dev/hdc1 ro
##      kopt_2_6_8_2_686=root=/dev/hdc2 ro
# kopt=root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro

## default grub root device
## e.g. groot=(hd0,0)
# groot=(hd0,0)

## should update-grub create alternative automagic boot options
## e.g. alternative=true
##      alternative=false
# alternative=true

## should update-grub lock alternative automagic boot options
## e.g. lockalternative=true
##      lockalternative=false
# lockalternative=false

## additional options to use with the default boot option, but not with the
## alternatives
## e.g. defoptions=vga=791 resume=/dev/hda5
# defoptions=quiet splash

## should update-grub lock old automagic boot options
## e.g. lockold=false
##      lockold=true
# lockold=false

## Xen hypervisor options to use with the default Xen boot option
# xenhopt=

## Xen Linux kernel options to use with the default Xen boot option
# xenkopt=console=tty0

## altoption boot targets option
## multiple altoptions lines are allowed
## e.g. altoptions=(extra menu suffix) extra boot options
##      altoptions=(single-user) single
# altoptions=(recovery mode) single

## controls how many kernels should be put into the menu.lst
## only counts the first occurence of a kernel, not the
## alternative kernel options
## e.g. howmany=all
##      howmany=7
# howmany=all

## should update-grub create memtest86 boot option
## e.g. memtest86=true
##      memtest86=false
# memtest86=true

## should update-grub adjust the value of the default booted system
## can be true or false
# updatedefaultentry=false

## ## End Default Options ##

title        Chainload into GRUB 2
root        (hd0,0)
kernel        /boot/grub/core.img
savedefault

title        Debian GNU/Linux, kernel 2.6.27-3-generic
root        (hd0,0)
kernel        /boot/vmlinuz-2.6.27-3-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro
initrd        /boot/initrd.img-2.6.27-3-generic
savedefault

title        Debian GNU/Linux, kernel 2.6.27-3-generic (recovery mode)
root        (hd0,0)
kernel        /boot/vmlinuz-2.6.27-3-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single
initrd        /boot/initrd.img-2.6.27-3-generic
savedefault

title        Debian GNU/Linux, kernel 2.6.27-2-generic
root        (hd0,0)
kernel        /boot/vmlinuz-2.6.27-2-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro
initrd        /boot/initrd.img-2.6.27-2-generic
savedefault

title        Debian GNU/Linux, kernel 2.6.27-2-generic (recovery mode)
root        (hd0,0)
kernel        /boot/vmlinuz-2.6.27-2-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single
initrd        /boot/initrd.img-2.6.27-2-generic
savedefault

title        Debian GNU/Linux, kernel 2.6.26-5-generic
root        (hd0,0)
kernel        /boot/vmlinuz-2.6.26-5-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro
initrd        /boot/initrd.img-2.6.26-5-generic
savedefault

title        Debian GNU/Linux, kernel 2.6.26-5-generic (recovery mode)
root        (hd0,0)
kernel        /boot/vmlinuz-2.6.26-5-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single
initrd        /boot/initrd.img-2.6.26-5-generic
savedefault

title        Debian GNU/Linux, kernel 2.6.26-5-generic
root        (hd0,0)
kernel        /boot/vmlinuz-2.6.26-5-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro initrd
/boot/initrd.img-2.6.26-5-generic
savedefault

title        Debian GNU/Linux, kernel memtest86+
root        (hd0,0)
kernel        /boot/memtest86+.bin

Note :- The timeout of 1000 has been set by me specifically.

Contents of grub.cfg

shirish@Mugglewille:/boot/grub$ cat grub.cfg
#
# DO NOT EDIT THIS FILE
#
# It is automatically generated by /usr/sbin/update-grub using templates
# from /etc/grub.d and settings from /etc/default/grub
#

### BEGIN /etc/grub.d/00_header ###
set default=0
set timeout=100
set root=(hd1,1)
if font (hd1,1)/usr/share/grub/unicode.pff ; then
  set gfxmode=640x480
  insmod gfxterm
  insmod vbe
  terminal gfxterm
fi
### END /etc/grub.d/00_header ###

### BEGIN /etc/grub.d/05_debian_theme ###
insmod png
if background_image
(hd1,1)/usr/share/images/desktop-base/debian-blueish-wallpaper-640x480.png ;
then
  set color_normal=black/black
  set color_highlight=magenta/black
else
  set menu_color_normal=cyan/blue
  set menu_color_highlight=white/blue
fi
### END /etc/grub.d/05_debian_theme ###

### BEGIN /etc/grub.d/10_hurd ###
### END /etc/grub.d/10_hurd ###

### BEGIN /etc/grub.d/10_linux ###
menuentry "Debian, linux 2.6.27-3-generic" {
    linux    (hd1,1)/boot/vmlinuz-2.6.27-3-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro
    initrd    (hd1,1)/boot/initrd.img-2.6.27-3-generic
}
menuentry "Debian, linux 2.6.27-3-generic (single-user mode)" {
    linux    (hd1,1)/boot/vmlinuz-2.6.27-3-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single
    initrd    (hd1,1)/boot/initrd.img-2.6.27-3-generic
}
menuentry "Debian, linux 2.6.27-2-generic" {
    linux    (hd1,1)/boot/vmlinuz-2.6.27-2-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro
    initrd    (hd1,1)/boot/initrd.img-2.6.27-2-generic
}
menuentry "Debian, linux 2.6.27-2-generic (single-user mode)" {
    linux    (hd1,1)/boot/vmlinuz-2.6.27-2-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single
    initrd    (hd1,1)/boot/initrd.img-2.6.27-2-generic
}
menuentry "Debian, linux 2.6.26-5-generic" {
    linux    (hd1,1)/boot/vmlinuz-2.6.26-5-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro
    initrd    (hd1,1)/boot/initrd.img-2.6.26-5-generic
}
menuentry "Debian, linux 2.6.26-5-generic (single-user mode)" {
    linux    (hd1,1)/boot/vmlinuz-2.6.26-5-generic
root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single
    initrd    (hd1,1)/boot/initrd.img-2.6.26-5-generic
}
### END /etc/grub.d/10_linux ###

### BEGIN /etc/grub.d/20_memtest86+ ###
menuentry "Memory test (memtest86+)" {
    linux    (hd1,1)/boot/memtest86+.bin
}
### END /etc/grub.d/20_memtest86+ ###

### BEGIN /etc/grub.d/30_os-prober ###
menuentry "Microsoft Windows XP Professional (on /dev/sdb1)" {
    set root=(hd0,1)
    chainloader +1
}
### END /etc/grub.d/30_os-prober ###

One of the things I understand its an old snapshot of a developing tool so
the issue I have mentioned may have been resolved as well.

Please lemme know if you need any other information as well.

I have put up the bug at launchpad as well

https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/267996

but haven't heard anything from them as yet.

Looking forward to hearing from you. Sorry for the e-mail becoming so long.
-- 
         Regards,
         Shirish Agarwal
 This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17

------=_Part_8502_11408100.1221971499792
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">Hi all, <br>&nbsp;&nbsp;&nbsp;&nbsp; I am using grub 1.96+20080512-1ubuntu2<br><p></p>&nbsp;Grub2 is filling in wrong information.
<p>Grub2 menu uses (hd1,1) in grub.cfg (this is done by grub
automatically) while when I use menu.lst which I build by hand things
happen rightly.</p>
<p>Due to using (hd1,1) if I go to grub2 menu and click on any of the kernels I get grub error 15.</p>
<p>This is the content of device map</p>
<p>shirish@Mugglewille:~$ cat /boot/grub/device.map<br>
(fd0)	/dev/fd0<br>
(hd1)   /dev/sda<br>
(hd0)   /dev/sdb</p>
<p>Adding both /boot/grub/grub.cfg as well as /boot/grub/menu.lst so one knows the difference and can fix the stuff.</p>
<p>Contents of menu.lst</p><p>shirish@Mugglewille:~$ cat /boot/grub/menu.lst<br># menu.lst - See: grub(8), info grub, update-grub(8)<br>#&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub-install(8), grub-floppy(8),<br>#&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub-md5-crypt, /usr/share/doc/grub<br>
#&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; and /usr/share/doc/grub-doc/.<br><br>## default num<br># Set the default entry to the entry number NUM. Numbering starts from 0, and<br># the entry number 0 is the default if the command is not used.<br>#<br>
# You can specify &#39;saved&#39; instead of a number. In this case, the default entry<br># is the entry saved with the command &#39;savedefault&#39;.<br># WARNING: If you are using dmraid do not change this entry to &#39;saved&#39; or your<br>
# array will desync and will not let you boot your system.<br>default&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0<br><br>## timeout sec<br># Set a timeout, in SEC seconds, before automatically booting the default entry<br># (normally the first entry defined).<br>
timeout&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 1000<br><br>## hiddenmenu<br># Hides the menu by default (press ESC to see the menu)<br>#hiddenmenu<br><br># Pretty colours<br>color cyan/blue white/blue<br><br>## password [&#39;--md5&#39;] passwd<br># If used in the first section of a menu file, disable all interactive editing<br>
# control (menu entry editor and command-line)&nbsp; and entries protected by the<br># command &#39;lock&#39;<br># e.g. password topsecret<br>#&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; password --md5 $1$gLhU0/$aW78kHK1QfV3P2b2znUoe/<br># password topsecret<br><br>
#<br># examples<br>#<br># title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Windows 95/98/NT/2000<br># root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br># makeactive<br># chainloader&nbsp;&nbsp;&nbsp; +1<br>#<br># title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Linux<br># root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,1)<br># kernel&nbsp;&nbsp;&nbsp; /vmlinuz root=/dev/hda2 ro<br>
#<br><br>#<br># Put static boot stanzas before and/or after AUTOMAGIC KERNEL LIST<br><br>### BEGIN AUTOMAGIC KERNELS LIST<br>## lines between the AUTOMAGIC KERNELS LIST markers will be modified<br>## by the debian update-grub script except for the default options below<br>
<br>## DO NOT UNCOMMENT THEM, Just edit them to your needs<br><br>## ## Start Default Options ##<br>## default kernel options<br>## default kernel options for automagic boot options<br>## If you want special options for specific kernels use kopt_x_y_z<br>
## where x.y.z is kernel version. Minor versions can be omitted.<br>## e.g. kopt=root=/dev/hda1 ro<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kopt_2_6_8=root=/dev/hdc1 ro<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kopt_2_6_8_2_686=root=/dev/hdc2 ro<br># kopt=root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro<br>
<br>## default grub root device<br>## e.g. groot=(hd0,0)<br># groot=(hd0,0)<br><br>## should update-grub create alternative automagic boot options<br>## e.g. alternative=true<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; alternative=false<br># alternative=true<br>
<br>## should update-grub lock alternative automagic boot options<br>## e.g. lockalternative=true<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lockalternative=false<br># lockalternative=false<br><br>## additional options to use with the default boot option, but not with the<br>
## alternatives<br>## e.g. defoptions=vga=791 resume=/dev/hda5<br># defoptions=quiet splash<br><br>## should update-grub lock old automagic boot options<br>## e.g. lockold=false<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lockold=true<br># lockold=false<br>
<br>## Xen hypervisor options to use with the default Xen boot option<br># xenhopt=<br><br>## Xen Linux kernel options to use with the default Xen boot option<br># xenkopt=console=tty0<br><br>## altoption boot targets option<br>
## multiple altoptions lines are allowed<br>## e.g. altoptions=(extra menu suffix) extra boot options<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; altoptions=(single-user) single<br># altoptions=(recovery mode) single<br><br>## controls how many kernels should be put into the menu.lst<br>
## only counts the first occurence of a kernel, not the<br>## alternative kernel options<br>## e.g. howmany=all<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; howmany=7<br># howmany=all<br><br>## should update-grub create memtest86 boot option<br>## e.g. memtest86=true<br>
##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; memtest86=false<br># memtest86=true<br><br>## should update-grub adjust the value of the default booted system<br>## can be true or false<br># updatedefaultentry=false<br><br>## ## End Default Options ##<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Chainload into GRUB 2<br>
root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/grub/core.img<br>savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel 2.6.27-3-generic<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.27-3-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro <br>
initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.27-3-generic<br>savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel 2.6.27-3-generic (recovery mode)<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.27-3-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single<br>
initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.27-3-generic<br>savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel 2.6.27-2-generic<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.27-2-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro <br>
initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.27-2-generic<br>savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel 2.6.27-2-generic (recovery mode)<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.27-2-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single<br>
initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.27-2-generic<br>savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel 2.6.26-5-generic<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.26-5-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro <br>
initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.26-5-generic<br>savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel 2.6.26-5-generic (recovery mode)<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.26-5-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single<br>
initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.26-5-generic<br>savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel 2.6.26-5-generic<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.26-5-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.26-5-generic<br>
savedefault<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Debian GNU/Linux, kernel memtest86+<br>root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,0)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/memtest86+.bin<br><br></p><p>Note :- The timeout of 1000 has been set by me specifically.&nbsp;</p><p>Contents of grub.cfg</p>
<p>shirish@Mugglewille:/boot/grub$ cat grub.cfg<br>#<br># DO NOT EDIT THIS FILE<br>#<br># It is automatically generated by /usr/sbin/update-grub using templates<br># from /etc/grub.d and settings from /etc/default/grub<br>
#<br><br>### BEGIN /etc/grub.d/00_header ###<br>set default=0<br>set timeout=100<br>set root=(hd1,1)<br>if font (hd1,1)/usr/share/grub/unicode.pff ; then<br>&nbsp; set gfxmode=640x480<br>&nbsp; insmod gfxterm<br>&nbsp; insmod vbe<br>&nbsp; terminal gfxterm<br>
fi<br>### END /etc/grub.d/00_header ###<br><br>### BEGIN /etc/grub.d/05_debian_theme ###<br>insmod png<br>if background_image (hd1,1)/usr/share/images/desktop-base/debian-blueish-wallpaper-640x480.png ; then<br>&nbsp; set color_normal=black/black<br>
&nbsp; set color_highlight=magenta/black<br>else<br>&nbsp; set menu_color_normal=cyan/blue<br>&nbsp; set menu_color_highlight=white/blue<br>fi<br>### END /etc/grub.d/05_debian_theme ###<br><br>### BEGIN /etc/grub.d/10_hurd ###<br>### END /etc/grub.d/10_hurd ###<br>
<br>### BEGIN /etc/grub.d/10_linux ###<br>menuentry &quot;Debian, linux 2.6.27-3-generic&quot; {<br>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp;&nbsp; (hd1,1)/boot/vmlinuz-2.6.27-3-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro&nbsp; <br>&nbsp;&nbsp;&nbsp; initrd&nbsp;&nbsp;&nbsp; (hd1,1)/boot/initrd.img-2.6.27-3-generic<br>
}<br>menuentry &quot;Debian, linux 2.6.27-3-generic (single-user mode)&quot; {<br>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp;&nbsp; (hd1,1)/boot/vmlinuz-2.6.27-3-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single<br>&nbsp;&nbsp;&nbsp; initrd&nbsp;&nbsp;&nbsp; (hd1,1)/boot/initrd.img-2.6.27-3-generic<br>
}<br>menuentry &quot;Debian, linux 2.6.27-2-generic&quot; {<br>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp;&nbsp; (hd1,1)/boot/vmlinuz-2.6.27-2-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro&nbsp; <br>&nbsp;&nbsp;&nbsp; initrd&nbsp;&nbsp;&nbsp; (hd1,1)/boot/initrd.img-2.6.27-2-generic<br>
}<br>menuentry &quot;Debian, linux 2.6.27-2-generic (single-user mode)&quot; {<br>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp;&nbsp; (hd1,1)/boot/vmlinuz-2.6.27-2-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single<br>&nbsp;&nbsp;&nbsp; initrd&nbsp;&nbsp;&nbsp; (hd1,1)/boot/initrd.img-2.6.27-2-generic<br>
}<br>menuentry &quot;Debian, linux 2.6.26-5-generic&quot; {<br>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp;&nbsp; (hd1,1)/boot/vmlinuz-2.6.26-5-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro&nbsp; <br>&nbsp;&nbsp;&nbsp; initrd&nbsp;&nbsp;&nbsp; (hd1,1)/boot/initrd.img-2.6.26-5-generic<br>
}<br>menuentry &quot;Debian, linux 2.6.26-5-generic (single-user mode)&quot; {<br>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp;&nbsp; (hd1,1)/boot/vmlinuz-2.6.26-5-generic root=UUID=7eedd8c9-0471-4a63-af65-939402ec5b4e ro single<br>&nbsp;&nbsp;&nbsp; initrd&nbsp;&nbsp;&nbsp; (hd1,1)/boot/initrd.img-2.6.26-5-generic<br>
}<br>### END /etc/grub.d/10_linux ###<br><br>### BEGIN /etc/grub.d/20_memtest86+ ###<br>menuentry &quot;Memory test (memtest86+)&quot; {<br>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp;&nbsp; (hd1,1)/boot/memtest86+.bin<br>}<br>### END /etc/grub.d/20_memtest86+ ###<br>
<br>### BEGIN /etc/grub.d/30_os-prober ###<br>menuentry &quot;Microsoft Windows XP Professional (on /dev/sdb1)&quot; {<br>&nbsp;&nbsp;&nbsp; set root=(hd0,1)<br>&nbsp;&nbsp;&nbsp; chainloader +1<br>}<br>### END /etc/grub.d/30_os-prober ###<br></p><p>One of the things I understand its an old snapshot of a developing tool so the issue I have mentioned may have been resolved as well. <br>
</p><p>Please lemme know if you need any other information as well. <br></p><p>I have put up the bug at launchpad as well</p><p> <a href="https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/267996">https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/267996</a><br>
</p><p>but haven&#39;t heard anything from them as yet. <br></p><p>Looking forward to hearing from you. Sorry for the e-mail becoming so long. <br></p>-- <br> &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Regards,<br> &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Shirish Agarwal<br> &nbsp;This email is licensed under <a href="http://creativecommons.org/licenses/by-nc/3.0/">http://creativecommons.org/licenses/by-nc/3.0/</a><br>
<br>065C 6D79 A68C E7EA 52B3 &nbsp;8D70 950D 53FB 729A 8B17<br>
</div>

------=_Part_8502_11408100.1221971499792--


