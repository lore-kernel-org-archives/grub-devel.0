Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cLtOz-0007Qy-Go
	for mharc-grub-devel@gnu.org; Tue, 27 Dec 2016 10:10:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtOx-0007Qe-NV
	for grub-devel@gnu.org; Tue, 27 Dec 2016 10:10:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtOs-0006o3-QW
	for grub-devel@gnu.org; Tue, 27 Dec 2016 10:10:55 -0500
Received: from mail.gw90.de ([2a01:4f8:100:7463::3]:42995)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtOs-0006kX-7f
	for grub-devel@gnu.org; Tue, 27 Dec 2016 10:10:50 -0500
Received: from ipservice-092-214-153-236.092.214.pools.vodafone-ip.de
	([92.214.153.236] helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.84_2) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtOh-0005wC-LU
	for grub-devel@gnu.org; Tue, 27 Dec 2016 15:10:40 +0000
Message-ID: <1482851432.3916.196.camel@users.sourceforge.net>
Subject: Build error with clang 4.0
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Tue, 27 Dec 2016 16:10:32 +0100
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-rgtF2SD+M7M8UyWKzU8t"
X-Mailer: Evolution 3.22.3-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:4f8:100:7463::3
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Dec 2016 15:10:56 -0000


--=-rgtF2SD+M7M8UyWKzU8t
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64

RGVhciBHUlVCIGZvbGtzLAoKClVzaW5nIENsYW5nIDQuMCB0aGUgYnVpbGQgZmFpbHMgd2l0aCB0
aGUgZXJyb3IgYmVsb3cuCgpgYGAKJCBzdWRvIGFwdCBpbnN0YWxsIGNsYW5nLTQuMCAjIERlYmlh
biBTaWQvdW5zdGFibGUKJCBjbGFuZy00LjAgLS12ZXJzaW9uCmNsYW5nIHZlcnNpb24gNC4wLjAt
c3ZuMjg2MjI1LTEgKHRydW5rKQpUYXJnZXQ6IGk2ODYtcGMtbGludXgtZ251ClRocmVhZCBtb2Rl
bDogcG9zaXgKSW5zdGFsbGVkRGlyOiAvdXNyL2JpbgokIGdpdCBsb2cgLS1vbmVsaW5lIC0xCmNl
OTU1NDljYyBlZmk6IHByb3Blcmx5IHRlcm1pbmF0ZSBmaWxlcGF0aCB3aXRoIE5VTEwgaW4gY2hh
aW5sb2FkZXIKJCAuL2F1dG9jb25mLnNoCiQgQ0M9Y2xhbmctNC4wIC4uL2dydWIvY29uZmlndXJl
IC0td2l0aC1wbGF0Zm9ybT1jb3JlYm9vdCAtLWVuYWJsZS1ib290LXRpbWUKJCBtYWtlIC1qClvi
gKZdCi4uL2dydWIvZ3J1Yi1jb3JlL2ZzL2hmcy5jOjY5OToxMDogZXJyb3I6IHRha2luZyBhZGRy
ZXNzIG9mIHBhY2tlZCBtZW1iZXIgJ2NhdGFsb2dfcmVjcycgb2YgY2xhc3Mgb3Igc3RydWN0dXJl
ICdncnViX2hmc19zYmxvY2snIG1heSByZXN1bHQgaW4gYW4gdW5hbGlnbmVkIHBvaW50ZXIKwqDC
oMKgwqDCoMKgdmFsdWUgWy1XZXJyb3IsLVdhZGRyZXNzLW9mLXBhY2tlZC1tZW1iZXJdCsKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgPyAoJmRhdGEtPnNibG9jay5jYXRhbG9nX3JlY3MpCsKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBefn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+Ci4uL2dydWIv
Z3J1Yi1jb3JlL2ZzL2hmcy5jOjcwMDoxMDogZXJyb3I6IHRha2luZyBhZGRyZXNzIG9mIHBhY2tl
ZCBtZW1iZXIgJ2V4dGVudF9yZWNzJyBvZiBjbGFzcyBvciBzdHJ1Y3R1cmUgJ2dydWJfaGZzX3Ni
bG9jaycgbWF5IHJlc3VsdCBpbiBhbiB1bmFsaWduZWQgcG9pbnRlcgrCoMKgwqDCoMKgwqB2YWx1
ZSBbLVdlcnJvciwtV2FkZHJlc3Mtb2YtcGFja2VkLW1lbWJlcl0KwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqA6ICgmZGF0YS0+c2Jsb2NrLmV4dGVudF9yZWNzKSk7CsKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqBefn5+fn5+fn5+fn5+fn5+fn5+fn5+fn4KW+KApl0KYGBgCgpUaGUgYnVpbGQg
c3VjY2VlZHMgdXNpbmcgZ2NjIChEZWJpYW4gNi4yLjEtNykgNi4yLjEgMjAxNjEyMTUsIHNvIEkg
YW0KdW5zdXJlIGlmIHRoaXMgaXMgYSBDbGFuZyBpc3N1ZS4KCgpLaW5kIHJlZ2FyZHMsCgpQYXVs



--=-rgtF2SD+M7M8UyWKzU8t
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQQ8+w9d414FAVARIpk9fVorbA4dWAUCWGKEaAAKCRA9fVorbA4d
WEd8AJ9YmfC3JWEp87PMIhK4ZGKVby/g5wCcDZPSGbQz+TILpiVm+eevMjE6/70=
=1LDH
-----END PGP SIGNATURE-----

--=-rgtF2SD+M7M8UyWKzU8t--


