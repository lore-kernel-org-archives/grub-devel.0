Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MU3Ra-0003hm-5D
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 14:55:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MU3RX-0003hC-SE
	for grub-devel@gnu.org; Thu, 23 Jul 2009 14:55:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MU3RT-0003gW-Do
	for grub-devel@gnu.org; Thu, 23 Jul 2009 14:55:03 -0400
Received: from [199.232.76.173] (port=34245 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MU3RT-0003gQ-5W
	for grub-devel@gnu.org; Thu, 23 Jul 2009 14:54:59 -0400
Received: from mail-ew0-f228.google.com ([209.85.219.228]:57597)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MU3RS-0001R9-Gk
	for grub-devel@gnu.org; Thu, 23 Jul 2009 14:54:58 -0400
Received: by ewy28 with SMTP id 28so241566ewy.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 11:54:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=WZIyNqhlLFK4fd1CxuK8JNVDTLFdLSYR5gr8Weo4K8I=;
	b=snriaHGTsrbxSOs5bDCNsRfqYD1X2KeRv68UKWF8tVxL1PNKiKwNv2pw5cRnJbc4YC
	GxVK8mVCmWs7DkVsLlHK/r3n1i0lv3CUv4VYnAnbKvrMlxeJ+C10QkCD8hPJpp6nhRpw
	MWDE9CLbyD7Vf8Ek3UNmEADlh/KmLuozm9wYU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=Tvek673XS92tZo1OJDsp7MOiNbMrsa9PVSbTcqcy316IhVqOehB3YAhhZkH57dex6e
	9pt2cEYICqkmLZBQhdhl0U/sHUrEfD2TzsaTP+adD/FJtI2K49YWDD+ZZrVPsoQT1iH5
	LvLX+8I3kQgl/x/Vgc+nyRAruh2m6TbKXycnM=
Received: by 10.210.144.8 with SMTP id r8mr1121351ebd.52.1248375297224;
	Thu, 23 Jul 2009 11:54:57 -0700 (PDT)
Received: from ?192.168.1.100? (89.141.11.145.dyn.user.ono.com [89.141.11.145])
	by mx.google.com with ESMTPS id 10sm3172869eyd.7.2009.07.23.11.54.55
	(version=SSLv3 cipher=RC4-MD5); Thu, 23 Jul 2009 11:54:55 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248289850.10302.57.camel@accesodirecto.casa>
References: <1248289850.10302.57.camel@accesodirecto.casa>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-z1oLYBQmJ+K/grFsZiw5"
Date: Thu, 23 Jul 2009 20:54:58 +0200
Message-Id: <1248375298.4660.174.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC,PATCH] C99 format specifiers for fixed-length integer types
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
X-List-Received-Date: Thu, 23 Jul 2009 18:55:04 -0000


--=-z1oLYBQmJ+K/grFsZiw5
Content-Type: multipart/mixed; boundary="=-4a6iAt16iItlhzC0VGSI"


--=-4a6iAt16iItlhzC0VGSI
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Here is a new version which also incorporates the C99 integer constant
macros. To avoid excess verbosity, all macros have now names like Gx,
where x is the standard name. Thus, PRIx64, UINT64_C(a) --> GPRIx64,
GUINT64_C(a).

