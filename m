Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2D0g-0004X3-Mn
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 05:45:50 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58106)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h2D0e-0004VE-Ju
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:45:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h2D0d-00058H-JC
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:45:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52985)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h2D0d-0004zJ-6H
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:45:47 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57570 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1774252AbfCHKpo convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Fri, 8 Mar 2019 11:45:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 8 Mar 2019 11:45:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Makefile: Allow to set file systems modules for
	default_payload.elf
Message-ID: <20190308104541.5houzmncwikyx5c2@tomti.i.net-space.pl>
References: <c324b5cc-3bf0-21a5-c085-23cb8023708c@molgen.mpg.de>
	<20190307193703.c654detlaccqxfyv@tomti.i.net-space.pl>
	<57b13085-375d-aa6d-e008-7dacdb91c6a5@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <57b13085-375d-aa6d-e008-7dacdb91c6a5@molgen.mpg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 08 Mar 2019 10:45:49 -0000

On Fri, Mar 08, 2019 at 02:34:55AM +0100, Paul Menzel wrote:
> Dear Daniel,
>
> On 07.03.19 20:37, Daniel Kiper wrote:
> > On Thu, Mar 07, 2019 at 12:16:06PM +0100, Paul Menzel wrote:
> > > Date: Wed Mar 6 08:14:28 2019 +0100
> > >
> > > By default all file system modules are added to the GRUB coreboot
> > > payload `default_payload.elf`. This makes the image quite big,
> > > especially as often not all modules are needed.
> > >
> > > Introduce the variable `FS_PAYLOAD_MODULES`, which can be used to
> > > explicitly set file systems modules to be added.
> > >
> > >      $ make default_payload.elf
> > >      test -f default_payload.elf && rm default_payload.elf || tru=
e
> > >      pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-m=
kimage -O i386-coreboot -o default_payload.elf --modules=3D'ahci pata e=
hci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_g=
pt usbserial_usbdebug cbfs' --install-modules=3D'ls linux search config=
file normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hex=
dump pcidump regexp setpci lsacpi chain test serial multiboot cbmemc li=
nux16 gzio echo help syslinuxcfg xnu affs afs bfs btrfs cbfs cpio cpio_=
be exfat ext2 f2fs fat hfs hfsplus iso9660 jfs minix minix2 minix2_be m=
inix3 minix3_be minix_be newc nilfs2 ntfs odc procfs reiserfs romfs sfs=
 squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs password_pbkdf2 ' --fonts=3D=
 --themes=3D --locales=3D -d grub-core/ /boot/grub/grub.cfg=3D./coreboo=
t.cfg
> > >      $ ls -l default_payload.elf
> > >      -rw-rw---- 1 joey joey 1199568 Mar  6 13:58 default_payload.=
elf
> > >
> > >      $ make default_payload.elf FS_PAYLOAD_MODULES=3D"" # ext2 al=
ready in `--modules`
> > >      test -f default_payload.elf && rm default_payload.elf || tru=
e
> > >      pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-m=
kimage -O i386-coreboot -o default_payload.elf --modules=3D'ahci pata e=
hci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_g=
pt usbserial_usbdebug cbfs' --install-modules=3D'ls linux search config=
file normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hex=
dump pcidump regexp setpci lsacpi chain test serial multiboot cbmemc li=
nux16 gzio echo help syslinuxcfg xnu  password_pbkdf2 ' --fonts=3D --th=
emes=3D --locales=3D -d grub-core/ /boot/grub/grub.cfg=3D./coreboot.cfg
> > >      $ ls -l default_payload.elf
> > >      -rw-rw---- 1 joey joey 832976 Mar  7 12:13 default_payload.e=
lf
> > >
> > > So, the resulting payload size is around 370 kB smaller. (Adding =
it to
> > > the CBFS, it will be compressed, so the effective size difference=
 will
> > > be smaller.)
> > >
> > > Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> > > ---
> > >   Makefile.am | 3 ++-
> > >   1 file changed, 2 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/Makefile.am b/Makefile.am
> > > index 94296a37e..1f4bb9b8c 100644
> > > --- a/Makefile.am
> > > +++ b/Makefile.am
> > > @@ -422,9 +422,10 @@ BOOTCHECK_TIMEOUT=3D180
> > >   bootcheck: $(BOOTCHECKS)
> > >
> > >   if COND_i386_coreboot
> > > +FS_PAYLOAD_MODULES ?=3D $(shell cat grub-core/fs.lst)
> > >   default_payload.elf: grub-mkstandalone grub-mkimage FORCE
> > >   	test -f $@ && rm $@ || true
> > > -	pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkim=
age -O i386-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci usb_ke=
yboard usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebu=
g cbfs' --install-modules=3D'ls linux search configfile normal cbtime c=
bls memrw iorw minicmd lsmmap lspci halt reboot hexdump pcidump regexp =
setpci lsacpi chain test serial multiboot cbmemc linux16 gzio echo help=
 syslinuxcfg xnu $(shell cat grub-core/fs.lst) password_pbkdf2 $(EXTRA_=
PAYLOAD_MODULES)' --fonts=3D --themes=3D --locales=3D -d grub-core/ /bo=
ot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg
> >
> > If you do that why not go further and drop...
> >
> > > +	pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkim=
age
> > > -O i386-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci
> > > usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt
> >
> > ... ext2, fat...
>
> They are added to the =E2=80=9Ccore image=E2=80=9D, so that one has a=
 chance to load modules
> or other files like payloads from these common file systems. I suppos=
e, it=E2=80=99s
> safer to have these included by default.
>
> > > usbserial_usbdebug cbfs' --install-modules=3D'ls linux search con=
figfile
> >
> > ... and cbfs from here? Does anything depend on these filesystems?
>
> Yes, at least the configuration file `etc/grub.cfg` is stored in CBFS=
=2E The
> file is read by the GRUB payload by default. So the module *cbfs* is
> essential for the GRUB payload.

OK, then Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

