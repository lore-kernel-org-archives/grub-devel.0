Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K9IDg-0004aC-VA
	for mharc-grub-devel@gnu.org; Thu, 19 Jun 2008 07:22:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K9IDe-0004Wx-So
	for grub-devel@gnu.org; Thu, 19 Jun 2008 07:22:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K9IDc-0004S8-1d
	for grub-devel@gnu.org; Thu, 19 Jun 2008 07:22:21 -0400
Received: from [199.232.76.173] (port=54943 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K9IDb-0004Rv-QP
	for grub-devel@gnu.org; Thu, 19 Jun 2008 07:22:19 -0400
Received: from yw-out-1718.google.com ([74.125.46.153]:18200)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K9IDY-0006oW-W9
	for grub-devel@gnu.org; Thu, 19 Jun 2008 07:22:17 -0400
Received: by yw-out-1718.google.com with SMTP id 9so383292ywk.66
	for <grub-devel@gnu.org>; Thu, 19 Jun 2008 04:22:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:content-type
	:date:message-id:mime-version:x-mailer;
	bh=pqTF+d14VoFEl9PJtqrG3VcM4F0LQ3UnB/mrpiPStvI=;
	b=DHOgUQlKgeH9JuFZ++7EYwaZZUXQ30OKY58ysFe7jO5atj4r2xnWkOsSmV73Xv1rir
	gNNLm/U6t056qXP47zKah/lSNDPrsfxfAs+E72MfuYtWPUUKfLtdpEknlDZiVNJRX6KU
	rXQijyMci9GP2AlE3k298fd+pcbQ+2KruOlZw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:content-type:date:message-id:mime-version:x-mailer;
	b=U7uJoKxHIOkPJicaRWCb2xTO4feQLTRk3yyGb/wj59itCjkWigiIZPxP2jMHtJFDYt
	5JzCesGZMDfx4k7axVqRorR426Evffj3E+UPxfJfxsHyQjUCejTjqgin66pGhBmdtos1
	OMfwadEyE9M22xits1SxtI/OKII8LEZsIXWX4=
Received: by 10.150.52.2 with SMTP id z2mr2988874ybz.46.1213874527246;
	Thu, 19 Jun 2008 04:22:07 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id e27sm729156elf.3.2008.06.19.04.22.05
	(version=SSLv3 cipher=RC4-MD5); Thu, 19 Jun 2008 04:22:06 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-+8K3G4rhRx2xFoSn1N42"
Date: Thu, 19 Jun 2008 13:22:11 +0200
Message-Id: <1213874531.10018.5.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Small fix in i386 grub-setup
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
X-List-Received-Date: Thu, 19 Jun 2008 11:22:23 -0000


--=-+8K3G4rhRx2xFoSn1N42
Content-Type: multipart/mixed; boundary="=-Ou3DpPVukp+GcPFh8gIK"


--=-Ou3DpPVukp+GcPFh8gIK
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Hi there - I have found that a grub-setup in i386 recently got borked,
and now inserts the core.img filename twice in the path while looking
for it the second time: the program tried to find the file
"/boot/grubcore.img/core.img" which is obviously wrong. This is a fix,
or so I think - it seems the right thing given the function prototype
and it works for me.



--=-Ou3DpPVukp+GcPFh8gIK
Content-Disposition: attachment; filename=grub_setup.diff
Content-Type: text/x-patch; name=grub_setup.diff; charset=UTF-8
Content-Transfer-Encoding: base64

SW5kZXg6IHV0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMNCj09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0NClJDUyBmaWxlOiAv
c291cmNlcy9ncnViL2dydWIyL3V0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMsdg0KcmV0cmlldmlu
ZyByZXZpc2lvbiAxLjM3DQpkaWZmIC11IC1yMS4zNyBncnViLXNldHVwLmMNCi0tLSB1dGlsL2kz
ODYvcGMvZ3J1Yi1zZXR1cC5jCTE4IEp1biAyMDA4IDE3OjM1OjI2IC0wMDAwCTEuMzcNCisrKyB1
dGlsL2kzODYvcGMvZ3J1Yi1zZXR1cC5jCTE5IEp1biAyMDA4IDExOjE5OjU3IC0wMDAwDQpAQCAt
MzY4LDcgKzM2OCw3IEBADQogICANCiAgIC8qIE1ha2Ugc3VyZSB0aGF0IEdSVUIgcmVhZHMgdGhl
IGlkZW50aWNhbCBpbWFnZSBhcyB0aGUgT1MuICAqLw0KICAgdG1wX2ltZyA9IHhtYWxsb2MgKGNv
cmVfc2l6ZSk7DQotICBjb3JlX3BhdGggPSBncnViX3V0aWxfZ2V0X3BhdGggKERFRkFVTFRfRElS
RUNUT1JZICJjb3JlLmltZyIsIGNvcmVfZmlsZSk7DQorICBjb3JlX3BhdGggPSBncnViX3V0aWxf
Z2V0X3BhdGggKERFRkFVTFRfRElSRUNUT1JZLCBjb3JlX2ZpbGUpOw0KICAgDQogICAvKiBJdCBp
cyBhIEdvb2QgVGhpbmcgdG8gc3luYyB0d28gdGltZXMuICAqLw0KICAgc3luYyAoKTsNCg==


--=-Ou3DpPVukp+GcPFh8gIK--

--=-+8K3G4rhRx2xFoSn1N42
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFpBYqSl+Fbdeo72AQKdyQ//eaO3m1sH8Id9fc1oWYcpjHrFWwstB1iW
xwYXLemu4FPe8+0sH4/aF4ahr2wPOTRLavI706fMqTLU1/sZwRkhuZiJNOp4uAFf
pe/e0Npvh/hayA60RB2fgNmrDEfNgW3mL57koyvXmVVKLdgeNTeNJmee6i4XdwY7
G9JfxKngISwtjqVJzPJFO0gd7n9KlOJ5w0/jC+jo26P9MC35JcW1A/tF0TmGxM+8
H4MKnJo5EJOb+GBzaWFK8mQAbQt8ddQuK3QuUQ8fh/mIrQrS6bMPovVjNQGgn8js
KRoAzYYZ6yJTwvzv5Z7U1GxXKucdbEBH5aRH9bQREfLVjHH5OuPRkS6slY5/t3Bm
6wRRdcVN/ZgoOVbw7HmjikL3GxnrjyGUNdPV2h+7cG+CNu88Qdk4KIxI9l0QnbXJ
i5VcMYPmb9XwYXC/sCigsamRmCEqzeZJyQ+yjYSe5OGyCJ+Xo4sNcz2DOEB3mjCD
umrPsDSX5aBwT1i9AAjTowv/FMWzpEwjMyon4zq5y73CPg/t0NKOU4HLviFTuM4a
HYEBKfpIsCEXSI6F/bpti8/sa2F9+/LSBTj1NBQwcYDSO8kEOgPbFVwXi35hGya8
BFvgkfK6z3jMG2MTO+lXe95wPTPi1/mk0xIABLE9ZBTxCeT4SKWroZuElQhGQlh9
scEmKK+MJW0=
=3HUT
-----END PGP SIGNATURE-----

--=-+8K3G4rhRx2xFoSn1N42--



