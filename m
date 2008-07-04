Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEgl6-0001o4-Dn
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 04:35:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEgl3-0001n6-1x
	for grub-devel@gnu.org; Fri, 04 Jul 2008 04:35:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEgky-0001mE-HV
	for grub-devel@gnu.org; Fri, 04 Jul 2008 04:35:08 -0400
Received: from [199.232.76.173] (port=44910 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEgky-0001mB-5C
	for grub-devel@gnu.org; Fri, 04 Jul 2008 04:35:04 -0400
Received: from moutng.kundenserver.de ([212.227.126.179]:57761)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KEgkw-0003pU-4k
	for grub-devel@gnu.org; Fri, 04 Jul 2008 04:35:04 -0400
Received: from fz (e180030129.adsl.alicedsl.de [85.180.30.129])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KEgkE0BTF-0002U7; Fri, 04 Jul 2008 10:34:19 +0200
Message-ID: <D0D42D88A8EE4BCEBD5359D50DE5F93A@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com><1214937759.9353.64.camel@localhost>
	<20080701204816.GA31206@thorin><1214954927.9353.91.camel@localhost>
	<20080702142245.GA21064@thorin><1215027160.9353.125.camel@localhost>
	<20080703140211.GA19341@thorin><1215104875.8123.23.camel@localhost>
	<20080704000829.GE4074@thorin><1215135163.26019.44.camel@localhost>
	<ca0f59980807032349w600fba75ncf58f8302d0052cd@mail.gmail.com>
Date: Fri, 4 Jul 2008 10:33:59 +0200
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_000D_01C8DDC1.787D66D0"
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX18SwEpcRk7YaCuhs6vWjBsAU44hoQaMHUUnEyx
	07+2MQGmFTOKUBMCpvfBIeFLQxPs8+wvnAhW5rOg4yv+M7MoPh
	ityPhBb9G1cyN58RTBch2hmC/XrcxWq
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Fri, 04 Jul 2008 08:35:09 -0000

Dies ist eine mehrteilige Nachricht im MIME-Format.

------=_NextPart_000_000D_01C8DDC1.787D66D0
Content-Type: text/plain;
	format=flowed;
	charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit

From: "Bean" <bean123ch@gmail.com>
Sent: Friday, July 04, 2008 8:49 AM


> First of all, grub-setup is conservative enough. It read the data
> twice, one using host os, one using grub, and compare result. If the
> data is corrupted, the comparison will fail and it will refuse to
> install.

I thought a few agos as I started to try out ext4 grub-install did success 
and then on reboot GRUB just failed with file not found.
I just tried it out now again on Debian unstable with GRUB 2 1.96+20080626-1 
with whole / as ext4 with extents,uninit_bg and flex_bg

grub-setup uses 100% CPU and last strace output is this:

open("/dev/sda1", O_RDONLY|O_SYNC)      = 3
ioctl(3, BLKFLSBUF, 0)                  = 0
lseek(3, 523279872, SEEK_SET)           = 523279872
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096) = 
4096
close(3)

Attached is the full strace output
For me personally this isn't a problem, I only use ext4 in VMware and I know 
now that GRUB doestn't work with it :) 

------=_NextPart_000_000D_01C8DDC1.787D66D0
Content-Type: text/plain;
	format=flowed;
	name="strace.txt";
	reply-type=original
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="strace.txt"

