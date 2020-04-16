Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP4Bj-0000Cr-IE
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 09:04:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58826)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jP4Bg-00009Y-DG
 for grub-devel@gnu.org; Thu, 16 Apr 2020 09:04:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <hun@n-dimensional.de>) id 1jP4Be-0004UH-CT
 for grub-devel@gnu.org; Thu, 16 Apr 2020 09:04:12 -0400
Received: from relay01.mx.bawue.net ([193.7.176.67]:43962 helo=smtp.bawue.net)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <hun@n-dimensional.de>)
 id 1jP4Be-0004Tq-3B
 for grub-devel@gnu.org; Thu, 16 Apr 2020 09:04:10 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id 1ABA620485;
 Thu, 16 Apr 2020 15:04:05 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>
Subject: [PATCH] docs: Fix numerous minor mistakes in grub.info
Date: Thu, 16 Apr 2020 15:03:44 +0200
Message-Id: <20200416130344.182637-2-hun@n-dimensional.de>
X-Mailer: git-send-email 2.25.2
In-Reply-To: <20200416130344.182637-1-hun@n-dimensional.de>
References: <20200416130344.182637-1-hun@n-dimensional.de>
MIME-Version: 1.0
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (23A484EE) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 193.7.176.67
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Apr 2020 13:04:14 -0000

Fix minor mistakes like spelling errors, missing articles
like 'a' and 'the', wrong word order, unnecessary trailing
spaces, missing periods, and similar things.

This patch does not change the intended meaning of the text
and only touches about the first 1300 of about 7000 lines
in docs/grub.texi.

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
---
 docs/grub.texi | 66 +++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 8e6f9acec..409619fb2 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -376,10 +376,10 @@ Can decompress files which were compressed by @comm=
and{gzip} or
 is CRC64 so one should use --check=3Dcrc32 option). LZMA BCJ filters are
 supported.}. This function is both automatic and transparent to the user
 (i.e. all functions operate upon the uncompressed contents of the specif=
ied
-files). This greatly reduces a file size and loading time, a
+files). This greatly reduces file size and loading time, a
 particularly great benefit for floppies.@footnote{There are a few
 pathological cases where loading a very badly organized ELF kernel might
-take longer, but in practice this never happen.}
+take longer, but in practice this never happens.}
=20
 It is conceivable that some kernel modules should be loaded in a
 compressed state, so a different module-loading command can be specified
@@ -539,7 +539,7 @@ This specifies the file named @samp{vmlinuz}, found o=
n the first
 partition of the first hard disk drive. Note that the argument
 completion works with file names, too.
=20
-That was easy, admit it. Now read the next chapter, to find out how to
+That was easy, admit it. Now read the next chapter to find out how to
 actually install GRUB on your drive.
=20
 @node OS-specific notes about grub tools
@@ -827,7 +827,7 @@ The partition table format traditionally used on PC B=
IOS platforms is called
 the Master Boot Record (MBR) format; this is the format that allows up t=
o
 four primary partitions and additional logical partitions.  With this
 partition table format, there are two ways to install GRUB: it can be
