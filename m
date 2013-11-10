Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfPYM-0006JQ-Nn
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 02:35:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57646)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfPYG-0006J2-KD
	for grub-devel@gnu.org; Sun, 10 Nov 2013 02:35:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfPYB-0004eb-KB
	for grub-devel@gnu.org; Sun, 10 Nov 2013 02:35:20 -0500
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:64577)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfPYB-0004eP-6g
	for grub-devel@gnu.org; Sun, 10 Nov 2013 02:35:15 -0500
Received: by mail-lb0-f182.google.com with SMTP id w6so2549498lbh.13
	for <grub-devel@gnu.org>; Sat, 09 Nov 2013 23:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=FO5aQUk77GYUiYourDZiQl07PeD0fKz4lymPwaIFmyE=;
	b=RjraxIqJBuJwzLun+hUZMkVPLNMHcHFyYLany6lk3oxkdC3gSr765j0vsyDiE7RzG2
	QoNvV997XtylvN81VBnnld5XsyxYVqU+vxrlF421hpgMKqAvgkSS37FMBtdgCyab7+jv
	qigMR6h5KtoZOHkfc+8o82I5N/MJCN1I24qiIlgPIgyPUVcBg6ruGDpa2ikjK+Ftg0Qn
	mS7WsXcNaiyukl4FoDgsBWHozypm5vMR04MsvxuIPtCE3Iq/r3prrzR8s/wDzs+ETiJG
	s0R2BlpO+DrAFzGC/D9E35wIv02DXHDGU45MKb73/vXWENxpQpuGgm4NfIXUTLHAwzlL
	/A9g==
X-Received: by 10.152.8.18 with SMTP id n18mr793644laa.24.1384068914107;
	Sat, 09 Nov 2013 23:35:14 -0800 (PST)
Received: from opensuse.site (ppp91-76-174-89.pppoe.mtu-net.ru. [91.76.174.89])
	by mx.google.com with ESMTPSA id f5sm12360169lbr.9.2013.11.09.23.35.13
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 09 Nov 2013 23:35:13 -0800 (PST)
Date: Sun, 10 Nov 2013 11:35:12 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: __stack_chk_fail in regexp is not defined
Message-ID: <20131110113512.1dc916ef@opensuse.site>
In-Reply-To: <20131110093906.08e8c893@opensuse.site>
References: <20131108124231.3fa344de@crass-Ideapad-Z570>
	<527D3373.9020804@gmail.com>
	<20131108144243.79c1af39@crass-Ideapad-Z570>
	<20131109081158.2d933f37@opensuse.site>
	<527E1E64.4010601@gmail.com>
	<20131109230935.47ce1eaf@crass-Ideapad-Z570>
	<20131110093906.08e8c893@opensuse.site>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/UbtpdWr6a5H/bpQyno9L+a2";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::236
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
X-List-Received-Date: Sun, 10 Nov 2013 07:35:25 -0000

--Sig_/UbtpdWr6a5H/bpQyno9L+a2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 10 Nov 2013 09:39:06 +0400
Andrey Borzenkov <arvidjaar@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> =D0=92 Sat, 9 Nov 2013 23:09:35 -0600
> Glenn Washburn <development@efficientek.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>=20
> > On Sat, 09 Nov 2013 12:37:08 +0100
> > Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:
> >=20
> > > On 09.11.2013 05:11, Andrey Borzenkov wrote:
> > > > =D0=92 Fri, 8 Nov 2013 14:42:43 -0600
> > > > Glenn Washburn <development@efficientek.com> =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
> > > >=20
> > > >> On Fri, 08 Nov 2013 19:54:43 +0100
> > > >> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wro=
te:
> > > >>
> > > >>> On 08.11.2013 19:42, Glenn Washburn wrote:
> > > >>>> Now, I'm getting this error while building.  Bug in the awk
> > > >>>> script?
> > > >>>>
> > > >>>> cat syminfo.lst | sort | gawk
> > > >>>> -f ./grub.git/grub-core/genmoddep.awk
> > > >>>>> moddep.lst || (rm -f moddep.lst; exit 1) __stack_chk_fail in
> > > >>>>> regexp is
> > > >>>> not defined
> > > >>>>
> > > >>> What compiler do you use and which additional options did you
> > > >>> pass to it? It inserted this function call. We need either to
> > > >>> provide this function or inhibit compiler from emiting such calls.
> > > >>
> > > >> I'm using gcc 4.7 on Ubuntu from the ubuntu-toolchain-r/test ppa.
> > > >> I do see a reference to __stack_chk_fail at
> > > >> grub-core/efiemu/runtime/efiemu.c:192.  It doesn't look like that
> > > >> file is generated.  Perhaps that function was accidentally added
> > > >> to that file?
> > > >=20
> > > > It comes from using -fstack-protector GCC option. But configure
> > > > should have added -fno-stack-protector in this case.
> > > >=20
> > > > Could you check defaults using
> > > >=20
> > > > /path/to/your/gcc -Q --help=3Dcommon
> > > >=20
> > > > whether it is active by default? Also whether -fno-stack-protector
> > > > was used during compilation?
> > > >=20
> > > You're right.
> > > @Glenn: can you tell us exact version of GRUB (e.g. git commit) and
> > > attach config.log?
> >=20
> > The commit for these logs is 9612ebc00ef5f186e9084b60ceeb1606d34f1d23.
> >=20
> > It looks like stack protector is disabled in gcc and I don't believe
> > that -fno-stack-protector is being used.
> >=20
>=20
> Check for -fstack-protector is broken (always fails).

The problem is this commit:

commit 24f4e57c4684471da088c504dec0380886eece0c
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Thu Nov 7 03:17:37 2013 +0100

        * configure.ac: Prevent cflags leaking to subsequent tests by always
        resetting cflags to target_cflags in target tests.

It removed restoring of CFLAGS causing leakage of temporary CFLAGS into
subsequent tests that do not explicitly reset CFLAGS. This is also broke ef=
iemu tests:

efiemu runtime: No (cannot compile with -m64 -mcmodel=3Dlarge -mno-red-zone=
 -nostdlib)

And reason why all tests fail

gcc ... -march=3Di386 -m32 -mrtd -mregparm=3D3 -falign-jumps=3D1
-falign-loops=3D1 -falign-functions=3D1 -freg-struct-return -mno-mmx -mno-s=
se -mno-sse2 -mno-3dnow -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables=
 -m64 -mcmodel=3Dlarge -mno-red-zone -nostdlib -Wall -W '-I$(top_srcdir)/in=
clude' '-I$(top_builddir)/include' -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_MACHINE=
=3DI386_PC -DGRUB_TARGET_CPU_I386=3D1 conftest.c -S -fstack-protector -o co=
nftest.s
conftest.c:1:0: error: CPU you selected does not support x86-64 instruction=
 set
conftest.c:1:0: error: CPU you selected does not support x86-64 instruction=
 set
conftest.c:1:0: warning: -mregparm is ignored in 64-bit mode [enabled by de=
fault]

CFLAGS need to be preserved and restored around all compiler flag tests; or=
 all tests need to explicitly set them.



--Sig_/UbtpdWr6a5H/bpQyno9L+a2
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlJ/NzAACgkQR6LMutpd94y3TACeJXK1Bnp6jsVumUaKR1WZF9z9
EYYAn08BBLfqYiSm/1q4vq6FAHoG5AXI
=6bVx
-----END PGP SIGNATURE-----

--Sig_/UbtpdWr6a5H/bpQyno9L+a2--

