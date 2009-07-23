Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MU0FO-0002Bx-Ct
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 11:30:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MU0FM-0002B8-IR
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:30:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MU0FJ-00025e-1m
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:30:16 -0400
Received: from [199.232.76.173] (port=40555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MU0FI-00025Y-Qq
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:30:12 -0400
Received: from mail-ew0-f228.google.com ([209.85.219.228]:59371)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MU0FH-0006kY-RH
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:30:12 -0400
Received: by ewy28 with SMTP id 28so76074ewy.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 08:30:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=c/PBW9+txO2zbDnoOYw00Pux8k4AdQoIPFOpX/zxSjI=;
	b=tQQM0MPWYR4v5sP50vBKGS9UbHAkcevb6awjxNI1yzxNzn73Zez3CxYNqNtHC4n/sM
	J48JDO4ipktT/LsC4Od5hDTEAOePYgt7H6UcANJogwU1V8LHNJjdM89J3YSuq0DaWDuj
	jB22HMqkArJJ9knV8ox2CM99R9y4GkzXlvfJ4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=bxqxDfFrH4Ussi8/cx+sDzjqCc+UHXtz8P1v4utExPoqrXl4nW5NemB2NFWySq8sEm
	Mo+a0fU3u2lCeO6NM3vOZgNLAmikzRM4wDVTLk+yUhAIWNc3wFMtSvJS5VdXh9763tta
	UgUmrLiMv0yVraVDifVvXr5T0OVkEafI5gD5c=
Received: by 10.210.11.13 with SMTP id 13mr2802711ebk.9.1248363010369;
	Thu, 23 Jul 2009 08:30:10 -0700 (PDT)
Received: from ?192.168.1.100? (89.141.11.145.dyn.user.ono.com [89.141.11.145])
	by mx.google.com with ESMTPS id 7sm587379eyg.46.2009.07.23.08.30.08
	(version=SSLv3 cipher=RC4-MD5); Thu, 23 Jul 2009 08:30:09 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248359851.7855.2.camel@mj>
References: <1248347411.4660.81.camel@accesodirecto.casa>
	<1248359851.7855.2.camel@mj>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-SXzZg5nGafBqIcTaBd3o"
Date: Thu, 23 Jul 2009 17:30:11 +0200
Message-Id: <1248363011.4660.157.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Check for the appropriate condition in types.h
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
X-List-Received-Date: Thu, 23 Jul 2009 15:30:16 -0000


--=-SXzZg5nGafBqIcTaBd3o
Content-Type: multipart/mixed; boundary="=-xY0rpJoi8W6Lw7HUIN1d"


--=-xY0rpJoi8W6Lw7HUIN1d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El jue, 23-07-2009 a las 10:37 -0400, Pavel Roskin escribi=C3=B3:
> On Thu, 2009-07-23 at 13:10 +0200, Javier Mart=C3=ADn wrote:
> > Currently <grub/types.h> verifies that sizeof(void*)=3D=3Dsizeof(long) =
and
> > then proceeds to define most fixed-length types based on sizeof(void*).
> > While simplification seems a good idea on paper, it is always good
> > practice to check specifically for what we want to know. In particular,
> > the assumption that long can hold a pointer will go down when (if)
> > mingw64 support is merged, because Win64 follows the LLP64 model instea=
d
> > of the LP64 *nix model.
> >=20
> > Given that currently both values are, by precondition, the same, this
> > change is guaranteed not to create any problems, while it might avoid
> > them in the future.
>=20
> The patch is good.  Please include the ChangeLog entry.
>=20
Thanks. I have though of an additional change: if it seems acceptable,
apply the "new" version of the patch that I attach with this message. If
it is not, just use the old version in the original post and I'll send
the new change as another patch.

The additional change is the refactoring of the UINT_TO_PTR macro. Given
that we have a grub_addr_t type fulfilling a role similar to the
standard uintptr_t (an integral type "long enough to hold a pointer and
back"), there is no need for the conditional definition of UINT_TO_PTR
as either casting to a 32 or 64-bit type: grub_addr_t is defined exactly
like that.

Furthermore, I have added a PTR_TO_UINT macro as a means to perform
safer* "hard" pointer arithmetic that frequently comes up in low-level
code without having to think of the types to cast to and back. This way,
this random code: (in acpi.c)
	target =3D (grub_uint8_t *) ((((long) target - 1) | 0xf) + 1);
Would become:
	target =3D UINT_TO_PTR(((PTR_TO_UINT(target) - 1) | 0xf) + 1);
Which is safe* as long as grub_addr_t is properly defined. Thus, this
new macro will allow coders to gather scattered typing decisions and
centralize them to types.h. The process would be just: PTR_TO_UINT ->
perform weird arithmetic -> UINT_TO_PTR.


* safer in the sense of not risking any truncations or "undefined
behavior" if the addr_t types change, of course, not for the actual
arithmetic being performed


Regarding the ChangeLog entry, I always have problems with them. What
about this one?:
2009-07-23 Javier Martin <lordhabbit@gmail.com>
	* include/grub/types.h (GRUB_CPU_SIZEOF_VOID_P): substitute for
	  GRUB_CPU_SIZEOF_LONG where appropriate
	  (UINT_TO_PTR): move outside wordsize conditionals
	  (PTR_TO_UINT): new macro

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-xY0rpJoi8W6Lw7HUIN1d
Content-Disposition: attachment; filename="checkforlong.1.patch"
Content-Type: text/x-patch; name="checkforlong.1.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgN
CmluZGV4IDhlMmFkMTUuLjcyZjEyODggMTAwNjQ0DQotLS0gYS9pbmNsdWRlL2dydWIvdHlwZXMu
aA0KKysrIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgNCkBAIC02Miw3ICs2Miw3IEBADQogdHlwZWRl
ZiBzaWduZWQgY2hhcgkJZ3J1Yl9pbnQ4X3Q7DQogdHlwZWRlZiBzaG9ydAkJCWdydWJfaW50MTZf
dDsNCiB0eXBlZGVmIGludAkJCWdydWJfaW50MzJfdDsNCi0jaWYgR1JVQl9DUFVfU0laRU9GX1ZP
SURfUCA9PSA4DQorI2lmIEdSVUJfQ1BVX1NJWkVPRl9MT05HID09IDgNCiB0eXBlZGVmIGxvbmcJ
CQlncnViX2ludDY0X3Q7DQogI2Vsc2UNCiB0eXBlZGVmIGxvbmcgbG9uZwkJZ3J1Yl9pbnQ2NF90
Ow0KQEAgLTcxLDcgKzcxLDcgQEAgdHlwZWRlZiBsb25nIGxvbmcJCWdydWJfaW50NjRfdDsNCiB0
eXBlZGVmIHVuc2lnbmVkIGNoYXIJCWdydWJfdWludDhfdDsNCiB0eXBlZGVmIHVuc2lnbmVkIHNo
b3J0CQlncnViX3VpbnQxNl90Ow0KIHR5cGVkZWYgdW5zaWduZWQJCWdydWJfdWludDMyX3Q7DQot
I2lmIEdSVUJfQ1BVX1NJWkVPRl9WT0lEX1AgPT0gOA0KKyNpZiBHUlVCX0NQVV9TSVpFT0ZfTE9O
RyA9PSA4DQogdHlwZWRlZiB1bnNpZ25lZCBsb25nCQlncnViX3VpbnQ2NF90Ow0KICNlbHNlDQog
dHlwZWRlZiB1bnNpZ25lZCBsb25nIGxvbmcJZ3J1Yl91aW50NjRfdDsNCkBAIC0xMDAsNyArMTAw
LDcgQEAgdHlwZWRlZiBncnViX3VpbnQzMl90CWdydWJfc2l6ZV90Ow0KIHR5cGVkZWYgZ3J1Yl9p
bnQzMl90CWdydWJfc3NpemVfdDsNCiAjZW5kaWYNCiANCi0jaWYgR1JVQl9DUFVfU0laRU9GX1ZP
SURfUCA9PSA4DQorI2lmIEdSVUJfQ1BVX1NJWkVPRl9MT05HID09IDgNCiAjIGRlZmluZSBHUlVC
X1VMT05HX01BWCAxODQ0Njc0NDA3MzcwOTU1MTYxNVVMDQogIyBkZWZpbmUgR1JVQl9MT05HX01B
WCA5MjIzMzcyMDM2ODU0Nzc1ODA3TA0KICMgZGVmaW5lIEdSVUJfTE9OR19NSU4gKC05MjIzMzcy
MDM2ODU0Nzc1ODA3TCAtIDEpDQpAQCAtMTEwLDEyICsxMTAsMTIgQEAgdHlwZWRlZiBncnViX2lu
dDMyX3QJZ3J1Yl9zc2l6ZV90Ow0KICMgZGVmaW5lIEdSVUJfTE9OR19NSU4gKC0yMTQ3NDgzNjQ3
TCAtIDEpDQogI2VuZGlmDQogDQorI2RlZmluZSBVSU5UX1RPX1BUUih4KSAoKHZvaWQqKShncnVi
X2FkZHJfdCkoeCkpDQorI2RlZmluZSBQVFJfVE9fVUlOVCh4KSAoKGdydWJfYWRkcl90KSh4KSkN
CiAjaWYgR1JVQl9DUFVfU0laRU9GX1ZPSURfUCA9PSA0DQotI2RlZmluZSBVSU5UX1RPX1BUUih4
KSAoKHZvaWQqKShncnViX3VpbnQzMl90KSh4KSkNCiAjZGVmaW5lIFBUUl9UT19VSU5UNjQoeCkg
KChncnViX3VpbnQ2NF90KShncnViX3VpbnQzMl90KSh4KSkNCiAjZGVmaW5lIFBUUl9UT19VSU5U
MzIoeCkgKChncnViX3VpbnQzMl90KSh4KSkNCiAjZWxzZQ0KLSNkZWZpbmUgVUlOVF9UT19QVFIo
eCkgKCh2b2lkKikoZ3J1Yl91aW50NjRfdCkoeCkpDQogI2RlZmluZSBQVFJfVE9fVUlOVDY0KHgp
ICgoZ3J1Yl91aW50NjRfdCkoeCkpDQogI2RlZmluZSBQVFJfVE9fVUlOVDMyKHgpICgoZ3J1Yl91
aW50MzJfdCkoZ3J1Yl91aW50NjRfdCkoeCkpDQogI2VuZGlmDQo=


--=-xY0rpJoi8W6Lw7HUIN1d--

--=-SXzZg5nGafBqIcTaBd3o
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKaIH9AAoJEKSl+Fbdeo721VgP/0YAl/zUr9jd7GUAjl5Qv1Ej
IFj9LxlUmubW//E0QgUoPuTVzF86pNGbPaZF59cJEIZ4BQVT4h7JsqDEH7wxfGyu
q+muZ6PgVFTI/kojZc5kejHCmgbbhUsuSAbPY2uR+TzIfsxQvJCriCQPoNIWb0jC
6GqtvrMSNI+nbUL0KUKP6v22eXO1Aa7t5uOReEJPaFXrKI/PIbAyDfBSmVJZHNDH
He3rhM34HS73E7OUu/lCfSdK6DMiSZaAH4MmGnOcnthqaALuQ39d6rlE6y1Fbg08
sbaHNd3p5/a7honDfs+EkT2XETqZEWtUuoEyoU3R8h29NMWRAoOSpwFYqSH2qmbR
unwmLOz4A7/Ln8JXv+w5caFXbGYZos/6hhZyFTCIi1Mc/dJUongGe3fTRrOEsqme
vkx8TPEcxqsCeNmyJXXPtsHL2Snq1bf2I2BTHOXYx7nJAAe2fTsBTbfmqOqTTL2s
wZ6IwSoMX/e4JMnFogxQRnTfxz/YTc7L3ghMETUch+vqEDP7n6vVcWQaz+boc1zh
xYksi79GAxwqBGAkKn9xSoyrlzcVwVsTdCgWGr4cC+PgjmXyvDi7qt9G1v3uyBdb
VaESBrBzi1GSSyDCMUjAfro50yZMfmpKOeDM9n6C1fsPWwHQPfZDPeZXz4xKD38c
8/rdv+QZ61JUULnebEEq
=h9CZ
-----END PGP SIGNATURE-----

--=-SXzZg5nGafBqIcTaBd3o--