-embedded in the area between the MBR and the first partition (called by
+embedded in the area between the MBR and the first partition (known by
 various names, such as the "boot track", "MBR gap", or "embedding area",=
 and
 which is usually at least 31 KiB), or the core image can be installed in=
 a
 file system and a list of the blocks that make it up can be stored in th=
e
@@ -904,7 +904,7 @@ magic.
=20
 GRUB has two distinct boot methods. One of the two is to load an
 operating system directly, and the other is to chain-load another boot
-loader which then will load an operating system actually. Generally
+loader which then will actually load an operating system. Generally
 speaking, the former is more desirable, because you don't need to
 install or maintain other boot loaders and GRUB is flexible enough to
 load an operating system from an arbitrary disk/partition. However,
@@ -934,7 +934,7 @@ Run the command @command{boot} (@pxref{boot}).
 @end enumerate
=20
 However, DOS and Windows have some deficiencies, so you might have to
-use more complicated instructions. @xref{DOS/Windows}, for more
+use more complicated instructions. @xref{DOS/Windows} for more
 information.
=20
=20
@@ -980,17 +980,17 @@ by commands @command{kfreebsd_module}, @command{kne=
tbsd_module_elf},
 @command{multiboot2_module} or @command{xnu_ramdisk}
 depending on the loader. Note that for knetbsd the image must be put
 inside miniroot.kmod and the whole miniroot.kmod has to be loaded. In
-kopenbsd payload this is disabled by default. Aditionally behaviour of
-initial ramdisk depends on command line options. Several distributors pr=
ovide
+kopenbsd payload, this is disabled by default. Additionally, the behavio=
ur of
+initial ramdisks depends on command line options. Several distributors p=
rovide
 the image for this purpose or it's integrated in their standard ramdisk =
and
 activated by special option. Consult your kernel and distribution manual=
 for
 more details. Other loaders like appleloader, chainloader (BIOS, EFI, co=
reboot),
 freedos, ntldr and plan9 provide no possibility of loading initial ramdi=
sk and
-as far as author is aware the payloads in question don't support either =
initial
-ramdisk or discovering loopback boot in other way and as such not bootab=
le this
-way. Please consider alternative boot methods like copying all files
-from the image to actual partition. Consult your OS documentation for
-more details
+as far as author is aware, the payloads in question don't support either=
 initial
+ramdisk or discovering loopback boot in another way and as such are not =
bootable
+in this way. Please consider alternative boot methods like copying all f=
iles
+from the image to the actual partition. Consult your OS documentation fo=
r
+more details.
=20
 @node LVM cache booting
 @section Booting from LVM cache logical volume
@@ -1002,20 +1002,20 @@ performance of the original volume can be improve=
d by storing the frequently
 used data on the cache pool to utilize the greater performance of faster
 device.
=20
-GRUB boots from LVM cache logical volume merely by reading it's original
+GRUB boots from LVM cache logical volume merely by reading its original
 logical volume so that dirty data in cache pool volume is disregarded. T=
his is
 not a problem for "writethrough" cache mode as it ensures that any data =
written
 will be stored both on the cache and the origin LV. For the other cache =
mode
 "writeback", which delays writing from the cache pool back to the origin=
 LV to
 boost performance, GRUB may fail to boot in the wake of accidental power=
 outage
-due to it's inability to assemble the cache device for reading the requi=
red
+due to its inability to assemble the cache device for reading the requir=
ed
 dirty data left behind. The situation will be improved after adding full
 support to the LVM cache logical volume in the future.
=20
 @node OS-specific notes
 @section Some caveats on OS-specific issues
=20
-Here, we describe some caveats on several operating systems.
+Here we describe some caveats on several operating systems.
=20
 @menu
 * GNU/Hurd::
@@ -1038,7 +1038,7 @@ Set GRUB's root device to the same drive as GNU/Hur=
d's.  The command
 @code{search --set=3Droot --file /boot/gnumach.gz} or similar may help y=
ou
 (@pxref{search}).
=20
-@item=20
+@item
 Load the kernel and the modules, like this:
=20
 @example
@@ -1063,7 +1063,7 @@ Finally, run the command @command{boot} (@pxref{boo=
t}).
 @subsection GNU/Linux
=20
 It is relatively easy to boot GNU/Linux from GRUB, because it somewhat
-resembles to boot a Multiboot-compliant OS.
+resembles booting a Multiboot-compliant OS.
=20
 @enumerate
 @item
@@ -1088,13 +1088,13 @@ grub> @kbd{linux /vmlinuz root=3D/dev/sda1 acpi=3D=
off}
 See the documentation in the Linux source tree for complete information =
on
 the available options.
=20
-With @command{linux} GRUB uses 32-bit protocol. Some BIOS services like =
APM
-or EDD aren't available with this protocol. In this case you need to use
-@command{linux16}
+With @command{linux}, GRUB uses 32-bit protocol. Some BIOS services like=
 APM
+or EDD aren't available with this protocol. In this case, you need to us=
e
+@command{linux16}.
=20
 @example
 grub> @kbd{linux16 /vmlinuz root=3D/dev/sda1 acpi=3Doff}
-@end example=20
+@end example
=20
 @item
 If you use an initrd, execute the command @command{initrd} (@pxref{initr=
d})
@@ -1104,7 +1104,7 @@ after @command{linux}:
 grub> @kbd{initrd /initrd}
 @end example
=20
-If you used @command{linux16} you need to use @command{initrd16}:
+If you have used @command{linux16}, you need to use @command{initrd16}:
=20
 @example
 grub> @kbd{initrd16 /initrd}
@@ -1118,7 +1118,7 @@ Finally, run the command @command{boot} (@pxref{boo=
t}).
 option to the kernel to let it use less than actual memory size, you
 will also have to specify the same memory size to GRUB. To let GRUB know
 the size, run the command @command{uppermem} @emph{before} loading the
-kernel. @xref{uppermem}, for more information.
+kernel. @xref{uppermem} for more information.
=20
=20
 @node NetBSD
@@ -1188,8 +1188,8 @@ the problems, GRUB provides you with two helper fun=
ctions.
=20
 If you have installed DOS (or Windows) on a non-first hard disk, you
 have to use the disk swapping technique, because that OS cannot boot
-from any disks but the first one. The workaround used in GRUB is the
-command @command{drivemap} (@pxref{drivemap}), like this:
+from any disk but the first one. The workaround in GRUB is the
+command @command{drivemap} (@pxref{drivemap}), used like this:
=20
 @example
 drivemap -s (hd0) (hd1)
@@ -1205,7 +1205,7 @@ disks, this probably won't work.
 Another problem arises if you installed more than one set of DOS/Windows
 onto one disk, because they could be confused if there are more than one
 primary partitions for DOS/Windows. Certainly you should avoid doing
-this, but there is a solution if you do want to do so. Use the partition
+this, but there is a solution if you do want to do so: Use the partition
 hiding/unhiding technique.
=20
 If GRUB @dfn{hides} a DOS (or Windows) partition (@pxref{parttool}), DOS=
 (or
@@ -1236,7 +1236,7 @@ need to write the whole thing by hand.
=20
 @menu
 * Simple configuration::            Recommended for most users
-* Root Identifcation Heuristics::   Summary on how the root file system =
is identified.
+* Root Identification Heuristics::  Summary on how the root file system =
is identified.
 * Shell-like scripting::            For power users and developers
 * Multi-boot manual config::        For non-standard multi-OS scenarios
 * Embedded configuration::          Embedding a configuration file into =
GRUB
@@ -1297,7 +1297,7 @@ GRUB_DEFAULT=3Dexample-gnu-linux
=20
 Previously it was documented the way to use entry title. While this stil=
l
 works it's not recommended since titles often contain unstable device na=
mes
-and may be translated
+and may be translated.
=20
 If you set this to @samp{saved}, then the default menu entry will be tha=
t
 saved by @samp{GRUB_SAVEDEFAULT} or @command{grub-set-default}.  This re=
lies on
@@ -1598,8 +1598,8 @@ edit the scripts in @file{/etc/grub.d} directly.
 menu entries; simply type the menu entries you want to add at the end of
 that file, making sure to leave at least the first two lines intact.
=20
-@node Root Identifcation Heuristics
-@section Root Identifcation Heuristics
+@node Root Identification Heuristics
+@section Root Identification Heuristics
 If the target operating system uses the Linux kernel, @command{grub-mkco=
nfig}
 attempts to identify the root file system via a heuristic algoirthm.  Th=
is
 algorithm selects the identification method of the root file system by
@@ -4736,7 +4736,7 @@ Known affected systems: old Solaris, SkyOS.
 --quirk-modules-after-kernel is needed for kernels which load at relativ=
ely
 high address e.g. 16MiB mark and can't cope with modules stuffed between
 1MiB mark and beginning of the kernel.
-Known afftected systems: VMWare.
+Known affected systems: VMWare.
 @end deffn
=20
 @node nativedisk
@@ -6151,7 +6151,7 @@ Advanced operations for power users:
 @item x86: iorw (direct access to I/O ports)
 @end itemize
=20
-Miscelaneous:
+Miscellaneous:
 @itemize
 @item cmos (x86-*, ieee1275, mips-qemu_mips, mips-loongson): cmostest
     (used on some laptops to check for special power-on key), cmosclean
--=20
2.25.2


