Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTwBn-0004wT-QF
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 07:10:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTwBm-0004wN-IZ
	for grub-devel@gnu.org; Thu, 23 Jul 2009 07:10:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTwBh-0004w8-RN
	for grub-devel@gnu.org; Thu, 23 Jul 2009 07:10:17 -0400
Received: from [199.232.76.173] (port=39535 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTwBg-0004w5-PG
	for grub-devel@gnu.org; Thu, 23 Jul 2009 07:10:12 -0400
Received: from mail-ew0-f213.google.com ([209.85.219.213]:33083)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MTwBg-00030o-4J
	for grub-devel@gnu.org; Thu, 23 Jul 2009 07:10:12 -0400
Received: by ewy9 with SMTP id 9so952216ewy.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 04:10:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:content-type
	:date:message-id:mime-version:x-mailer;
	bh=MUpacLO+RVo+6jZ1ixUSGoHvvnamz8vx7EmjdCAC5wE=;
	b=aW4T6+qKLwfyLVfumQhWDYlm+mwBLDAE66zQTM+3ZvZYO1eijqD3VC3QKVGmeblrVQ
	lgnLYY9YMvoiuBA6MyL9KZP4Dh3E6vasvACjutLVVt6DU2XfkT2GfdpcCvCXw0ntQnaw
	NY6o91fH8h+uN4v93dI+ghVCerFXd+JKKvwEk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:content-type:date:message-id:mime-version:x-mailer;
	b=xjjSwlSksP0at6ynKHbhQ2/LEsvJIvl2+msScNwuXiRztvzV0sRj8EJI8F9GLUzJBo
	6+UAmfXQcSl9a6RI/w2bHKDm5U4WHsIekh9+UVUAica1KyBBBtS3AK1fQab0noZYUA9Y
	uxDknndEBzcP0kcdp5cGebR+gwyj8jstqEOHU=
Received: by 10.211.179.6 with SMTP id g6mr2435110ebp.65.1248347411269;
	Thu, 23 Jul 2009 04:10:11 -0700 (PDT)
Received: from ?192.168.1.100? (89.141.11.145.dyn.user.ono.com [89.141.11.145])
	by mx.google.com with ESMTPS id 7sm3941532eyb.45.2009.07.23.04.10.10
	(version=SSLv3 cipher=RC4-MD5); Thu, 23 Jul 2009 04:10:10 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-VwQWuFR8nN7wGNIn7C3Q"
Date: Thu, 23 Jul 2009 13:10:11 +0200
Message-Id: <1248347411.4660.81.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Check for the appropriate condition in types.h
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
X-List-Received-Date: Thu, 23 Jul 2009 11:10:18 -0000


--=-VwQWuFR8nN7wGNIn7C3Q
Content-Type: multipart/mixed; boundary="=-YT3h73gIPvNb/rLBgn46"


--=-YT3h73gIPvNb/rLBgn46
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Currently <grub/types.h> verifies that sizeof(void*)=3D=3Dsizeof(long) and
then proceeds to define most fixed-length types based on sizeof(void*).
While simplification seems a good idea on paper, it is always good
practice to check specifically for what we want to know. In particular,
the assumption that long can hold a pointer will go down when (if)
mingw64 support is merged, because Win64 follows the LLP64 model instead
of the LP64 *nix model.

Given that currently both values are, by precondition, the same, this
change is guaranteed not to create any problems, while it might avoid
them in the future.

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-YT3h73gIPvNb/rLBgn46
Content-Disposition: attachment; filename="checkforlong.patch"
Content-Type: text/x-patch; name="checkforlong.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgN
CmluZGV4IDhlMmFkMTUuLjUwYjI1M2EgMTAwNjQ0DQotLS0gYS9pbmNsdWRlL2dydWIvdHlwZXMu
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
MDM2ODU0Nzc1ODA3TCAtIDEpDQo=


--=-YT3h73gIPvNb/rLBgn46--

--=-VwQWuFR8nN7wGNIn7C3Q
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKaEUNAAoJEKSl+Fbdeo72otIP/3KD3i2WX1jr9XAsNHXqw8P2
GSyRG20pMF9FsE5fNAJ+ugvbZUzk1gZMGtkN4d023UFVN6MtrgZvXxSDg+rtYNw2
cjjLZ/3MOAeLMQ/twThZHjAr+Ii5H2pKaHzx9/LFlxJW9eMX2YGGKyqd/YP6fdd0
ucjZX3EtrnAWweT5Xoz+cguNiTX2yK+pMAiCpIKw+AdY80iLJC5LSWnAktMuUIh0
fWKYAgbUkg7yWgX44aYy8pcwnHzLZmKAnNOpMLptfsm0dg/b9KB2OPv4bsETLUSA
N3QSmYDlXZhKJS7bKe6j2ZR3DfoQPJTi6G7/f7j8+sx2ldAuRzRt5og10hjgcWai
AkvwnB6joal3Xs8LfL+/G4ODwpLbQxCXWRc5JqfdzfycJNSYZja2z8jrVb3DnRJ8
YwJdnJNS96oBLOKEoDF+l6q4lVsoC71ggtocO80H9/DnQSyJ+W8EmTnFJI80stUj
v4jb4sdNZ/UwY2bTzh5qhXS3608ABSbNH3MbWmWs2hEt/yjiBQ4sOU+QMuCwk7lW
eKl4+xq4fgfk/8ES+TOttbVY5ZoYZkCDIHEDT1FxzJdiOplcCz5ZpCcSPrjdkwWt
ato+ciP79RKsM684vxQjKz4GpydBZ9K0qJFNrAO3+w/d0jLmiwniQhi169l98Cqj
6wEzF1cy17YgzfWSTwod
=D01V
-----END PGP SIGNATURE-----

--=-VwQWuFR8nN7wGNIn7C3Q--



