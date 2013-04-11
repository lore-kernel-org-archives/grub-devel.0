Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UQIHh-0003sf-TR
	for mharc-grub-devel@gnu.org; Thu, 11 Apr 2013 10:15:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>) id 1UQIHc-0003n0-GR
	for grub-devel@gnu.org; Thu, 11 Apr 2013 10:15:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>) id 1UQIHV-00027p-9N
	for grub-devel@gnu.org; Thu, 11 Apr 2013 10:15:24 -0400
Received: from mail-ie0-x230.google.com ([2607:f8b0:4001:c03::230]:49578)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>)
	id 1UQIHM-00025t-Os; Thu, 11 Apr 2013 10:15:09 -0400
Received: by mail-ie0-f176.google.com with SMTP id x12so2018966ief.7
	for <multiple recipients>; Thu, 11 Apr 2013 07:15:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:date:message-id:subject:from:to
	:content-type; bh=cnNbamfCl8HJcUkdCRwyw6vKiHe9IqznE6q+vGwTcxs=;
	b=COajdMv6NP8N0K8KURDe19vL+emjkj9xRQl9lW+YDu/0+wBFsruZca74eno7CgTnxB
	AP6Dm+vL6U5ZFd+DsPtsmJOgqCXti/faOiiddHigQhELn0S5EPKIcENN8KVewMlIkcOl
	kUUquy39k9Dy6bNi4M/jFb9rWdStfRawow7k8xuo9KwR6Ep9rKjVjWqH3vvjlfZ2DU57
	4SfGi+a8oSOC67RnOrMzRGx8kC3vdstmzBbNhwq5nfJQTKBEAEYcYNjQkqbudfL+UmLd
	2kY8dO6lR9f1i5qCFNoHfg8pr/yD+q2yuvAd3IRtgthk09+HNAKyPGUyN269knmN4msP
	Redw==
MIME-Version: 1.0
X-Received: by 10.42.107.73 with SMTP id c9mr4107309icp.9.1365689707837; Thu,
	11 Apr 2013 07:15:07 -0700 (PDT)
Received: by 10.50.40.194 with HTTP; Thu, 11 Apr 2013 07:15:07 -0700 (PDT)
Date: Thu, 11 Apr 2013 19:45:07 +0530
Message-ID: <CAGA5_H6ay5WEiadZm_T6ruQk9K1viGaMw0W9D1-sO1UqX5CoXA@mail.gmail.com>
Subject: grub efi boot hangs
From: Rajasekhar Pulluru <pullururajasekhar@gmail.com>
To: grub-devel@gnu.org, help-grub@gnu.org
Content-Type: multipart/alternative; boundary=20cf301fc0cbe8be4904da166935
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Apr 2013 14:15:28 -0000

--20cf301fc0cbe8be4904da166935
Content-Type: text/plain; charset=ISO-8859-1

All,

Booting netbsd & linux kernel from grub-efi-x86_64 hangs. No messages are
seen in console after grub boot command .

fs0:\efi\boot>bootx86_64.efi
/* skipped grub header */
grub> set root="(hd0,netbsd1)"
grub> knetbsd (hd0,netbsd1)/netbsd --serial=0,9600
grub> boot


Tried booting 32bit and 64bit kernel, both of them doesn't boot. Grub
version is 1.99, haven't tried grub2. When grub is built for i386-pc
target, it boots the same kernel properly and kernel console messages are
seen.

I tried below steps after checking on forums, but that didn't help.
insmod efi_gop #already loaded
insmod efi_uga #already loaded
insmod font #already loaded

if loadfont ${prefix}/unicode.pf2
then
    insmod gfxterm
    set gfxmode=auto
    set gfxpayload=keep
    terminal_output gfxterm
fi

Would like to know if console used for i386-pc and x86_64-efi are
different?
Would like to get help to boot kernel successfully with efi. Below is the
list of modules loaded in grub.

