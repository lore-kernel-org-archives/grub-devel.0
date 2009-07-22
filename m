Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MThDN-0001Tl-JE
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 15:10:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MThDL-0001Su-E2
	for grub-devel@gnu.org; Wed, 22 Jul 2009 15:10:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MThDH-0001RQ-WE
	for grub-devel@gnu.org; Wed, 22 Jul 2009 15:10:55 -0400
Received: from [199.232.76.173] (port=57921 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MThDH-0001RN-Nl
	for grub-devel@gnu.org; Wed, 22 Jul 2009 15:10:51 -0400
Received: from mail-fx0-f208.google.com ([209.85.220.208]:33176)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MThDH-0007ph-13
	for grub-devel@gnu.org; Wed, 22 Jul 2009 15:10:51 -0400
Received: by fxm4 with SMTP id 4so444319fxm.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 12:10:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:content-type
	:date:message-id:mime-version:x-mailer;
	bh=uB8CdWpgqRVMDzzG9XuDNJNseFUx7O/Dhwc40m+wSvU=;
	b=Ppv902uzry6oiVwh4OGhATNV6TLuYt/XSNgiNmnvG2IWLYfJ/GYAbnjOrFBjY2V5/H
	9XDEG/CRDfg6kq/IS/fHg2+HuWFTRJzl+52Ovtc6OHdcOhBVqiIWBzNW/yNObuowavUZ
	QJSyCjK6+Cxgmrq9k8syuFUFljdDNrLFB9DgM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:content-type:date:message-id:mime-version:x-mailer;
	b=idxuhDhu34V3ktv1h/KMzCMgkhxTYQ429hFPw/rXy2tYbx9zq3aodQ3Xo2hVFVxmkD
	wcfzZD89MhOnnrp8rEiv4GbGDy2p+OESyxhaeuvoOFGCTHpXyGHRq7D2JRwiyoKdc9hN
	TwHjKPB9uKZRbu3qJK0OODrTegtuF+pZmunVI=
Received: by 10.103.107.1 with SMTP id j1mr666101mum.9.1248289849523;
	Wed, 22 Jul 2009 12:10:49 -0700 (PDT)
Received: from ?192.168.1.100? ([89.141.11.145])
	by mx.google.com with ESMTPS id s10sm3513993muh.27.2009.07.22.12.10.48
	(version=SSLv3 cipher=RC4-MD5); Wed, 22 Jul 2009 12:10:49 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-mz1yeckJLtgX8Kjyx4wG"
Date: Wed, 22 Jul 2009 21:10:49 +0200
Message-Id: <1248289850.10302.57.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFC,PATCH] C99 format specifiers for fixed-length integer types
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
X-List-Received-Date: Wed, 22 Jul 2009 19:10:55 -0000


--=-mz1yeckJLtgX8Kjyx4wG
Content-Type: multipart/mixed; boundary="=-5pra6/80RiRY6Jktprbp"


--=-5pra6/80RiRY6Jktprbp
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

This patch modifies the global types.h header to define a number of
macros used for the formatted output of fixed-length integers like
grub_uint64_t. Currently we use the traditional "%llu" format
specifiers, adding casts as required to assuage the loud GCC.

However, casts to shut the compiler up are generally a bad idea, and the
fact that this kind of output occurs mostly in debug code (printing an
inode number, for example) which is dispersed about the GRUB codebase
makes it very likely that the eventual breakage of one of these
assumptions will result in either a stream of warnings/errors or, given
that we are using casts to shut the compiler up, runtime weirdness.

Using these C99-like format specifiers will allow us to have the
relevant assumptions centralized in a single file, namely
<grub/types.h>. Thus, if and when one is broken - for example, when
sizeof(void*)!=3Dsizeof(long), as it happens in mingw64 - the fix will be
way simpler to develop and deploy.

For example, using a fictional MyFS:

typedef struct {
    grub_uint64_t ino_num;
    grub_uint16_t perm_flags;
} myfs_ino_t;
myfs_ino_t *cur =3D ...

The patch will turn something like this:

    grub_dprintf("myfs", "Inode number %llu has permissions %03o",
                 (unsigned long) grub_be_to_cpu64(cur->ino_num),
                 grub_be_to_cpu16(cur->perm_flags));

