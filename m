Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vm1gF-00037R-PT
	for mharc-grub-devel@gnu.org; Thu, 28 Nov 2013 08:30:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46703)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vm1g8-00036T-Fv
	for grub-devel@gnu.org; Thu, 28 Nov 2013 08:30:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vm1g3-0004P3-Co
	for grub-devel@gnu.org; Thu, 28 Nov 2013 08:30:48 -0500
Received: from mail-lb0-x230.google.com ([2a00:1450:4010:c04::230]:44381)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vm1g2-0004Ow-T2
	for grub-devel@gnu.org; Thu, 28 Nov 2013 08:30:43 -0500
Received: by mail-lb0-f176.google.com with SMTP id x18so6213920lbi.35
	for <grub-devel@gnu.org>; Thu, 28 Nov 2013 05:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=kvlUc9OOVxmA8DELmix6XZFixv8uxO9UF5wfjvlfjnc=;
	b=GnMFTm/Qv/5A9zEnyjkFonHMPSFxtphNN6sdtvITyMl/E+Ksr3vVP9dis8zqR/MK10
	Z5KwDGPdKl0IVs+p2URHH3nBSPPv7tC6NRa85GvbnJzEEUDUctLj+qTP0oSU28RFxIBp
	4F12ZjzPqQuqWKhF7aMGTAwBgRA50YmBf4sfynb5K3v56OA1SoDv2NJeDslnPduNha6r
	K+LwMDyJUzEgfKUf5WwuWISkkRGQseqNEulu0qpCGOzQsTiWet+Gp0mrZz6q2V4lemSZ
	ltDPiANI9qowu2Dx9fWIWx5Xhon+c8Y39nx7g+5AxfnbijkXnxWKtk3HmeUPTxcL8va8
	kJUQ==
X-Received: by 10.152.44.202 with SMTP id g10mr33235059lam.16.1385645441809;
	Thu, 28 Nov 2013 05:30:41 -0800 (PST)
Received: from opensuse.site (ppp91-76-170-113.pppoe.mtu-net.ru.
	[91.76.170.113]) by mx.google.com with ESMTPSA id
	c15sm11835509lbq.11.2013.11.28.05.30.40 for <grub-devel@gnu.org>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 28 Nov 2013 05:30:41 -0800 (PST)
Date: Thu, 28 Nov 2013 17:30:40 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Ignore symlink traversal failures in grub-mount readdir
Message-ID: <20131128173040.6cd25e87@opensuse.site>
In-Reply-To: <513C8441.60106@gmail.com>
References: <20121012160954.GH17188@riva.dynamic.greenend.org.uk>
	<20130309204726.5e70c448@opensuse.site> <513C8441.60106@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/crXS0lYN4jAVDcqipJ3k4Da";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::230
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
X-List-Received-Date: Thu, 28 Nov 2013 13:30:53 -0000

--Sig_/crXS0lYN4jAVDcqipJ3k4Da
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 10 Mar 2013 14:01:53 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 09.03.2013 17:47, Andrey Borzenkov wrote:
>=20
> > =D0=92 Fri, 12 Oct 2012 17:09:54 +0100
> > Colin Watson <cjwatson@ubuntu.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >=20
> >> This is very much a temporary hack, so I'm sending it here for
> >> discussion rather than just committing it even though it's quite simpl=
e.
> >>
> >> r3036.1.15 introduced support for filling in the attributes of files in
> >> fuse_readdir.  However, symlinks to directories are passed to call_fill
> >> with info.dir unset; call_fill will then try to open them with
> >> grub_file_open, and get GRUB_ERR_BAD_FILE_TYPE because it's ultimately=
 a
> >> directory not a regular file.  It then causes the whole readdir call to
> >> fail.  The net effect is that if you, for example, have a symlink
> >> anywhere in the top level of a filesystem, then the entire filesystem
> >> appears empty in grub-mount.  This is the root cause of
> >> https://bugs.launchpad.net/bugs/1051306.
> >>
> >> I think that the proper solution is to pass the full
> >> grub_fshelp_filetype to dirhook functions, which would permit
> >> implementing true symlink support in grub-mount.  That would be a fair=
ly
> >> large change that I don't have time for at the moment.  As a stopgap, I
> >> suggest that we ignore errors from individual grub_file_open calls
> >> during fuse_readdir.  How does this patch look?
> >>
> >=20
> > The only reason to call grub_file_open() is to fetch file size, and file
> > size is already available when hooks are called. So what about patch
> > below? It fixes problem for me, and it trivial enough. This allows
> > directory listing to work again. I can extend it with info.is_link to
> > return proper filetype to FUSE, but implementing full support needs
> > adding readlink that is a separate topic.
> >=20
> > I tested it with ext4 and cpio and it works. Testing on more systems
> > (in particular, NTFS, which is the only one with non-trivial change) is
> > appreciated.
> >=20
>=20
> Some time ago I made a similar patch but for another motivation: current
> code is way too inefficient for large directories as you have to rescan
> directory for every file. The problem with this patch is 10 bytes
> increase of core.img. This may be acceptable given this problem (it
> happens in ls on runtime as well) and inefficency of scanning.
>=20

Any thoughts on it? I'm fine with either approach; there was some
reduction of core size in the meantime so may be slight increase is
acceptable?

--Sig_/crXS0lYN4jAVDcqipJ3k4Da
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlKXRYAACgkQR6LMutpd94z7qgCgyy5zfUHI3/ZuxwgdaKPcNV0h
MtYAoJZipBhqb4C4YJ08BYbLlvF4emDg
=wWrN
-----END PGP SIGNATURE-----

--Sig_/crXS0lYN4jAVDcqipJ3k4Da--