grub> lsmod
Name    Ref Count       Dependencies
zfsinfo 1               zfs
zfs     2
xzio    1               gcry_crc
xnu_uuid        1               gcry_md5
xnu     1
relocator,bitmap,boot,video,normal,extcmd,bitmap_scale
xfs     1               fshelp
videotest       1               gfxmenu,video,font
videoinfo       1               video
video_cirrus    1               video_fb,pci,video
video_bochs     1               video_fb,pci,video
usbtest 1               usb
usbserial_pl2303        1               usbserial_common,usb,serial
usbserial_ftdi  1               usbserial_common,usb,serial
usbserial_common        3               usb,serial
usbms   1               usb,scsi
usb_keyboard    1               usb,keylayouts
uhci    1               pci,usb
ufs2    1
ufs1    1
udf     1               fshelp
true    1
tga     1               bitmap,bufio
test    1
testload        1
test_blockarg   1               normal,extcmd
tar     1
sleep   1               normal,extcmd
sfs     1               fshelp
setpci  1               pci,extcmd
setjmp  1
search  1               search_label,extcmd,search_fs_file,search_fs_uuid
search_label    2
search_fs_uuid  2
search_fs_file  2
reiserfs        1               fshelp
regexp  1               normal,extcmd
reboot  1
read    1
raid6rec        1               raid
raid5rec        1               raid
probe   1               extcmd
png     1               bitmap,bufio
play    1
password_pbkdf2 1               normal,pbkdf2,gcry_sha512,crypto
pbkdf2  2               crypto
password        1               normal,crypto
part_sunpc      1
part_sun        1
part_gpt        1
part_bsd        1               part_msdos
part_msdos      2
part_apple      1
part_amiga      1
part_acorn      1
ohci    1               pci,boot,usb,cs5536
usb     11              pci
ntfscomp        1               ntfs
ntfs    2               fshelp
nilfs2  1               fshelp
multiboot       1               mmap,relocator,boot,video
multiboot2      1               acpi,mmap,relocator,boot,video
msdospart       1               parttool
parttool        3               normal
minix   1
minix2  1
minicmd 1
memrw   1               extcmd
memdisk 1
mdraid1x        1               raid
mdraid09        1               raid
lvm     1
lssal   1
lspci   1               pci,extcmd
ls      1               normal,extcmd
lsmmap  1               mmap
lsefisystab     1
lsefimmap       1
lsacpi  1               acpi,extcmd
loopback        1               extcmd
loadenv 1               extcmd
loadbios        1               pci
linux   1               mmap,relocator,boot,video
keystatus       1               extcmd
jpeg    1               bitmap,bufio
jfs     1
iso9660 1               fshelp
iorw    1               extcmd
hfsplus 1               fshelp
hfs     1
hexdump 1               extcmd
help    1               normal,extcmd
hello   1               extcmd
hdparm  1               extcmd
hashsum 1               normal,extcmd,crypto
halt    1               acpi
gzio    1
gptsync 1
gfxmenu 2               video,bitmap,normal,font,gfxterm,bitmap_scale,trig
trig    3
gfxterm 3               video,bitmap,extcmd,font,bitmap_scale
gettext 1
gcry_whirlpool  1               crypto
gcry_twofish    1               crypto
gcry_tiger      1               crypto
gcry_sha512     2               crypto
gcry_sha256     1               crypto
gcry_sha1       1               crypto
gcry_serpent    1               crypto
gcry_seed       1               crypto
gcry_rmd160     1               crypto
gcry_rijndael   1               crypto
gcry_rfc2268    1               crypto
gcry_md5        2               crypto
gcry_md4        1               crypto
gcry_des        1               crypto
gcry_crc        2               crypto
gcry_cast5      1               crypto
gcry_camellia   1               crypto
gcry_blowfish   1               crypto
gcry_arcfour    1               crypto
font    7               video,bufio
fixvideo        1               pci
fat     1
ext2    1               fshelp
example_functional_test 1               functional_test
functional_test 2               extcmd
efi_uga 1               video_fb,pci,video
efi_gop 1               video_fb,video
video_fb        5               video
echo    1               extcmd
dm_nv   1               raid
raid    6
date    1               normal,datetime
datehook        1               normal,datetime
datetime        3
cs5536  2               pci
cpio    1
configfile      1               normal
normal  19              boot,extcmd,crypto,terminal
terminal        20
crypto  47
cmp     1
chain   1               boot
cat     1               extcmd
bufio   11
btrfs   1
bsd     1
mmap,relocator,cpuid,boot,aout,video,extcmd,serial,elf
elf     2
serial  7               terminfo,extcmd
terminfo        8               extcmd
video   29
cpuid   2               extcmd
relocator       6               mmap
blocklist       1
bitmap_scale    7               bitmap
bitmap  17
befs    1               fshelp
befs_be 1               fshelp
at_keyboard     1               boot,keylayouts
keylayouts      3
ata_pthru       1               ata
ata     2               pci,scsi
scsi    4
pci     25
appleldr        1               boot
boot    29
aout    2
afs     1               fshelp
afs_be  1               fshelp
affs    1               fshelp
fshelp  16
acpi    4               mmap,extcmd
extcmd  69
mmap    16

