Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xv32P-0005lf-Vq
	for mharc-grub-devel@gnu.org; Sun, 30 Nov 2014 06:51:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48242)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1Xv32H-0005kt-Iu
	for grub-devel@gnu.org; Sun, 30 Nov 2014 06:51:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1Xv32B-0001O7-SE
	for grub-devel@gnu.org; Sun, 30 Nov 2014 06:51:29 -0500
Received: from [2001:41c8:1:628a::89] (port=56535
	helo=benson.vm.bytemark.co.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1Xv32B-0001N8-MZ
	for grub-devel@gnu.org; Sun, 30 Nov 2014 06:51:23 -0500
Received: from cpc22-cmbg14-2-0-cust482.5-4.cable.virginm.net ([86.6.25.227]
	helo=dagon.hellion.org.uk) by benson.vm.bytemark.co.uk with esmtpsa
	(TLS1.0:RSA_AES_128_CBC_SHA1:16) (Exim 4.72)
	(envelope-from <ijc@hellion.org.uk>)
	id 1Xv327-0000ku-PX; Sun, 30 Nov 2014 11:51:19 +0000
Message-ID: <1417348279.2372.20.camel@hellion.org.uk>
Subject: Re: [PATCH] grub-install: Include all decompressor modules in pvxen
	core image.
From: Ian Campbell <ijc@hellion.org.uk>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Sun, 30 Nov 2014 11:51:19 +0000
In-Reply-To: <20141130143101.0bb4298e@opensuse.site>
References: <1417163614-22703-1-git-send-email-ijc@hellion.org.uk>
	<20141128200952.31d2c6be@opensuse.site>
	<1417195555.23604.69.camel@hellion.org.uk>
	<20141130143101.0bb4298e@opensuse.site>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.12.7-1 
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:41c8:1:628a::89
Cc: 755256@bugs.debian.org, grub-devel@gnu.org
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
X-List-Received-Date: Sun, 30 Nov 2014 11:51:36 -0000

On Sun, 2014-11-30 at 14:31 +0300, Andrei Borzenkov wrote:
> =D0=92 Fri, 28 Nov 2014 17:25:55 +0000
> Ian Campbell <ijc@hellion.org.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
> > On Fri, 2014-11-28 at 20:09 +0300, Andrei Borzenkov wrote:
> > > =D0=92 Fri, 28 Nov 2014 08:33:34 +0000
> > > Ian Campbell <ijc@hellion.org.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > >=20
> > > > From: Ian Campbell <ijc@debian.org>
> > > >=20
> > > > This avoids needing to update all the native update-grub stanzas to=
 also probe
> > > > for and arrange to load the relevant decompressor, which would be w=
asteful on
> > > > native boots.
> > > >=20
> > >=20
> > > Could you give some more details why you need it?
> >=20
> > In order to boot a Linux kernel under Xen grub needs to extract the ELF
> > file from the bzImage payload, which is compressed.
> >=20
> > The compression algo is a kernel compile time option, gz and xz are the
> > most probably ones today.
> >=20
>=20
> Not directly related but I this comment in Makefile draw my attention:
>=20
> # Note that the bytes added by size_append will make the xz tool think th=
at
> # the file is corrupt. This is expected.
>=20
> We probably never read vmlinuz to the end anyway, but I wonder if it
> could be an issue.

I've no idea. I don't see that comment anywhere in either Linux nor Grub
codebase though. I do know that insmod xzio makes grub capable of
booting the Debian kernel.

> > > > +push_all_decompressor_modules(void)
> > > > +{
> > > > +  grub_install_push_module ("gzio");
> > > > +  grub_install_push_module ("xzio");
> > > > +  grub_install_push_module ("lzopio");
> > > > +}
> > > > +
> > >=20
> > > It is not enough. Some of them need another modules that are autoload=
ed
> > > by normal.
> >=20
> > autoloading should work, I think.
> >=20
>=20
> OK, so you need it post-normal. core.img is really about getting access
> to /boot/grub; anything else can be done from within grub.cfg. If you
> do not want to load other filters unconditionally, just use
>=20
> if [ x$grub_platform =3D xxen ]; then
>   insmod xzio
> fi

I think that could work. Is adding Xen specific stuff to grub.cfg the
preferred way to do this sort of thing then?

> But as far as I understand, CONFIG_KERNEL_XZ is not really dependent on
> Xen; so we may want to either load them for real hardware as well or -
> better - extend grub-file to check for compression method.

On native the bootloader has no reason to decompress the Linux bzImage
payload, the kernel itself can do so. AFAIK decompression is only need
for Xen (and for certain userspace tools like crash and other debuggers,
but they aren't relevant here).

> > But if not -- how can one determine which modules are required and/or
> > arrange for them to be added automatically?

You'd have to peer into the kernel image, use the bzImage header fields
to locate the payload and then do magic number probing to figure out
which compression algorithm is used.

Ian.