Into this:

    grub_dprintf("myfs", "Inode number %"GRUB_PRI64u" has permissions "
                 "%03"GRUB_PRI16o, grub_be_to_cpu64(cur->ino_num),
                 grub_be_to_cpu16(cur->perm_flags));

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-5pra6/80RiRY6Jktprbp
Content-Disposition: attachment; filename="prifmtspecs.patch"
Content-Type: text/x-patch; name="prifmtspecs.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

SW5kZXg6IGluY2x1ZGUvZ3J1Yi90eXBlcy5oDQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09DQotLS0gaW5jbHVkZS9ncnVi
L3R5cGVzLmgJKHJldmlzaW9uIDI0MzgpDQorKysgaW5jbHVkZS9ncnViL3R5cGVzLmgJKHdvcmtp
bmcgY29weSkNCkBAIC01OCwyMyArNTgsNTMgQEANCiAjIGVuZGlmDQogI2VuZGlmDQogDQotLyog
RGVmaW5lIHZhcmlvdXMgd2lkZSBpbnRlZ2Vycy4gICovDQorLyogRGVmaW5lIHZhcmlvdXMgd2lk
ZSBpbnRlZ2VycyBhbmQgdGhlaXIgZm9ybWF0IHNwZWNpZmllcnMuICAqLw0KIHR5cGVkZWYgc2ln
bmVkIGNoYXIJCWdydWJfaW50OF90Ow0KIHR5cGVkZWYgc2hvcnQJCQlncnViX2ludDE2X3Q7DQog
dHlwZWRlZiBpbnQJCQlncnViX2ludDMyX3Q7DQotI2lmIEdSVUJfQ1BVX1NJWkVPRl9WT0lEX1Ag
PT0gOA0KKyNkZWZpbmUgR1JVQl9QUklpOCBpDQorI2RlZmluZSBHUlVCX1BSSWkxNiBpDQorI2Rl
ZmluZSBHUlVCX1BSSWkzMiBpDQorI2RlZmluZSBHUlVCX1BSSWQ4IGQNCisjZGVmaW5lIEdSVUJf
UFJJZDE2IGQNCisjZGVmaW5lIEdSVUJfUFJJZDMyIGQNCisjaWYgR1JVQl9DUFVfU0laRU9GX0xP
TkcgPT0gOA0KIHR5cGVkZWYgbG9uZwkJCWdydWJfaW50NjRfdDsNCisjZGVmaW5lIEdSVUJfUFJJ
aTY0IGxpDQorI2RlZmluZSBHUlVCX1BSSWQ2NCBsZA0KICNlbHNlDQogdHlwZWRlZiBsb25nIGxv
bmcJCWdydWJfaW50NjRfdDsNCisjZGVmaW5lIEdSVUJfUFJJaTY0IGxsaQ0KKyNkZWZpbmUgR1JV
Ql9QUklkNjQgbGxkDQogI2VuZGlmDQogDQogdHlwZWRlZiB1bnNpZ25lZCBjaGFyCQlncnViX3Vp
bnQ4X3Q7DQogdHlwZWRlZiB1bnNpZ25lZCBzaG9ydAkJZ3J1Yl91aW50MTZfdDsNCiB0eXBlZGVm
IHVuc2lnbmVkCQlncnViX3VpbnQzMl90Ow0KLSNpZiBHUlVCX0NQVV9TSVpFT0ZfVk9JRF9QID09
IDgNCisjZGVmaW5lIEdSVUJfUFJJdTggdQ0KKyNkZWZpbmUgR1JVQl9QUkl1MTYgdQ0KKyNkZWZp
bmUgR1JVQl9QUkl1MzIgdQ0KKyNkZWZpbmUgR1JVQl9QUklvOCBvDQorI2RlZmluZSBHUlVCX1BS
SW8xNiBvDQorI2RlZmluZSBHUlVCX1BSSW8zMiBvDQorI2RlZmluZSBHUlVCX1BSSXg4IHgNCisj
ZGVmaW5lIEdSVUJfUFJJeDE2IHgNCisjZGVmaW5lIEdSVUJfUFJJeDMyIHgNCisjZGVmaW5lIEdS
VUJfUFJJWDggWA0KKyNkZWZpbmUgR1JVQl9QUklYMTYgWA0KKyNkZWZpbmUgR1JVQl9QUklYMzIg
WA0KKyNpZiBHUlVCX0NQVV9TSVpFT0ZfTE9ORyA9PSA4DQogdHlwZWRlZiB1bnNpZ25lZCBsb25n
CQlncnViX3VpbnQ2NF90Ow0KKyNkZWZpbmUgR1JVQl9QUkl1NjQgbHUNCisjZGVmaW5lIEdSVUJf
UFJJbzY0IGxvDQorI2RlZmluZSBHUlVCX1BSSXg2NCBseA0KKyNkZWZpbmUgR1JVQl9QUklYNjQg
bFgNCiAjZWxzZQ0KIHR5cGVkZWYgdW5zaWduZWQgbG9uZyBsb25nCWdydWJfdWludDY0X3Q7DQor
I2RlZmluZSBHUlVCX1BSSXU2NCBsbHUNCisjZGVmaW5lIEdSVUJfUFJJbzY0IGxsbw0KKyNkZWZp
bmUgR1JVQl9QUkl4NjQgbGx4DQorI2RlZmluZSBHUlVCX1BSSVg2NCBsbFgNCiAjZW5kaWYNCiAN
CiAvKiBNaXNjIHR5cGVzLiAgKi8NCkBAIC0xMDAsNyArMTMwLDcgQEANCiB0eXBlZGVmIGdydWJf
aW50MzJfdAlncnViX3NzaXplX3Q7DQogI2VuZGlmDQogDQotI2lmIEdSVUJfQ1BVX1NJWkVPRl9W
T0lEX1AgPT0gOA0KKyNpZiBHUlVCX0NQVV9TSVpFT0ZfTE9ORyA9PSA4DQogIyBkZWZpbmUgR1JV
Ql9VTE9OR19NQVggMTg0NDY3NDQwNzM3MDk1NTE2MTVVTA0KICMgZGVmaW5lIEdSVUJfTE9OR19N
QVggOTIyMzM3MjAzNjg1NDc3NTgwN0wNCiAjIGRlZmluZSBHUlVCX0xPTkdfTUlOICgtOTIyMzM3
MjAzNjg1NDc3NTgwN0wgLSAxKQ0K


