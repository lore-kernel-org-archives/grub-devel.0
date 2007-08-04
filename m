Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IH9Xi-0007bd-NQ
	for mharc-grub-devel@gnu.org; Fri, 03 Aug 2007 22:39:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IH9Xg-0007bD-Qm
	for grub-devel@gnu.org; Fri, 03 Aug 2007 22:39:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IH9Xb-0007ar-DW
	for grub-devel@gnu.org; Fri, 03 Aug 2007 22:39:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IH9Xb-0007ao-6f
	for grub-devel@gnu.org; Fri, 03 Aug 2007 22:38:55 -0400
Received: from h81172195114.kund.kommunicera.umea.se ([81.172.195.114]
	helo=micha.ume.nu) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <zorry@ume.nu>) id 1IH9XX-0000Zx-J7
	for grub-devel@gnu.org; Fri, 03 Aug 2007 22:38:53 -0400
Received: from localhost (micha.ume.nu [127.0.0.1])
	by micha.ume.nu (Postfix) with ESMTP id C354E14201
	for <grub-devel@gnu.org>; Sat,  4 Aug 2007 04:55:12 +0200 (CEST)
X-Virus-Scanned: amavisd-new at ume.nu
Received: from micha.ume.nu ([127.0.0.1])
	by localhost (micha.ume.nu [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id 3ox4g6vfi-Nn for <grub-devel@gnu.org>;
	Sat,  4 Aug 2007 04:55:06 +0200 (CEST)
Received: from MediaDator (h81172195069.kund.kommunicera.umea.se
	[81.172.195.69]) by micha.ume.nu (Postfix) with ESMTP id C9BCF141E7
	for <grub-devel@gnu.org>; Sat,  4 Aug 2007 04:55:06 +0200 (CEST)
Message-ID: <DD7A36E575F74C108B4B32F1C72325CA@MediaDator>
From: "Magnus Granberg" <zorry@ume.nu>
To: <grub-devel@gnu.org>
Date: Sat, 4 Aug 2007 04:37:03 +0200
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_000C_01C7D651.1AE4B640"
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6000.16480
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6000.16480
X-Detected-Kernel: Genre and OS details not recognized.
Subject: grub-setup Segmentation fault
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
X-List-Received-Date: Sat, 04 Aug 2007 02:39:01 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_000C_01C7D651.1AE4B640
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit

Hi
I'am geting segmentation fault wen i try to run 
grub-setup --directory=/boot/grub --device-map=/boot/grub/device.map 
/dev/md0
on a Raid5 -> Lvm setup.
Grub with the latest cvs on a gentoo 2007.0 amd64 multilib system.
Raid5 setup 3x250Gb
mdadm -D /dev/md0
/dev/md0:
        Version : 01.00.03
  Creation Time : Thu Aug  2 16:35:06 2007
     Raid Level : raid5
     Array Size : 19534848 (18.63 GiB 20.00 GB)
  Used Dev Size : 19534848 (9.31 GiB 10.00 GB)
   Raid Devices : 3
  Total Devices : 3
Preferred Minor : 0
    Persistence : Superblock is persistent

    Update Time : Sat Aug  4 04:11:19 2007
          State : clean
 Active Devices : 3
Working Devices : 3
 Failed Devices : 0
  Spare Devices : 0

         Layout : left-symmetric
     Chunk Size : 64K

           Name : 0
           UUID : 32287a37:5051c044:750bc197:0802540a
         Events : 2

    Number   Major   Minor   RaidDevice State
       0       8        1        0      active sync   /dev/sda1
       1       8       17        1      active sync   /dev/sdb1
       3       8       33        2      active sync   /dev/sdc1
Device.map
livecd ~ # cat /boot/grub/device.map
(hd0)   /dev/md0
(hd1)   /dev/md0
(hd2)   /dev/md0
(hd3)   /dev/sdd

livecd ~ # gdb --args 
grub-setup --directory=/boot/grub --device-map=/boot/grub/device.map 
/dev/md0
GNU gdb 6.6
Copyright (C) 2006 Free Software Foundation, Inc.
GDB is free software, covered by the GNU General Public License, and you are
welcome to change it and/or distribute copies of it under certain 
conditions.
Type "show copying" to see the conditions.
There is absolutely no warranty for GDB.  Type "show warranty" for details.
This GDB was configured as "x86_64-pc-linux-gnu"...
Using host libthread_db library "/lib/libthread_db.so.1".
(gdb) run
Starting program: 
/sbin/grub-setup --directory=/boot/grub --device-map=/boot/grub/device.map 
/dev/md0

Program received signal SIGSEGV, Segmentation fault.
grub_device_open (name=0x0) at kern/device.c:38
38            if (*name == '\0')
(gdb) bt
#0  grub_device_open (name=0x0) at kern/device.c:38
#1  0x08049385 in setup (prefix=0x80670b0 "(md0)(vg-boot)/grub", 
dir=0x8067008 "/boot/grub",
    boot_file=<value optimized out>, core_file=0x805cb2a "core.img", 
root=0x8067050 "vg-boot", dest=0x0, must_embed=1)
    at util/i386/pc/grub-setup.c:223
#2  0x0804a0bc in main (argc=Cannot access memory at address 0xb
) at util/i386/pc/grub-setup.c:733
(gdb)

