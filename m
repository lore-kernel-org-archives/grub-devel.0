Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vgca2-0004mu-1k
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 10:42:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37968)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgcZr-0004Y0-W5
	for grub-devel@gnu.org; Wed, 13 Nov 2013 10:42:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgcZj-0004Gw-Jl
	for grub-devel@gnu.org; Wed, 13 Nov 2013 10:41:59 -0500
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:59258)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgcZj-0004Gi-9h
	for grub-devel@gnu.org; Wed, 13 Nov 2013 10:41:51 -0500
Received: by mail-ea0-f181.google.com with SMTP id q16so279364ead.40
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 07:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=RL+RRWhRdjtG9PxWaUD6HvKWeoiLTac7kUvLRqgb0Uw=;
	b=EBBiuowwKpC05wnFv9ZQFW50jrEkoyCsL1HgMnoaUDyDA8Ct22X8a+L0zTNuW628J8
	tr63XSTgJvV93+4WaqWTECEwAsixWJaIjE7W2RkFh+aXcA2sTnc1UUPD2Opb6emI/A1f
	FMDY1ip/YeQ/JuqXWIczvlhlu6nNONAbdBTRLNg5esHh3eccRuKZQP+5Fcx1OMekQu4z
	k6mgAuYirn20/e+XBVAKrEfR6/UtxrQ+iciMEO18Hlob2LfwCXUh88l40OAahyR0j4ZY
	yern0rjLd0y6iSaOj6RCe3vx6XH4ZfMCkCnx4Tgs5HICpZeZxqFt/ugkVAo8scGisIKB
	XV9A==
X-Received: by 10.15.76.8 with SMTP id m8mr1046374eey.86.1384357310279;
	Wed, 13 Nov 2013 07:41:50 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 1sm28295161eeg.4.2013.11.13.07.41.48
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 13 Nov 2013 07:41:49 -0800 (PST)
Message-ID: <52839DBA.3040709@gmail.com>
Date: Wed, 13 Nov 2013 16:41:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Leif Lindholm <leif.lindholm@linaro.org>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: ctz[sd]i2
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2FLTKJBRBEXNHWKUNLMGK"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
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
X-List-Received-Date: Wed, 13 Nov 2013 15:42:08 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2FLTKJBRBEXNHWKUNLMGK
Content-Type: multipart/mixed;
 boundary="------------090707030201030502070302"

This is a multi-part message in MIME format.
--------------090707030201030502070302
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, I've seen that you had problems with ctzdi2. Attached patch may he=
lp

