Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7v3c-0003Po-UQ
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2013 16:49:00 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50730)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <h.reindl@thelounge.net>) id 1U7tuQ-0003CD-IS
	for grub-devel@gnu.org; Tue, 19 Feb 2013 15:35:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <h.reindl@thelounge.net>) id 1U7tuH-000246-Bv
	for grub-devel@gnu.org; Tue, 19 Feb 2013 15:35:26 -0500
Received: from mail.thelounge.net ([91.118.73.15]:32165)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <h.reindl@thelounge.net>) id 1U7tuH-0001yb-4c
	for grub-devel@gnu.org; Tue, 19 Feb 2013 15:35:17 -0500
Received: from srv-rhsoft.rhsoft.net (openvpn-rh.thelounge.net [10.0.0.241])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.thelounge.net (THELOUNGE MTA) with ESMTPSA id 3Z9Ybf0kymz2j;
	Tue, 19 Feb 2013 21:35:10 +0100 (CET)
Message-ID: <5123E1FD.9090705@thelounge.net>
Date: Tue, 19 Feb 2013 21:35:09 +0100
From: Reindl Harald <h.reindl@thelounge.net>
Organization: the lounge interactive design
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130110 Thunderbird/17.0.2
MIME-Version: 1.0
To: poma <pomidorabelisima@gmail.com>
Subject: Re: at boot-time echoed kernel is older that started kernel
References: <51209386.7070600@alice.it> <5120A3F8.4050702@rhrk.uni-kl.de>
	<5120AA9E.20709@alice.it> <5122903E.8060601@netspace.net.au>
	<5122919B.3040607@thelounge.net> <5123E112.8050009@gmail.com>
In-Reply-To: <5123E112.8050009@gmail.com>
X-Enigmail-Version: 1.5
OpenPGP: id=7F780279;
	url=http://arrakis.thelounge.net/gpg/h.reindl_thelounge.net.pub.txt
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="----enig2JRRPGHEWUVPEGTBCTBSI"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (barebone)
	[generic]
X-Received-From: 91.118.73.15
X-Mailman-Approved-At: Tue, 19 Feb 2013 16:48:59 -0500
Cc: Prarit Bhargava <prarit@redhat.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Community support for Fedora users <users@lists.fedoraproject.org>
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
X-List-Received-Date: Tue, 19 Feb 2013 20:35:35 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2JRRPGHEWUVPEGTBCTBSI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable



Am 19.02.2013 21:31, schrieb poma:
> On 02/18/13 21:39, Reindl Harald wrote:
> [=E2=80=A6]
>=20
>> i would be thankful if even "grub2-mkconfig" would not create
>> this "advanced" submenu at all
>>
> Actually there is a patch proposal at 'grub-devel' by Prarit Bhargava,
> for such a case - disable submenu[1][2].
> From this I made =E2=80=8B=E2=80=8Btwo for testing directly without com=
piling the entire
> grub's trunk repository[3][4].
> Those who would do such test should make a backup of the corresponding
> files:
>=20
> patch --backup /usr/sbin/grub2-mkconfig <
> grub2-mkconfig-disable-submenu.patch
> patch --backup /etc/grub.d/10_linux < 10_linux-disable-submenu.patch
> chmod -x /etc/grub.d/10_linux.orig
>=20
> /etc/default/grub:
> # submenu disabled
> GRUB_DISABLE_SUBMENU=3Dtrue
> # submenu enabled
> #GRUB_DISABLE_SUBMENU=3Dfalse
> --
>=20
> cp /boot/grub2/grub.cfg /boot/grub2/grub.cfg.orig
> /usr/sbin/grub2-mkconfig --output=3D/boot/grub2/grub.cfg

sounds like GRUB2 becomes useable somewhere in the future

hopefully we see https://bugzilla.redhat.com/show_bug.cgi?id=3D840204
fixed too upstrem which is a major break and edit distribution
files is no sane opton since GRUB2 started to call a turing-complete
scripting language somehow "configuration"


------enig2JRRPGHEWUVPEGTBCTBSI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.13 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iEYEARECAAYFAlEj4f0ACgkQhmBjz394AnnYwQCfZIWAMMy7/YOikxY2hrWwzSbZ
jfMAoILlymr4CYi2ertwCjwz/P7WHrnD
=93WU
-----END PGP SIGNATURE-----

------enig2JRRPGHEWUVPEGTBCTBSI--