--=-5pra6/80RiRY6Jktprbp--

--=-mz1yeckJLtgX8Kjyx4wG
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKZ2Q1AAoJEKSl+Fbdeo72mkoQAMjV5XDSy0Y2Frd+vVVgXdjR
Gyj8e/KBmtfAPLD8i/LyY0+IxcNlf5OFkDEb/PwKucypiglPlsPlJTa5fFkXenCy
kfZNe92zmYOiAGzkD7gd/x6IEsqnrpaZwd4yxDOIKXrWZrv3k439vwtaqwCcW2P6
91PgU6/Zowadq64Mois/D2lxwFEtKjBOvoNgZQUnTxs48BOUgR9yxujbHZ55W8Tp
B1MvYj33QAZAYgDBRW9ReDBA3OgjZjX7uxpiVuUCNYqmrX672ogmw+op7y+0HLo6
k0f1HFwZlj3gLsi4n8Tz0lW3oGdCEbQGdeaJcOaG57HNIvpswuS0mQLn0JqlTr0e
9ESwE9RVTbU43MyDgfTU4tiwZsOj19kaDCrAPu12VtbArE50Pqi3lSw25av0ANyY
ZMvz6Q9c50Ow90cMAxPwvAJ0aEsiYQjyTCqvblzGucBZu3nQKgtYHE1jg0eRQszx
0p/6kqUwmyy7icnClZ09S3q3ZTlZzdYQ8CG4shmUZnu5VdMe6AFTt90y5gwn3CNX
5jXT5vxyv8mnOJ9pE2KuwWueVInXJppAKgPDF1pzQzuRzdF/YcYPnLsyRRw63ULa
7xw++7z81sB+tSGxLBHgxRY7Pq0KhZXDsfP4tVGyTt6i6/eXqonRjwiXxfZVNtAW
Diz/NGgEcgNmuCkQQdoa
=o0As
-----END PGP SIGNATURE-----

--=-mz1yeckJLtgX8Kjyx4wG--