--------------090707030201030502070302
Content-Type: application/x-patch;
 name="ctz.diff"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="ctz.diff"

ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA0YWQ3NTg0
Li4wMTgyYjQyIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFj
CkBAIC04MjksNyArODQ4LDcgQEAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtV2wsLS1kZWZz
eW0sYWJvcnQ9bWFpbiIKIGZpCiAKICMgQ2hlY2sgZm9yIGxpYmdjYyBzeW1ib2xzCi1BQ19D
SEVDS19GVU5DUyhfX2Jzd2Fwc2kyIF9fYnN3YXBkaTIgX19hc2hsZGkzIF9fYXNocmRpMyBf
X2xzaHJkaTMgX191Y21wZGkyIF9yZXN0Z3ByXzE0X3ggX19jdHpkaTIgX19jdHpzaTIpCitB
Q19DSEVDS19GVU5DUyhfX2Jzd2Fwc2kyIF9fYnN3YXBkaTIgX19hc2hsZGkzIF9fYXNocmRp
MyBfX2xzaHJkaTMgX191Y21wZGkyIF9yZXN0Z3ByXzE0X3gpCiAKIGlmIHRlc3QgIngkVEFS
R0VUX0FQUExFX0NDIiA9IHgxIDsgdGhlbgogQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbm9z
dGRsaWIiCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUv
a2Vybi9taXNjLmMKaW5kZXggMTk0ZTc3MC4uMGIzYmQ2ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2tlcm4vbWlzYy5jCisrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpAQCAtNjE1LDYg
KzYxNSw3NCBAQCBfX3Vtb2RzaTMgKGdydWJfdWludDMyX3QgYSwgZ3J1Yl91aW50MzJfdCBi
KQogfQogCiAKK3Vuc2lnbmVkCitfX2N0emRpMiAoZ3J1Yl91aW50NjRfdCB4KQoreworICB1
bnNpZ25lZCByZXQgPSAwOworICBpZiAoISh4ICYgMHhmZmZmZmZmZikpCisgICAgeworICAg
ICAgeCA+Pj0gMzI7CisgICAgICByZXQgKz0gMzI7CisgICAgfQorICBpZiAoISh4ICYgMHhm
ZmZmKSkKKyAgICB7CisgICAgICB4ID4+PSAxNjsKKyAgICAgIHJldCArPSAxNjsKKyAgICB9
CisgIGlmICghKHggJiAweGZmKSkKKyAgICB7CisgICAgICB4ID4+PSA4OworICAgICAgcmV0
ICs9IDg7CisgICAgfQorICBpZiAoISh4ICYgMHhmKSkKKyAgICB7CisgICAgICB4ID4+PSA0
OworICAgICAgcmV0ICs9IDQ7CisgICAgfQorICBpZiAoISh4ICYgMHgzKSkKKyAgICB7Cisg
ICAgICB4ID4+PSAyOworICAgICAgcmV0ICs9IDI7CisgICAgfQorICBpZiAoISh4ICYgMHgx
KSkKKyAgICB7CisgICAgICB4ID4+PSAyOworICAgICAgcmV0Kys7CisgICAgfQorICByZXR1
cm4gcmV0OworfQordW5zaWduZWQKK19fY3R6c2kyIChncnViX3VpbnQzMl90IHgpCit7Cisg
IHVuc2lnbmVkIHJldCA9IDA7CisgIGlmICghKHggJiAweGZmZmYpKQorICAgIHsKKyAgICAg
IHggPj49IDE2OworICAgICAgcmV0ICs9IDE2OworICAgIH0KKyAgaWYgKCEoeCAmIDB4ZmYp
KQorICAgIHsKKyAgICAgIHggPj49IDg7CisgICAgICByZXQgKz0gODsKKyAgICB9CisgIGlm
ICghKHggJiAweGYpKQorICAgIHsKKyAgICAgIHggPj49IDQ7CisgICAgICByZXQgKz0gNDsK
KyAgICB9CisgIGlmICghKHggJiAweDMpKQorICAgIHsKKyAgICAgIHggPj49IDI7CisgICAg
ICByZXQgKz0gMjsKKyAgICB9CisgIGlmICghKHggJiAweDEpKQorICAgIHsKKyAgICAgIHgg
Pj49IDI7CisgICAgICByZXQrKzsKKyAgICB9CisgIHJldHVybiByZXQ7Cit9CisKICNlbmRp
ZgogCiAjaWZkZWYgX19hcm1fXwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21pc2MuaCBi
L2luY2x1ZGUvZ3J1Yi9taXNjLmgKaW5kZXggYTQ2ZTA4Ni4uMTkyZjUwMyAxMDA2NDQKLS0t
IGEvaW5jbHVkZS9ncnViL21pc2MuaAorKysgYi9pbmNsdWRlL2dydWIvbWlzYy5oCkBAIC00
NjMsNiArNDYzLDExIEBAIEVYUE9SVF9GVU5DIChfX3VkaXZzaTMpIChncnViX3VpbnQzMl90
IGEsIGdydWJfdWludDMyX3QgYik7CiBncnViX3VpbnQzMl90CiBFWFBPUlRfRlVOQyAoX191
bW9kc2kzKSAoZ3J1Yl91aW50MzJfdCBhLCBncnViX3VpbnQzMl90IGIpOwogCit1bnNpZ25l
ZAorRVhQT1JUX0ZVTkMgKF9fY3R6ZGkyKSAoZ3J1Yl91aW50NjRfdCB4KTsKK3Vuc2lnbmVk
CitFWFBPUlRfRlVOQyAoX19jdHpzaTIpIChncnViX3VpbnQzMl90IHgpOworCiAjZW5kaWYK
IAogI2lmZGVmIF9fYXJtX18K
--------------090707030201030502070302--

------enig2FLTKJBRBEXNHWKUNLMGK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKDnboACgkQmBXlbbo5nOsHCwD/SGF7bvnBcKGFj1lBm62pcz4K
YVUS8eQ6cSBP5Iu2CWoBAI9S0fDmQ9kN8bhOiUP8Zm9JlsBGFwCViiwxVt9R7oIy
=FjZ1
-----END PGP SIGNATURE-----

------enig2FLTKJBRBEXNHWKUNLMGK--

