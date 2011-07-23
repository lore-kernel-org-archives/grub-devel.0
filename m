Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QkbzB-0007WR-Ax
	for mharc-grub-devel@gnu.org; Sat, 23 Jul 2011 09:11:17 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56261)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1Qkbz9-0007WL-9o
	for grub-devel@gnu.org; Sat, 23 Jul 2011 09:11:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1Qkbz8-0008Re-8e
	for grub-devel@gnu.org; Sat, 23 Jul 2011 09:11:15 -0400
Received: from mailout-de.gmx.net ([213.165.64.22]:56563)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1Qkbz7-0008RT-N9
	for grub-devel@gnu.org; Sat, 23 Jul 2011 09:11:14 -0400
Received: (qmail invoked by alias); 23 Jul 2011 13:11:11 -0000
Received: from g225036236.adsl.alicedsl.de (EHLO snail.gmx.de) [92.225.36.236]
	by mail.gmx.net (mp016) with SMTP; 23 Jul 2011 15:11:11 +0200
X-Authenticated: #4121607
X-Provags-ID: V01U2FsdGVkX1+o5DBiWmKotC+2k2FO+8pjOV0myTM+ZroEgWfey/
	F5QvUdNPsbrQfR
From: David Kuehling <dvdkhlng@gmx.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Using grub on fuloong 6004
References: <87sjpxuu9j.fsf@snail.Pool> <4E2AB7C1.5070305@gmail.com>
Date: Sat, 23 Jul 2011 15:11:09 +0200
In-Reply-To: <4E2AB7C1.5070305@gmail.com> ("Vladimir =?utf-8?Q?'=CF=86-cod?=
	=?utf-8?Q?er=2Fphcoder'?=
	Serbinenko"'s message of "Sat, 23 Jul 2011 14:00:01 +0200")
Message-ID: <87oc0luope.fsf@snail.Pool>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.2 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 213.165.64.22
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
X-List-Received-Date: Sat, 23 Jul 2011 13:11:16 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

>>>>> "Vladimir" =3D=3D Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder=
@gmail.com> writes:
>>=20
>> sudo grub-mkimage --config=3D/boot/grub.elf.conf \
>> --output=3D/boot/grub3.elf --format=3Dmipsel-fuloong-elf --verbose \ ata
>> part_msdos ext2 reboot halt lspci ohci usbtest usbms linux \ fat xfs
>> part_gpt multiboot2 minicmd configfile gcry_md5 hashsum
>>=20
> ata was renamed to pata.

Just recreated my grub.elf with ata in the grub.elf.conf replaced by
pata, plus 'pata' module added to the grub-mkimage command line.

Now the grub blanks the screen and hangs when loaded from pmon.

Maybe I should add that I'm using a 750GB hard-disk with 4k sectors in
my Fuloong.  Could that be a problem?  It's neigher a problem for pmon
nor for linux, though.

cheers,

David
=2D-=20
GnuPG public key: http://dvdkhlng.users.sourceforge.net/dk.gpg
Fingerprint: B17A DC95 D293 657B 4205  D016 7DEF 5323 C174 7D40

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iD8DBQFOKshufe9TI8F0fUARAgt0AJ9mA17SiXm62SHudHY8VHubC0HUQQCfWPNB
QCbXN9bgk2h8j/vr4biXsEk=
=5UQx
-----END PGP SIGNATURE-----
--=-=-=--