If the changes seem too invasive and/or the verbosity added is
unbearable, I'd suggest dropping the macros for 8 and 16 bits (and maybe
even 32), which are completely unnecessary under our current target
constraints and most conceivable ones. Thus, one would print an uint16_t
followed by an uint64_t like this (I know, it is a silly example):
  uint16_t seg =3D 0x40;
  uint64_t off =3D GUINT64_C(0x13);
  grub_printf("int13 slot @ %04x:%016"GPRIx64", seg, off);

However, as I already said, orthogonality has a small but not negligible
importance, because it makes the world (seem) less weird. GUINT16_C and
GPRIx16 (for example) are not that long to type, particularly when 16bit
values are not that frequent, and it might help recognizability (aka
"what type is this variable?") for those without an IDE.

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-4a6iAt16iItlhzC0VGSI
Content-Disposition: attachment; filename="c99intmacros.patch"
Content-Type: text/x-patch; name="c99intmacros.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

SW5kZXg6IGluY2x1ZGUvZ3J1Yi90eXBlcy5oDQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09DQotLS0gaW5jbHVkZS9ncnVi
L3R5cGVzLmgJKHJldmlzacOzbjogMjQzOSkNCisrKyBpbmNsdWRlL2dydWIvdHlwZXMuaAkoY29w
aWEgZGUgdHJhYmFqbykNCkBAIC01OCwyMyArNTgsNjMgQEANCiAjIGVuZGlmDQogI2VuZGlmDQog
DQotLyogRGVmaW5lIHZhcmlvdXMgd2lkZSBpbnRlZ2Vycy4gICovDQorLyogRGVmaW5lIHZhcmlv
dXMgd2lkZSBpbnRlZ2VycyBhbmQgdGhlaXIgZm9ybWF0IHNwZWNpZmllcnMuICAqLw0KIHR5cGVk
ZWYgc2lnbmVkIGNoYXIJCWdydWJfaW50OF90Ow0KIHR5cGVkZWYgc2hvcnQJCQlncnViX2ludDE2
X3Q7DQogdHlwZWRlZiBpbnQJCQlncnViX2ludDMyX3Q7DQorI2RlZmluZSBHUFJJaTgJImkiDQor
I2RlZmluZSBHUFJJaTE2CSJpIg0KKyNkZWZpbmUgR1BSSWkzMgkiaSINCisjZGVmaW5lIEdQUklk
OAkiZCINCisjZGVmaW5lIEdQUklkMTYJImQiDQorI2RlZmluZSBHUFJJZDMyCSJkIg0KKyNkZWZp
bmUgR0lOVDhfQyh4KQkoeCkNCisjZGVmaW5lIEdJTlQxNl9DKHgpCSh4KQ0KKyNkZWZpbmUgR0lO
VDMyX0MoeCkJKHgpDQogI2lmIEdSVUJfQ1BVX1NJWkVPRl9WT0lEX1AgPT0gOA0KIHR5cGVkZWYg
bG9uZwkJCWdydWJfaW50NjRfdDsNCisjZGVmaW5lIEdQUklpNjQJImxpIg0KKyNkZWZpbmUgR1BS
SWQ2NAkibGQiDQorI2RlZmluZSBHSU5UNjRfQyh4KQkoeCAjIyBMKQ0KICNlbHNlDQogdHlwZWRl
ZiBsb25nIGxvbmcJCWdydWJfaW50NjRfdDsNCisjZGVmaW5lIEdQUklpNjQJImxsaSINCisjZGVm
aW5lIEdQUklkNjQJImxsZCINCisjZGVmaW5lIEdJTlQ2NF9DKHgpCSh4ICMjIExMKQ0KICNlbmRp
Zg0KIA0KIHR5cGVkZWYgdW5zaWduZWQgY2hhcgkJZ3J1Yl91aW50OF90Ow0KIHR5cGVkZWYgdW5z
aWduZWQgc2hvcnQJCWdydWJfdWludDE2X3Q7DQogdHlwZWRlZiB1bnNpZ25lZAkJZ3J1Yl91aW50
MzJfdDsNCisjZGVmaW5lIEdQUkl1OAkidSINCisjZGVmaW5lIEdQUkl1MTYJInUiDQorI2RlZmlu
ZSBHUFJJdTMyCSJ1Ig0KKyNkZWZpbmUgR1BSSW84CSJvIg0KKyNkZWZpbmUgR1BSSW8xNgkibyIN
CisjZGVmaW5lIEdQUklvMzIJIm8iDQorI2RlZmluZSBHUFJJeDgJIngiDQorI2RlZmluZSBHUFJJ
eDE2CSJ4Ig0KKyNkZWZpbmUgR1BSSXgzMgkieCINCisjZGVmaW5lIEdQUklYOAkiWCINCisjZGVm
aW5lIEdQUklYMTYJIlgiDQorI2RlZmluZSBHUFJJWDMyCSJYIg0KKyNkZWZpbmUgR1VJTlQ4X0Mo
eCkJKHggIyMgVSkNCisjZGVmaW5lIEdVSU5UMTZfQyh4KQkoeCAjIyBVKQ0KKyNkZWZpbmUgR1VJ
TlQzMl9DKHgpCSh4ICMjIFUpDQogI2lmIEdSVUJfQ1BVX1NJWkVPRl9WT0lEX1AgPT0gOA0KIHR5
cGVkZWYgdW5zaWduZWQgbG9uZwkJZ3J1Yl91aW50NjRfdDsNCisjZGVmaW5lIEdQUkl1NjQJImx1
Ig0KKyNkZWZpbmUgR1BSSW82NAkibG8iDQorI2RlZmluZSBHUFJJeDY0CSJseCINCisjZGVmaW5l
IEdQUklYNjQJImxYIg0KKyNkZWZpbmUgR1VJTlQ2NF9DKHgpCSh4ICMjIFVMKQ0KICNlbHNlDQog
dHlwZWRlZiB1bnNpZ25lZCBsb25nIGxvbmcJZ3J1Yl91aW50NjRfdDsNCisjZGVmaW5lIEdQUkl1
NjQJImxsdSINCisjZGVmaW5lIEdQUklvNjQJImxsbyINCisjZGVmaW5lIEdQUkl4NjQJImxseCIN
CisjZGVmaW5lIEdQUklYNjQJImxsWCINCisjZGVmaW5lIEdVSU5UNjRfQyh4KQkoeCAjIyBVTEwp
DQogI2VuZGlmDQogDQogLyogTWlzYyB0eXBlcy4gICovDQo=


--=-4a6iAt16iItlhzC0VGSI--

--=-z1oLYBQmJ+K/grFsZiw5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKaLH9AAoJEKSl+Fbdeo72SkoP/jjcysmEMzH9IbT7krHONhA6
f3bX58AXYQjQnQl3dVZzSn9HOJJ8DR1N/I1pADZiAi/nRjBhJ8eMiBjwtJPJFWtk
Ea+kRB5eciKli4TnAlbSoTDAXhW0K3fVByVWHiuSkAj7rUYAOgRGmkcD/IgHgdhc
3p7tC2z4N4JGslkWCpB9UdF/moW8tNv0xR9UWh0OE8btSNObW/2ss+axqU/oytn5
V8kf2DvEahIV6tGi4xsxOJqf8CC5cMCjcrepJ8+QwoZmiErCAnH3JW0aRz+NTM1l
IpMih4bbrvn3hNUuWGbn4tNUwrQMnThuTKDx/YlWLiNQVhfSbFkFGykWp6bCcz93
d/sbZjZU4oUa4G+OUTQvkjKrNVOHajzM8YXbAKM2dRhhUZbbt8UREfjNY9XGwmYd
1KkDzXQVd+oNKNAHf68d3JtAn14jPUjqytLAkHTNtSv9BK02+WYKPOR/mUzC3T0s
4AGFA+OvvFJ1ZWqCFuZSDh8UDDlukRzlL8USFbX1wtZraYNzK4yadfUGn2rB3x8+
hfbFQmZN4X4ORbgyyI6Zj1x2Ix5dkNSjDlnJPW1q9Uxv2ZWqrSVFazWITd7k7+bm
rr1p9ew/DfW9VYTIz6i3D3A5bZbokXpn2HBWvEurj9oFb97pR5B8TuoRON3XDrs2
rdMObYoBhAWXg57Er5Z4
=9+wp
-----END PGP SIGNATURE-----

--=-z1oLYBQmJ+K/grFsZiw5--