execve("/usr/sbin/grub-setup", ["grub-setup", =
"--directory=3D/boot/grub",
"--device-map=3D/boot/grub/device.m"..., "/dev/sda"], [/* 17 vars */]) =
=3D 0
brk(0)                                  =3D 0x13ac000
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D
0x7ff16ded8000
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or
directory)
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D
0x7ff16ded6000
access("/etc/ld.so.preload", R_OK)      =3D -1 ENOENT (No such file or
directory)
open("/etc/ld.so.cache", O_RDONLY)      =3D 3
fstat(3, {st_mode=3DS_IFREG|0644, st_size=3D7128, ...}) =3D 0
mmap(NULL, 7128, PROT_READ, MAP_PRIVATE, 3, 0) =3D 0x7ff16ded4000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or
directory)
open("/lib/libc.so.6", O_RDONLY)        =3D 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300\342"..., =
832) =3D
832
fstat(3, {st_mode=3DS_IFREG|0755, st_size=3D1379632, ...}) =3D 0
mmap(NULL, 3486328, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, =
0) =3D
0x7ff16d96a000
mprotect(0x7ff16dab4000, 2097152, PROT_NONE) =3D 0
mmap(0x7ff16dcb4000, 20480, PROT_READ|PROT_WRITE,
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x14a000) =3D 0x7ff16dcb4000
mmap(0x7ff16dcb9000, 17016, PROT_READ|PROT_WRITE,
MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) =3D 0x7ff16dcb9000
close(3)                                =3D 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D
0x7ff16ded3000
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D
0x7ff16ded2000
arch_prctl(ARCH_SET_FS, 0x7ff16ded26e0) =3D 0
mprotect(0x7ff16dcb4000, 12288, PROT_READ) =3D 0
munmap(0x7ff16ded4000, 7128)            =3D 0
brk(0)                                  =3D 0x13ac000
brk(0x13cd000)                          =3D 0x13cd000
open("/boot/grub/device.map", O_RDONLY) =3D 3
fstat(3, {st_mode=3DS_IFREG|0644, st_size=3D30, ...}) =3D 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D
0x7ff16ded5000
read(3, "(hd0)\t/dev/sda\n(hd1)\t/dev/sdb\n", 4096) =3D 30
stat("/dev/sda", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =
=3D 0
lstat("/dev", {st_mode=3DS_IFDIR|0755, st_size=3D2580, ...}) =3D 0
lstat("/dev/sda", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), =
...}) =3D 0
stat("/dev/sdb", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), =
...}) =3D 0
lstat("/dev", {st_mode=3DS_IFDIR|0755, st_size=3D2580, ...}) =3D 0
lstat("/dev/sdb", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), =
...}) =3D 0
read(3, "", 4096)                       =3D 0
close(3)                                =3D 0
munmap(0x7ff16ded5000, 4096)            =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed9478)  =3D 0
close(3)                                =3D 0
open("/dev/sda", O_RDONLY|O_SYNC)       =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 8589869056, SEEK_SET)          =3D 8589869056
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda488)  =3D 0
close(3)                                =3D 0
open("/dev/sda", O_RDONLY|O_SYNC)       =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 0, SEEK_SET)                   =3D 0
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
512) =3D
512
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
3584) =3D
3584
close(3)                                =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed8ff8)  =3D 0
close(3)                                =3D 0
stat("/dev/.devfsd", 0x7fff75ed8ed0)    =3D -1 ENOENT (No such file or
directory)
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 8587116032, SEEK_SET)          =3D 8587116032
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 8587120128, SEEK_SET)          =3D 8587120128
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed9478)  =3D 0
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY|O_SYNC)       =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 8589869056, SEEK_SET)          =3D 8589869056
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda488)  =3D 0
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY|O_SYNC)       =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 0, SEEK_SET)                   =3D 0
read(3, "\353L\220\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
512) =3D
512
read(3, "RV\276\33\201\350@\1^\277\364\201f\213-\203}\10\0\17\204"..., =
3584)
=3D 3584
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed8ff8)  =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 32764416, SEEK_SET)            =3D 32764416
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 32768512, SEEK_SET)            =3D 32768512
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed8ff8)  =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 8554215424, SEEK_SET)          =3D 8554215424
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed8f60)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 8554219520, SEEK_SET)          =3D 8554219520
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda1d8)  =3D 0
close(3)                                =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda498)  =3D 0
close(3)                                =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed9d58)  =3D 0
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda1d8)  =3D 0
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda498)  =3D 0
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed9d58)  =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 18446744073709548032, SEEK_SET) =3D -1 EINVAL (Invalid =
argument)
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 0, SEEK_SET)                   =3D 0
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
512) =3D
512
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 512, SEEK_SET)                 =3D 512
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sdb", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 16), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75ed9d58)  =3D 0
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 18446744073709549568, SEEK_SET) =3D -1 EINVAL (Invalid =
argument)
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 0, SEEK_SET)                   =3D 0
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
512) =3D
512
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 18446744073709549568, SEEK_SET) =3D -1 EINVAL (Invalid =
argument)
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 512, SEEK_SET)                 =3D 512
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
512) =3D
512
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 18446744073709549568, SEEK_SET) =3D -1 EINVAL (Invalid =
argument)
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 1024, SEEK_SET)                =3D 1024
read(3, "\0\370\7\0\2\336\37\0\346\227\1\0\234\267\34\0\32\251\7"..., =
512) =3D
512
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 18446744073709549568, SEEK_SET) =3D -1 EINVAL (Invalid =
argument)
close(3)                                =3D 0
open("/dev/sdb1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75ed9cc0)         =3D 0
close(3)                                =3D 0
open("/dev/sdb2", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 1536, SEEK_SET)                =3D 1536
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
512) =3D
512
close(3)                                =3D 0
stat("/dev/sda", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =
=3D 0
lstat("/dev", {st_mode=3DS_IFDIR|0755, st_size=3D2580, ...}) =3D 0
lstat("/dev/sda", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), =
...}) =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
ioctl(3, 0x301, 0x7fff75eda580)         =3D 0
close(3)                                =3D 0
stat("/boot/grub", {st_mode=3DS_IFDIR|0755, st_size=3D4096, ...}) =3D 0
open("/dev/mapper", O_RDONLY|O_NONBLOCK|O_DIRECTORY|0x80000) =3D -1 =
ENOENT (No
such file or directory)
open("/dev/evms", O_RDONLY|O_NONBLOCK|O_DIRECTORY|0x80000) =3D -1 ENOENT =
(No
such file or directory)
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|0x80000) =3D 3
fstat(3, {st_mode=3DS_IFDIR|0755, st_size=3D2580, ...}) =3D 0
fcntl(3, F_GETFD)                       =3D 0x1 (flags FD_CLOEXEC)
getcwd("/root", 10)                     =3D 6
chdir("/dev")                           =3D 0
getdents(3, /* 129 entries */, 4096)    =3D 3752
lstat("vcsa6", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 134), ...}) =
=3D 0
lstat("vcs6", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 6), ...}) =
=3D 0
lstat("vcsa5", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 133), ...}) =
=3D 0
lstat("vcs5", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 5), ...}) =
=3D 0
lstat("vcsa4", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 132), ...}) =
=3D 0
lstat("vcs4", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 4), ...}) =
=3D 0
lstat("vcsa3", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 131), ...}) =
=3D 0
lstat("vcs3", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 3), ...}) =
=3D 0
lstat("vcsa2", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 130), ...}) =
=3D 0
lstat("vcs2", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 2), ...}) =
=3D 0
lstat("vcsa1", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 129), ...}) =
=3D 0
lstat("vcs1", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 1), ...}) =
=3D 0
lstat("vmci", {st_mode=3DS_IFCHR|0600, st_rdev=3Dmakedev(254, 0), ...}) =
=3D 0
lstat("log", {st_mode=3DS_IFSOCK|0666, st_size=3D0, ...}) =3D 0
lstat("xconsole", {st_mode=3DS_IFIFO|0640, st_size=3D0, ...}) =3D 0
lstat("cdrom", {st_mode=3DS_IFLNK|0777, st_size=3D3, ...}) =3D 0
lstat("hda", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(3, 0), ...}) =3D =
0
lstat("vcsa", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 128), ...}) =
=3D 0
lstat("vcs", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(7, 0), ...}) =3D =
0
lstat("tty9", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 9), ...}) =
=3D 0
lstat("tty8", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 8), ...}) =
=3D 0
lstat("tty7", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 7), ...}) =
=3D 0
lstat("tty63", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 63), ...}) =
=3D 0
lstat("tty62", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 62), ...}) =
=3D 0
lstat("tty61", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 61), ...}) =
=3D 0
lstat("tty60", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 60), ...}) =
=3D 0
lstat("tty6", {st_mode=3DS_IFCHR|0600, st_rdev=3Dmakedev(4, 6), ...}) =
=3D 0
lstat("tty59", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 59), ...}) =
=3D 0
lstat("tty58", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 58), ...}) =
=3D 0
lstat("tty57", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 57), ...}) =
=3D 0
lstat("tty56", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 56), ...}) =
=3D 0
lstat("tty55", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 55), ...}) =
=3D 0
lstat("tty54", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 54), ...}) =
=3D 0
lstat("tty53", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 53), ...}) =
=3D 0
lstat("tty52", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 52), ...}) =
=3D 0
lstat("tty51", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 51), ...}) =
=3D 0
lstat("tty50", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 50), ...}) =
=3D 0
lstat("tty5", {st_mode=3DS_IFCHR|0600, st_rdev=3Dmakedev(4, 5), ...}) =
=3D 0
lstat("tty49", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 49), ...}) =
=3D 0
lstat("tty48", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 48), ...}) =
=3D 0
lstat("tty47", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 47), ...}) =
=3D 0
lstat("tty46", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 46), ...}) =
=3D 0
lstat("tty45", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 45), ...}) =
=3D 0
lstat("tty44", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 44), ...}) =
=3D 0
lstat("tty43", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 43), ...}) =
=3D 0
lstat("tty42", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 42), ...}) =
=3D 0
lstat("tty41", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 41), ...}) =
=3D 0
lstat("tty40", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 40), ...}) =
=3D 0
lstat("tty4", {st_mode=3DS_IFCHR|0600, st_rdev=3Dmakedev(4, 4), ...}) =
=3D 0
lstat("tty39", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 39), ...}) =
=3D 0
lstat("tty38", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 38), ...}) =
=3D 0
lstat("tty37", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 37), ...}) =
=3D 0
lstat("tty36", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 36), ...}) =
=3D 0
lstat("tty35", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 35), ...}) =
=3D 0
lstat("tty34", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 34), ...}) =
=3D 0
lstat("tty33", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 33), ...}) =
=3D 0
lstat("tty32", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 32), ...}) =
=3D 0
lstat("tty31", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 31), ...}) =
=3D 0
lstat("tty30", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 30), ...}) =
=3D 0
lstat("tty3", {st_mode=3DS_IFCHR|0600, st_rdev=3Dmakedev(4, 3), ...}) =
=3D 0
lstat("tty29", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 29), ...}) =
=3D 0
lstat("tty28", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 28), ...}) =
=3D 0
lstat("tty27", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 27), ...}) =
=3D 0
lstat("tty26", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 26), ...}) =
=3D 0
lstat("tty25", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 25), ...}) =
=3D 0
lstat("tty24", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 24), ...}) =
=3D 0
lstat("tty23", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 23), ...}) =
=3D 0
lstat("tty22", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 22), ...}) =
=3D 0
lstat("tty21", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 21), ...}) =
=3D 0
lstat("tty20", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 20), ...}) =
=3D 0
lstat("tty2", {st_mode=3DS_IFCHR|0600, st_rdev=3Dmakedev(4, 2), ...}) =
=3D 0
lstat("tty19", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 19), ...}) =
=3D 0
lstat("tty18", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 18), ...}) =
=3D 0
lstat("tty17", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 17), ...}) =
=3D 0
lstat("tty16", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 16), ...}) =
=3D 0
lstat("tty15", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 15), ...}) =
=3D 0
lstat("initctl", {st_mode=3DS_IFIFO|0600, st_size=3D0, ...}) =3D 0
lstat("tty14", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 14), ...}) =
=3D 0
lstat("tty13", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 13), ...}) =
=3D 0
lstat("tty12", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 12), ...}) =
=3D 0
lstat("tty11", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 11), ...}) =
=3D 0
lstat("tty10", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 10), ...}) =
=3D 0
lstat("tty1", {st_mode=3DS_IFCHR|0600, st_rdev=3Dmakedev(4, 1), ...}) =
=3D 0
lstat("tty0", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(4, 0), ...}) =
=3D 0
lstat("tty", {st_mode=3DS_IFCHR|0666, st_rdev=3Dmakedev(5, 0), ...}) =3D =
0
lstat("ptmx", {st_mode=3DS_IFCHR|0666, st_rdev=3Dmakedev(5, 2), ...}) =
=3D 0
lstat("rtc", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(10, 135), ...}) =
=3D 0
lstat("network_throughput", {st_mode=3DS_IFCHR|0660, =
st_rdev=3Dmakedev(10, 61),
...}) =3D 0
lstat("network_latency", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(10, =
62),
...}) =3D 0
lstat("mcelog", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(10, 227), =
...}) =3D 0
lstat("hpet", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(10, 228), ...}) =
=3D 0
lstat("cpu_dma_latency", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(10, =
63),
...}) =3D 0
lstat("agpgart", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(10, 175), =
...}) =3D 0
lstat("zero", {st_mode=3DS_IFCHR|0666, st_rdev=3Dmakedev(1, 5), ...}) =
=3D 0
lstat("urandom", {st_mode=3DS_IFCHR|0666, st_rdev=3Dmakedev(1, 9), ...}) =
=3D 0
lstat("random", {st_mode=3DS_IFCHR|0666, st_rdev=3Dmakedev(1, 8), ...}) =
=3D 0
lstat("port", {st_mode=3DS_IFCHR|0640, st_rdev=3Dmakedev(1, 4), ...}) =
=3D 0
lstat("input", {st_mode=3DS_IFDIR|0755, st_size=3D60, ...}) =3D 0
open("input", O_RDONLY|O_NONBLOCK|O_DIRECTORY|0x80000) =3D 4
fstat(4, {st_mode=3DS_IFDIR|0755, st_size=3D60, ...}) =3D 0
getcwd("/dev", 10)                      =3D 5
chdir("input")                          =3D 0
getdents(4, /* 3 entries */, 4096)      =3D 72
lstat("mice", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(13, 63), ...}) =
=3D 0
getdents(4, /* 0 entries */, 4096)      =3D 0
chdir("/dev")                           =3D 0
close(4)                                =3D 0
lstat("mem", {st_mode=3DS_IFCHR|0640, st_rdev=3Dmakedev(1, 1), ...}) =3D =
0
lstat("kmsg", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(1, 11), ...}) =
=3D 0
lstat("full", {st_mode=3DS_IFCHR|0666, st_rdev=3Dmakedev(1, 7), ...}) =
=3D 0
lstat("fb0", {st_mode=3DS_IFCHR|0660, st_rdev=3Dmakedev(29, 0), ...}) =
=3D 0
lstat("sdc1", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 33), ...}) =
=3D 0
lstat("sdc2", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 34), ...}) =
=3D 0
lstat("sdb1", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 17), ...}) =
=3D 0
lstat("sdb2", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 18), ...}) =
=3D 0
lstat("sdc", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 32), ...}) =
=3D 0
lstat("sda1", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 1), ...}) =
=3D 0
getcwd("/dev", 10)                      =3D 5
chdir("/root")                          =3D 0
close(3)                                =3D 0
stat("/dev/sda1", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 1), =
...}) =3D 0
lstat("/dev", {st_mode=3DS_IFDIR|0755, st_size=3D2580, ...}) =3D 0
lstat("/dev/sda1", {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 1), =
...}) =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda580)         =3D 0
close(3)                                =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda488)  =3D 0
close(3)                                =3D 0
stat("/dev/mapper/hd0,1", 0x7fff75eda530) =3D -1 ENOENT (No such file or
directory)
stat("/boot/grub/boot.img", {st_mode=3DS_IFREG|0644, st_size=3D512, =
...}) =3D 0
stat("/boot/grub/boot.img", {st_mode=3DS_IFREG|0644, st_size=3D512, =
...}) =3D 0
open("/boot/grub/boot.img", O_RDONLY)   =3D 3
fstat(3, {st_mode=3DS_IFREG|0644, st_size=3D512, ...}) =3D 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D
0x7ff16ded5000
lseek(3, 0, SEEK_SET)                   =3D 0
read(3, "\353L\220\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096)
=3D 512
close(3)                                =3D 0
munmap(0x7ff16ded5000, 4096)            =3D 0
stat("/boot/grub/core.img", {st_mode=3DS_IFREG|0644, st_size=3D27980, =
...}) =3D 0
stat("/boot/grub/core.img", {st_mode=3DS_IFREG|0644, st_size=3D27980, =
...}) =3D 0
open("/boot/grub/core.img", O_RDONLY)   =3D 3
fstat(3, {st_mode=3DS_IFREG|0644, st_size=3D27980, ...}) =3D 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D
0x7ff16ded5000
lseek(3, 0, SEEK_SET)                   =3D 0
read(3, "RV\276\33\201\350@\1^\277\364\201f\213-\203}\10\0\17\204"...,
24576) =3D 24576
read(3, "\10\271%\335A\301|\1AI\321\336\4\326\2\275\22\335\336\7"..., =
4096)
=3D 3404
close(3)                                =3D 0
munmap(0x7ff16ded5000, 4096)            =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda468)  =3D 0
close(3)                                =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda468)  =3D 0
close(3)                                =3D 0
sync()                                  =3D 0
sync()                                  =3D 0
open("/dev/sda", O_RDONLY)              =3D 3
fstat(3, {st_mode=3DS_IFBLK|0660, st_rdev=3Dmakedev(8, 0), ...}) =3D 0
ioctl(3, BLKGETSIZE64, 0x7fff75eda438)  =3D 0
close(3)                                =3D 0
open("/dev/sda", O_RDONLY|O_SYNC)       =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 0, SEEK_SET)                   =3D 0
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
512) =3D
512
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
3584) =3D
3584
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda330)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 65024, SEEK_SET)               =3D 65024
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda330)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 7680, SEEK_SET)                =3D 7680
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda330)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 261632, SEEK_SET)              =3D 261632
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda150)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 32256, SEEK_SET)               =3D 32256
read(3, "\377\377\377\377\377\377\377\377\377\377\377\377\377\377"..., =
4096)
=3D 4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda2d0)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 3584, SEEK_SET)                =3D 3584
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda2d0)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 142848, SEEK_SET)              =3D 142848
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda250)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 73216, SEEK_SET)               =3D 73216
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda1b0)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 6444682752, SEEK_SET)          =3D 6444682752
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY)             =3D 3
ioctl(3, 0x301, 0x7fff75eda190)         =3D 0
close(3)                                =3D 0
open("/dev/sda1", O_RDONLY|O_SYNC)      =3D 3
ioctl(3, BLKFLSBUF, 0)                  =3D 0
lseek(3, 523279872, SEEK_SET)           =3D 523279872
read(3, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
4096) =3D
4096
close(3)                                =3D 0

------=_NextPart_000_000D_01C8DDC1.787D66D0--