for trace lock in the logfile

/Magnus

------=_NextPart_000_000C_01C7D651.1AE4B640
Content-Type: application/octet-stream;
	name="strace grub-setup.log"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="strace grub-setup.log"

livecd ~ # cat /root/grub-setup.log
execve("/sbin/grub-setup", ["grub-setup", "--directory=3D/boot/grub", =
"--device-map=3D/boot/grub/device.m"..., "/dev/md0"], [/  * 38 vars */]) =
=3D 0
brk(0)                                  =3D 0x8067000
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, =
0) =3D 0xfffffffff7f9e000
access("/etc/ld.so.preload", R_OK)      =3D -1 ENOENT (No such file or =
directory)
open("/etc/ld.so.cache", O_RDONLY)      =3D 3
fstat64(0x3, 0xffc72ffc)                =3D 0
mmap2(NULL, 16837, PROT_READ, MAP_PRIVATE, 3, 0) =3D 0xfffffffff7f99000
close(3)                                =3D 0
open("/lib32/libc.so.6", O_RDONLY)      =3D 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\200Y\1"..., =
512) =3D 512
fstat64(0x3, 0xffc7307c)                =3D 0
mmap2(NULL, 1201596, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, =
0) =3D 0xfffffffff7e73000
mmap2(0xf7f93000, 12288, PROT_READ|PROT_WRITE, =
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x120) =3D 0xfffffffff7f93000
mmap2(0xf7f96000, 9660, PROT_READ|PROT_WRITE, =
MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) =3D 0xfffffffff7f96000
close(3)                                =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, =
0) =3D 0xfffffffff7e72000
set_thread_area(0xffc7355c)             =3D 0
mprotect(0xf7f93000, 8192, PROT_READ)   =3D 0
mprotect(0xf7fb9000, 4096, PROT_READ)   =3D 0
munmap(0xf7f99000, 16837)               =3D 0
brk(0)                                  =3D 0x8067000
brk(0x8088000)                          =3D 0x8088000
open("/boot/grub/device.map", O_RDONLY|O_LARGEFILE) =3D 3
fstat64(0x3, 0xffc732d8)                =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, =
0x1000) =3D 0xfffffffff7f9d000
read(3, "(hd0)\t/dev/md0\n(hd1)\t/dev/md0\n(h"..., 1024) =3D 61
lstat64(0x80671a0, 0xffc733bc)          =3D 0
lstat64(0x80671a0, 0xffc733bc)          =3D 0
readlink("/dev/md0", "md/0", 4096)      =3D 4
lstat64(0x80671a0, 0xffc733bc)          =3D 0
lstat64(0x80671a0, 0xffc733bc)          =3D 0
lstat64(0x80681a8, 0xffc733bc)          =3D 0
lstat64(0x80681a8, 0xffc733bc)          =3D 0
readlink("/dev/md0", "md/0", 4096)      =3D 4
lstat64(0x80681a8, 0xffc733bc)          =3D 0
lstat64(0x80681a8, 0xffc733bc)          =3D 0
lstat64(0x80691b0, 0xffc733bc)          =3D 0
lstat64(0x80691b0, 0xffc733bc)          =3D 0
readlink("/dev/md0", "md/0", 4096)      =3D 4
lstat64(0x80691b0, 0xffc733bc)          =3D 0
lstat64(0x80691b0, 0xffc733bc)          =3D 0
lstat64(0x806a1b8, 0xffc733bc)          =3D 0
lstat64(0x806a1b8, 0xffc733bc)          =3D 0
read(3, "", 1024)                       =3D 0
close(3)                                =3D 0
munmap(0xf7f9d000, 4096)                =3D 0
getcwd("/root", 10)                     =3D 6
chdir("/boot/grub")                     =3D 0
getcwd(0x8067060, 10)                   =3D -1 ERANGE (Numerical result =
out of range)
getcwd("/boot/grub", 20)                =3D 11
stat64(0x805d964, 0xffc73730)           =3D 0
chdir("..")                             =3D 0
stat64(0x805d964, 0xffc73730)           =3D 0
getcwd("/boot", 10)                     =3D 6
chdir("..")                             =3D 0
stat64(0x805d964, 0xffc73730)           =3D 0
chdir("/root")                          =3D 0
stat64(0x8067008, 0xffc73790)           =3D 0
open("/dev/mapper", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY) =3D 3
fstat64(0x3, 0xffc736dc)                =3D 0
fcntl64(3, F_SETFD, FD_CLOEXEC)         =3D 0
getcwd("/root", 10)                     =3D 6
chdir("/dev/mapper")                    =3D 0
getdents(3, /* 1 entries */, 4096)      =3D 244
lstat64(0x806b207, 0xffc736e0)          =3D 0
lstat64(0x806b21f, 0xffc736e0)          =3D 0
lstat64(0x806b233, 0xffc736e0)          =3D 0
lstat64(0x806b24b, 0xffc736e0)          =3D 0
lstat64(0x806b263, 0xffc736e0)          =3D 0
lstat64(0x806b277, 0xffc736e0)          =3D 0
lstat64(0x806b28b, 0xffc736e0)          =3D 0
lstat64(0x806b29f, 0xffc736e0)          =3D 0
lstat64(0x806b2b3, 0xffc736e0)          =3D 0
getcwd(0x8067060, 10)                   =3D -1 ERANGE (Numerical result =
out of range)
getcwd("/dev/mapper", 20)               =3D 12
chdir("/root")                          =3D 0
close(3)                                =3D 0
stat64(0x8067060, 0xffc73790)           =3D 0
open("/dev/md0", O_RDONLY)              =3D 3
ioctl(3, 0x800c0910, 0xffc73860)        =3D 0
ioctl(3, 0x80480911, 0xffc73804)        =3D 0
ioctl(3, 0x80140912, 0xffc7384c)        =3D 0
ioctl(3, 0x80140912, 0xffc7384c)        =3D 0
ioctl(3, 0x80140912, 0xffc7384c)        =3D 0
stat64(0x80670e0, 0xffc737f0)           =3D 0
lstat64(0x806b1c0, 0xffc7375c)          =3D 0
lstat64(0x806b1c0, 0xffc7375c)          =3D 0
stat64(0x805cdc0, 0xffc73768)           =3D -1 ENOENT (No such file or =
directory)
stat64(0x8067078, 0xffc73754)           =3D 0
stat64(0x8067078, 0xffc73724)           =3D 0
open("/boot/grub/boot.img", O_RDONLY|O_LARGEFILE) =3D 4
fstat64(0x4, 0xffc735d8)                =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, =
0x1000) =3D 0xfffffffff7f9d000
_llseek(4, 0, [0], SEEK_SET)            =3D 0
read(4, "\353K\220\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., =
1024) =3D 512
close(4)                                =3D 0
munmap(0xf7f9d000, 4096)                =3D 0
stat64(0x8067110, 0xffc73754)           =3D 0
stat64(0x8067110, 0xffc73724)           =3D 0
open("/boot/grub/core.img", O_RDONLY|O_LARGEFILE) =3D 4
fstat64(0x4, 0xffc735d8)                =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, =
0x1000) =3D 0xfffffffff7f9d000
_llseek(4, 0, [0], SEEK_SET)            =3D 0
read(4, "RV\276\33\201\350@\1^\277\364\201f\213-\203}\10\0\17\204"..., =
30720) =3D 30720
read(4, "\335\2n|\1!i \310%Mk\316|\2A*A%\16kJ\1\275\1\233%\r9\277"..., =
1024) =3D 949
close(4)                                =3D 0
munmap(0xf7f9d000, 4096)                =3D 0
--- SIGSEGV (Segmentation fault) @ 0 (0) ---
+++ killed by SIGSEGV +++
livecd ~ #
------=_NextPart_000_000C_01C7D651.1AE4B640--