Thanks & Regards,
Rajasekhar

--20cf301fc0cbe8be4904da166935
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: base64

PGRpdiBkaXI9Imx0ciI+PGRpdj5BbGwsPGJyPjxicj5Cb290aW5nIG5ldGJzZCAmYW1wOyBsaW51
eCBrZXJuZWwgZnJvbSBncnViLWVmaS14ODZfNjQgaGFuZ3MuIE5vIG1lc3NhZ2VzIGFyZSBzZWVu
IGluIGNvbnNvbGUgYWZ0ZXIgZ3J1YiBib290IGNvbW1hbmQgLiA8YnI+PGJyPmZzMDpcZWZpXGJv
b3QmZ3Q7Ym9vdHg4Nl82NC5lZmkgPGJyPjwvZGl2PjxkaXY+Lyogc2tpcHBlZCBncnViIGhlYWRl
ciAqLzxicj4NCjwvZGl2PjxkaXY+Z3J1YiZndDsgc2V0IHJvb3Q9JnF1b3Q7KGhkMCxuZXRic2Qx
KSZxdW90Ozxicj5ncnViJmd0OyBrbmV0YnNkIChoZDAsbmV0YnNkMSkvbmV0YnNkIC0tc2VyaWFs
PTAsOTYwMDxicj5ncnViJmd0OyBib290PGJyPjxicj48YnI+VHJpZWQgYm9vdGluZyAzMmJpdCBh
bmQgNjRiaXQga2VybmVsLCBib3RoIG9mIHRoZW0gZG9lc24mIzM5O3QgYm9vdC4gR3J1YiB2ZXJz
aW9uIGlzIDEuOTksIGhhdmVuJiMzOTt0IHRyaWVkIGdydWIyLiBXaGVuIGdydWIgaXMgYnVpbHQg
Zm9yIGkzODYtcGMgdGFyZ2V0LCBpdCBib290cyB0aGUgc2FtZSBrZXJuZWwgcHJvcGVybHkgYW5k
IGtlcm5lbCBjb25zb2xlIG1lc3NhZ2VzIGFyZSBzZWVuLjxicj4NCjxicj48L2Rpdj48ZGl2Pkkg
dHJpZWQgYmVsb3cgc3RlcHMgYWZ0ZXIgY2hlY2tpbmcgb24gZm9ydW1zLCBidXQgdGhhdCBkaWRu
JiMzOTt0IGhlbHAuPGJyPmluc21vZCBlZmlfZ29wICNhbHJlYWR5IGxvYWRlZDxicj5pbnNtb2Qg
ZWZpX3VnYSAjYWxyZWFkeSBsb2FkZWQ8YnI+aW5zbW9kIGZvbnQgI2FscmVhZHkgbG9hZGVkPGJy
Pjxicj5pZiBsb2FkZm9udCAke3ByZWZpeH0vdW5pY29kZS5wZjI8YnI+DQp0aGVuPGJyPqAgoCBp
bnNtb2QgZ2Z4dGVybTxicj6gIKAgc2V0IGdmeG1vZGU9YXV0bzxicj6gIKAgc2V0IGdmeHBheWxv
YWQ9a2VlcDxicj6gIKAgdGVybWluYWxfb3V0cHV0IGdmeHRlcm08YnI+Zmk8YnI+PGJyPjwvZGl2
PjxkaXY+V291bGQgbGlrZSB0byBrbm93IGlmIGNvbnNvbGUgdXNlZCBmb3IgaTM4Ni1wYyBhbmQg
eDg2XzY0LWVmaSBhcmUgZGlmZmVyZW50PyA8YnI+PC9kaXY+PGRpdj4NCldvdWxkIGxpa2UgdG8g
Z2V0IGhlbHAgdG8gYm9vdCBrZXJuZWwgc3VjY2Vzc2Z1bGx5IHdpdGggZWZpLiBCZWxvdyBpcyB0
aGUgbGlzdCBvZiBtb2R1bGVzIGxvYWRlZCBpbiBncnViLjxicj48YnI+Z3J1YiZndDsgbHNtb2Q8
YnI+TmFtZaCgoCBSZWYgQ291bnSgoKCgoKAgRGVwZW5kZW5jaWVzPGJyPnpmc2luZm8gMaCgoKCg
oKCgoKCgoKCgIHpmczxicj56ZnOgoKCgIDI8YnI+eHppb6CgoCAxoKCgoKCgoKCgoKCgoKAgZ2Ny
eV9jcmM8YnI+DQp4bnVfdXVpZKCgoKCgoKAgMaCgoKCgoKCgoKCgoKCgIGdjcnlfbWQ1PGJyPnhu
daCgoKAgMaCgoKCgoKCgoKCgoKCgIHJlbG9jYXRvcixiaXRtYXAsYm9vdCx2aWRlbyxub3JtYWws
ZXh0Y21kLGJpdG1hcF9zY2FsZTxicj54ZnOgoKCgIDGgoKCgoKCgoKCgoKCgoCBmc2hlbHA8YnI+
dmlkZW90ZXN0oKCgoKCgIDGgoKCgoKCgoKCgoKCgoCBnZnhtZW51LHZpZGVvLGZvbnQ8YnI+dmlk
ZW9pbmZvoKCgoKCgIDGgoKCgoKCgoKCgoKCgoCB2aWRlbzxicj4NCnZpZGVvX2NpcnJ1c6CgoCAx
oKCgoKCgoKCgoKCgoKAgdmlkZW9fZmIscGNpLHZpZGVvPGJyPnZpZGVvX2JvY2hzoKCgoCAxoKCg
oKCgoKCgoKCgoKAgdmlkZW9fZmIscGNpLHZpZGVvPGJyPnVzYnRlc3QgMaCgoKCgoKCgoKCgoKCg
IHVzYjxicj51c2JzZXJpYWxfcGwyMzAzoKCgoKCgoCAxoKCgoKCgoKCgoKCgoKAgdXNic2VyaWFs
X2NvbW1vbix1c2Isc2VyaWFsPGJyPnVzYnNlcmlhbF9mdGRpoCAxoKCgoKCgoKCgoKCgoKAgdXNi
c2VyaWFsX2NvbW1vbix1c2Isc2VyaWFsPGJyPg0KdXNic2VyaWFsX2NvbW1vbqCgoKCgoKAgM6Cg
oKCgoKCgoKCgoKCgIHVzYixzZXJpYWw8YnI+dXNibXOgoCAxoKCgoKCgoKCgoKCgoKAgdXNiLHNj
c2k8YnI+dXNiX2tleWJvYXJkoKCgIDGgoKCgoKCgoKCgoKCgoCB1c2Isa2V5bGF5b3V0czxicj51
aGNpoKCgIDGgoKCgoKCgoKCgoKCgoCBwY2ksdXNiPGJyPnVmczKgoKAgMTxicj51ZnMxoKCgIDE8
YnI+dWRmoKCgoCAxoKCgoKCgoKCgoKCgoKAgZnNoZWxwPGJyPg0KdHJ1ZaCgoCAxPGJyPnRnYaCg
oKAgMaCgoKCgoKCgoKCgoKCgIGJpdG1hcCxidWZpbzxicj50ZXN0oKCgIDE8YnI+dGVzdGxvYWSg
oKCgoKCgIDE8YnI+dGVzdF9ibG9ja2FyZ6CgIDGgoKCgoKCgoKCgoKCgoCBub3JtYWwsZXh0Y21k
PGJyPnRhcqCgoKAgMTxicj5zbGVlcKCgIDGgoKCgoKCgoKCgoKCgoCBub3JtYWwsZXh0Y21kPGJy
PnNmc6CgoKAgMaCgoKCgoKCgoKCgoKCgIGZzaGVscDxicj4NCnNldHBjaaAgMaCgoKCgoKCgoKCg
oKCgIHBjaSxleHRjbWQ8YnI+c2V0am1woCAxPGJyPnNlYXJjaKAgMaCgoKCgoKCgoKCgoKCgIHNl
YXJjaF9sYWJlbCxleHRjbWQsc2VhcmNoX2ZzX2ZpbGUsc2VhcmNoX2ZzX3V1aWQ8YnI+c2VhcmNo
X2xhYmVsoKCgIDI8YnI+c2VhcmNoX2ZzX3V1aWSgIDI8YnI+c2VhcmNoX2ZzX2ZpbGWgIDI8YnI+
cmVpc2VyZnOgoKCgoKCgIDGgoKCgoKCgoKCgoKCgoCBmc2hlbHA8YnI+DQpyZWdleHCgIDGgoKCg
oKCgoKCgoKCgoCBub3JtYWwsZXh0Y21kPGJyPnJlYm9vdKAgMTxicj5yZWFkoKCgIDE8YnI+cmFp
ZDZyZWOgoKCgoKCgIDGgoKCgoKCgoKCgoKCgoCByYWlkPGJyPnJhaWQ1cmVjoKCgoKCgoCAxoKCg
oKCgoKCgoKCgoKAgcmFpZDxicj5wcm9iZaCgIDGgoKCgoKCgoKCgoKCgoCBleHRjbWQ8YnI+PC9k
aXY+PGRpdj5wbmegoKCgIDGgoKCgoKCgoKCgoKCgoCBiaXRtYXAsYnVmaW88YnI+DQpwbGF5oKCg
IDE8YnI+cGFzc3dvcmRfcGJrZGYyIDGgoKCgoKCgoKCgoKCgoCBub3JtYWwscGJrZGYyLGdjcnlf
c2hhNTEyLGNyeXB0bzxicj5wYmtkZjKgIDKgoKCgoKCgoKCgoKCgoCBjcnlwdG88YnI+cGFzc3dv
cmSgoKCgoKCgIDGgoKCgoKCgoKCgoKCgoCBub3JtYWwsY3J5cHRvPGJyPnBhcnRfc3VucGOgoKCg
oCAxPGJyPnBhcnRfc3VuoKCgoKCgoCAxPGJyPnBhcnRfZ3B0oKCgoKCgoCAxPGJyPg0KcGFydF9i
c2SgoKCgoKCgIDGgoKCgoKCgoKCgoKCgoCBwYXJ0X21zZG9zPGJyPnBhcnRfbXNkb3OgoKCgoCAy
PGJyPnBhcnRfYXBwbGWgoKCgoCAxPGJyPnBhcnRfYW1pZ2GgoKCgoCAxPGJyPnBhcnRfYWNvcm6g
oKCgoCAxPGJyPm9oY2mgoKAgMaCgoKCgoKCgoKCgoKCgIHBjaSxib290LHVzYixjczU1MzY8YnI+
dXNioKCgoCAxMaCgoKCgoKCgoKCgoKAgcGNpPGJyPm50ZnNjb21woKCgoKCgoCAxoKCgoKCgoKCg
oKCgoKAgbnRmczxicj4NCm50ZnOgoKAgMqCgoKCgoKCgoKCgoKCgIGZzaGVscDxicj5uaWxmczKg
IDGgoKCgoKCgoKCgoKCgoCBmc2hlbHA8YnI+bXVsdGlib290oKCgoKCgIDGgoKCgoKCgoKCgoKCg
oCBtbWFwLHJlbG9jYXRvcixib290LHZpZGVvPGJyPm11bHRpYm9vdDKgoKCgoCAxoKCgoKCgoKCg
oKCgoKAgYWNwaSxtbWFwLHJlbG9jYXRvcixib290LHZpZGVvPGJyPm1zZG9zcGFydKCgoKCgoCAx
oKCgoKCgoKCgoKCgoKAgcGFydHRvb2w8YnI+DQpwYXJ0dG9vbKCgoKCgoKAgM6CgoKCgoKCgoKCg
oKCgIG5vcm1hbDxicj5taW5peKCgIDE8YnI+bWluaXgyoCAxPGJyPm1pbmljbWQgMTxicj5tZW1y
d6CgIDGgoKCgoKCgoKCgoKCgoCBleHRjbWQ8YnI+bWVtZGlzayAxPGJyPm1kcmFpZDF4oKCgoKCg
oCAxoKCgoKCgoKCgoKCgoKAgcmFpZDxicj5tZHJhaWQwOaCgoKCgoKAgMaCgoKCgoKCgoKCgoKCg
IHJhaWQ8YnI+bHZtoKCgoCAxPGJyPg0KbHNzYWygoCAxPGJyPmxzcGNpoKAgMaCgoKCgoKCgoKCg
oKCgIHBjaSxleHRjbWQ8YnI+bHOgoKCgoCAxoKCgoKCgoKCgoKCgoKAgbm9ybWFsLGV4dGNtZDxi
cj5sc21tYXCgIDGgoKCgoKCgoKCgoKCgoCBtbWFwPGJyPmxzZWZpc3lzdGFioKCgoCAxPGJyPmxz
ZWZpbW1hcKCgoKCgoCAxPGJyPmxzYWNwaaAgMaCgoKCgoKCgoKCgoKCgIGFjcGksZXh0Y21kPGJy
Pmxvb3BiYWNroKCgoKCgoCAxoKCgoKCgoKCgoKCgoKAgZXh0Y21kPGJyPg0KbG9hZGVudiAxoKCg
oKCgoKCgoKCgoKAgZXh0Y21kPGJyPmxvYWRiaW9zoKCgoKCgoCAxoKCgoKCgoKCgoKCgoKAgcGNp
PGJyPmxpbnV4oKAgMaCgoKCgoKCgoKCgoKCgIG1tYXAscmVsb2NhdG9yLGJvb3QsdmlkZW88YnI+
PC9kaXY+PGRpdj5rZXlzdGF0dXOgoKCgoKAgMaCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj5qcGVn
oKCgIDGgoKCgoKCgoKCgoKCgoCBiaXRtYXAsYnVmaW88YnI+amZzoKCgoCAxPGJyPg0KaXNvOTY2
MCAxoKCgoKCgoKCgoKCgoKAgZnNoZWxwPGJyPmlvcnegoKAgMaCgoKCgoKCgoKCgoKCgIGV4dGNt
ZDxicj5oZnNwbHVzIDGgoKCgoKCgoKCgoKCgoCBmc2hlbHA8YnI+aGZzoKCgoCAxPGJyPmhleGR1
bXAgMaCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj5oZWxwoKCgIDGgoKCgoKCgoKCgoKCgoCBub3Jt
YWwsZXh0Y21kPGJyPmhlbGxvoKAgMaCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj4NCmhkcGFybaAg
MaCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj5oYXNoc3VtIDGgoKCgoKCgoKCgoKCgoCBub3JtYWws
ZXh0Y21kLGNyeXB0bzxicj5oYWx0oKCgIDGgoKCgoKCgoKCgoKCgoCBhY3BpPGJyPmd6aW+goKAg
MTxicj5ncHRzeW5jIDE8YnI+Z2Z4bWVudSAyoKCgoKCgoKCgoKCgoKAgdmlkZW8sYml0bWFwLG5v
cm1hbCxmb250LGdmeHRlcm0sYml0bWFwX3NjYWxlLHRyaWc8YnI+dHJpZ6CgoCAzPGJyPg0KZ2Z4
dGVybSAzoKCgoKCgoKCgoKCgoKAgdmlkZW8sYml0bWFwLGV4dGNtZCxmb250LGJpdG1hcF9zY2Fs
ZTxicj5nZXR0ZXh0IDE8YnI+Z2NyeV93aGlybHBvb2ygIDGgoKCgoKCgoKCgoKCgoCBjcnlwdG88
YnI+Z2NyeV90d29maXNooKCgIDGgoKCgoKCgoKCgoKCgoCBjcnlwdG88YnI+Z2NyeV90aWdlcqCg
oKCgIDGgoKCgoKCgoKCgoKCgoCBjcnlwdG88YnI+Z2NyeV9zaGE1MTKgoKCgIDKgoKCgoKCgoKCg
oKCgoCBjcnlwdG88YnI+DQpnY3J5X3NoYTI1NqCgoKAgMaCgoKCgoKCgoKCgoKCgIGNyeXB0bzxi
cj5nY3J5X3NoYTGgoKCgoKAgMaCgoKCgoKCgoKCgoKCgIGNyeXB0bzxicj5nY3J5X3NlcnBlbnSg
oKAgMaCgoKCgoKCgoKCgoKCgIGNyeXB0bzxicj5nY3J5X3NlZWSgoKCgoKAgMaCgoKCgoKCgoKCg
oKCgIGNyeXB0bzxicj5nY3J5X3JtZDE2MKCgoKAgMaCgoKCgoKCgoKCgoKCgIGNyeXB0bzxicj5n
Y3J5X3Jpam5kYWVsoKAgMaCgoKCgoKCgoKCgoKCgIGNyeXB0bzxicj4NCmdjcnlfcmZjMjI2OKCg
oCAxoKCgoKCgoKCgoKCgoKAgY3J5cHRvPGJyPmdjcnlfbWQ1oKCgoKCgoCAyoKCgoKCgoKCgoKCg
oKAgY3J5cHRvPGJyPmdjcnlfbWQ0oKCgoKCgoCAxoKCgoKCgoKCgoKCgoKAgY3J5cHRvPGJyPmdj
cnlfZGVzoKCgoKCgoCAxoKCgoKCgoKCgoKCgoKAgY3J5cHRvPGJyPmdjcnlfY3JjoKCgoKCgoCAy
oKCgoKCgoKCgoKCgoKAgY3J5cHRvPGJyPmdjcnlfY2FzdDWgoKCgoCAxoKCgoKCgoKCgoKCgoKAg
Y3J5cHRvPGJyPg0KZ2NyeV9jYW1lbGxpYaCgIDGgoKCgoKCgoKCgoKCgoCBjcnlwdG88YnI+Z2Ny
eV9ibG93ZmlzaKCgIDGgoKCgoKCgoKCgoKCgoCBjcnlwdG88YnI+Z2NyeV9hcmNmb3VyoKCgIDGg
oKCgoKCgoKCgoKCgoCBjcnlwdG88YnI+Zm9udKCgoCA3oKCgoKCgoKCgoKCgoKAgdmlkZW8sYnVm
aW88YnI+Zml4dmlkZW+goKCgoKCgIDGgoKCgoKCgoKCgoKCgoCBwY2k8YnI+ZmF0oKCgoCAxPGJy
PjwvZGl2Pg0KPGRpdj5leHQyoKCgIDGgoKCgoKCgoKCgoKCgoCBmc2hlbHA8YnI+ZXhhbXBsZV9m
dW5jdGlvbmFsX3Rlc3QgMaCgoKCgoKCgoKCgoKCgIGZ1bmN0aW9uYWxfdGVzdDxicj5mdW5jdGlv
bmFsX3Rlc3QgMqCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj5lZmlfdWdhIDGgoKCgoKCgoKCgoKCg
oCB2aWRlb19mYixwY2ksdmlkZW88YnI+ZWZpX2dvcCAxoKCgoKCgoKCgoKCgoKAgdmlkZW9fZmIs
dmlkZW88YnI+DQp2aWRlb19mYqCgoKCgoKAgNaCgoKCgoKCgoKCgoKCgIHZpZGVvPGJyPmVjaG+g
oKAgMaCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj5kbV9udqCgIDGgoKCgoKCgoKCgoKCgoCByYWlk
PGJyPnJhaWSgoKAgNjxicj5kYXRloKCgIDGgoKCgoKCgoKCgoKCgoCBub3JtYWwsZGF0ZXRpbWU8
YnI+ZGF0ZWhvb2ugoKCgoKCgIDGgoKCgoKCgoKCgoKCgoCBub3JtYWwsZGF0ZXRpbWU8YnI+ZGF0
ZXRpbWWgoKCgoKCgIDM8YnI+DQpjczU1MzagIDKgoKCgoKCgoKCgoKCgoCBwY2k8YnI+Y3Bpb6Cg
oCAxPGJyPmNvbmZpZ2ZpbGWgoKCgoCAxoKCgoKCgoKCgoKCgoKAgbm9ybWFsPGJyPm5vcm1hbKAg
MTmgoKCgoKCgoKCgoKCgIGJvb3QsZXh0Y21kLGNyeXB0byx0ZXJtaW5hbDxicj50ZXJtaW5hbKCg
oKCgoKAgMjA8YnI+Y3J5cHRvoCA0Nzxicj5jbXCgoKCgIDE8YnI+Y2hhaW6goCAxoKCgoKCgoKCg
oKCgoKAgYm9vdDxicj4NCmNhdKCgoKAgMaCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj5idWZpb6Cg
IDExPGJyPmJ0cmZzoKAgMTxicj5ic2SgoKCgIDGgoKCgoKCgoKCgoKCgoCBtbWFwLHJlbG9jYXRv
cixjcHVpZCxib290LGFvdXQsdmlkZW8sZXh0Y21kLHNlcmlhbCxlbGY8YnI+ZWxmoKCgoCAyPGJy
PnNlcmlhbKAgN6CgoKCgoKCgoKCgoKCgIHRlcm1pbmZvLGV4dGNtZDxicj50ZXJtaW5mb6CgoKCg
oKAgOKCgoKCgoKCgoKCgoKCgIGV4dGNtZDxicj4NCnZpZGVvoKAgMjk8YnI+Y3B1aWSgoCAyoKCg
oKCgoKCgoKCgoKAgZXh0Y21kPGJyPnJlbG9jYXRvcqCgoKCgoCA2oKCgoKCgoKCgoKCgoKAgbW1h
cDxicj5ibG9ja2xpc3SgoKCgoKAgMTxicj5iaXRtYXBfc2NhbGWgoKAgN6CgoKCgoKCgoKCgoKCg
IGJpdG1hcDxicj5iaXRtYXCgIDE3PGJyPmJlZnOgoKAgMaCgoKCgoKCgoKCgoKCgIGZzaGVscDxi
cj5iZWZzX2JlIDGgoKCgoKCgoKCgoKCgoCBmc2hlbHA8YnI+DQphdF9rZXlib2FyZKCgoKAgMaCg
oKCgoKCgoKCgoKCgIGJvb3Qsa2V5bGF5b3V0czxicj5rZXlsYXlvdXRzoKCgoKAgMzxicj5hdGFf
cHRocnWgoKCgoKAgMaCgoKCgoKCgoKCgoKCgIGF0YTxicj5hdGGgoKCgIDKgoKCgoKCgoKCgoKCg
oCBwY2ksc2NzaTxicj5zY3NpoKCgIDQ8YnI+cGNpoKCgoCAyNTxicj48L2Rpdj48ZGl2PmFwcGxl
bGRyoKCgoKCgoCAxoKCgoKCgoKCgoKCgoKAgYm9vdDxicj4NCmJvb3SgoKAgMjk8YnI+YW91dKCg
oCAyPGJyPmFmc6CgoKAgMaCgoKCgoKCgoKCgoKCgIGZzaGVscDxicj5hZnNfYmWgIDGgoKCgoKCg
oKCgoKCgoCBmc2hlbHA8YnI+YWZmc6CgoCAxoKCgoKCgoKCgoKCgoKAgZnNoZWxwPGJyPmZzaGVs
cKAgMTY8YnI+YWNwaaCgoCA0oKCgoKCgoKCgoKCgoKAgbW1hcCxleHRjbWQ8YnI+ZXh0Y21koCA2
OTxicj5tbWFwoKCgIDE2PGJyPjxicj48L2Rpdj48ZGl2Pg0KVGhhbmtzICZhbXA7IFJlZ2FyZHMs
PGJyPjwvZGl2PjxkaXY+UmFqYXNla2hhcjxicj48L2Rpdj48YnI+PC9kaXY+DQo=
--20cf301fc0cbe8be4904da166935--

