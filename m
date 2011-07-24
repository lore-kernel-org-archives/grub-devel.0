Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QkyCw-0002ct-34
	for mharc-grub-devel@gnu.org; Sun, 24 Jul 2011 08:54:58 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1QkyCt-0002bb-Jq
	for grub-devel@gnu.org; Sun, 24 Jul 2011 08:54:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1QkyCs-0005FA-3e
	for grub-devel@gnu.org; Sun, 24 Jul 2011 08:54:55 -0400
Received: from mailout-de.gmx.net ([213.165.64.23]:54232)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1QkyCr-0005F2-OR
	for grub-devel@gnu.org; Sun, 24 Jul 2011 08:54:54 -0400
Received: (qmail invoked by alias); 24 Jul 2011 12:54:50 -0000
Received: from g225042253.adsl.alicedsl.de (EHLO snail.gmx.de) [92.225.42.253]
	by mail.gmx.net (mp007) with SMTP; 24 Jul 2011 14:54:50 +0200
X-Authenticated: #4121607
X-Provags-ID: V01U2FsdGVkX18cw9YZQeAcF3BgLKLyfsd/FdFFMB/azBHaciZucZ
	WKrQFbqOeCDA9s
From: David Kuehling <dvdkhlng@gmx.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Using grub on fuloong 6004
References: <87sjpxuu9j.fsf@snail.Pool> <4E2AB7C1.5070305@gmail.com>
	<87oc0luope.fsf@snail.Pool> <4E2AF535.6090500@gmail.com>
	<87fwlwx827.fsf@snail.Pool> <4E2C03CB.1000900@gmail.com>
Date: Sun, 24 Jul 2011 14:54:48 +0200
In-Reply-To: <4E2C03CB.1000900@gmail.com> ("Vladimir =?utf-8?Q?'=CF=86-cod?=
	=?utf-8?Q?er=2Fphcoder'?=
	Serbinenko"'s message of "Sun, 24 Jul 2011 13:36:43 +0200")
Message-ID: <8762mryh2f.fsf@snail.Pool>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.2 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 213.165.64.23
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
X-List-Received-Date: Sun, 24 Jul 2011 12:54:56 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

>>>>> "Vladimir" =3D=3D Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder=
@gmail.com> writes:

>> I also ran 'grub-install' once, which put a full set of grub modules
>> to /boot/grub.  However, it failed to generate a grub image and
>> complained:
>>=20
>> $ sudo /usr/local/sbin/grub-install /usr/local/bin/grub-mkimage:
>> error: cannot stat /usr/local/lib/grub/mipsel-loongson/uhci.mod.
>>=20
> Fix attached

Ok, with your latest uhci.diff, I can now just run 'grub-install' which
leaves a (somewhat) working grub.elf in /boot.  Feels like we're getting
closer.

This shows the same behaviour like the grub-diy.elf that I generated via
grub-mkimage:

  - keyoard still not working.  Tried plugging in after grub startup,
  but doesn't help (for grub-diy.elf i had to shortly plug in the
  keyboard to select it in pmon, so mayb that doesn't count).  Also
  mouse was disconnected.

  - menu looks a little grabled (lots of '@' instead of border), but
  won't complain about that

Grub is already better working than Pmon.  Pmon refuses to load some of
my kernels without any indication why (seems to have problems depending
on image size, sometimes only vmlinux works, vmlinuz doesn't, kernels
compiled with -O2 don't work at all, need -Os etc.).

As far as I could test (without keyboard), grub now loads 3
kernels+initrd images that pmon would not load.

cheers,

David
=2D-=20
GnuPG public key: http://dvdkhlng.users.sourceforge.net/dk.gpg
Fingerprint: B17A DC95 D293 657B 4205  D016 7DEF 5323 C174 7D40

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iD8DBQFOLBYZfe9TI8F0fUARAlrRAJ4zX64BMSA6mFo7S5airDwKCwPSLgCZAdcO
b3LgHqY3lUibA1Wfs3gFie4=
=6s+y
-----END PGP SIGNATURE-----
--=-=-=--

