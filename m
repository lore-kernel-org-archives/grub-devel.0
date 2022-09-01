Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTnRQ-0004f3-0C
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2022 12:53:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48600)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <langner.marcel@myiq.de>)
 id 1oTnRN-0004Zv-W5
 for grub-devel@gnu.org; Thu, 01 Sep 2022 12:53:18 -0400
Received: from mx.myiq.de ([2a01:4f8:c2c:62d1:f800::12]:56644)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <langner.marcel@myiq.de>)
 id 1oTnRL-0005n6-Mj
 for grub-devel@gnu.org; Thu, 01 Sep 2022 12:53:17 -0400
Received: from [IPV6:2a01:c22:a9da:fc00:e2d5:5eff:fe08:af96]
 (dynamic-2a01-0c22-a9da-fc00-e2d5-5eff-fe08-af96.c22.pool.telefonica.de
 [IPv6:2a01:c22:a9da:fc00:e2d5:5eff:fe08:af96]) (authenticated bits=0)
 by mx.myiq.de (8.15.2/8.15.2/Debian-22) with ESMTPSA id 281GiQmt564708
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 1 Sep 2022 18:44:29 +0200
Message-ID: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
Date: Thu, 1 Sep 2022 18:44:24 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.12.0
To: grub-devel@gnu.org
Content-Language: en-US
From: Marcel Langner <langner.marcel@myiq.de>
Subject: Slow(er) loading of Grub starting after commit 887f98f0d
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------fF7LTFVBE68kXIQrlWVx5N71"
Received-SPF: pass client-ip=2a01:4f8:c2c:62d1:f800::12;
 envelope-from=langner.marcel@myiq.de; helo=mx.myiq.de
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Sep 2022 16:53:18 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------fF7LTFVBE68kXIQrlWVx5N71
Content-Type: multipart/mixed; boundary="------------1k8QGzBVxIk50qda7hYBgeyL";
 protected-headers="v1"
From: Marcel Langner <langner.marcel@myiq.de>
To: grub-devel@gnu.org
Message-ID: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
Subject: Slow(er) loading of Grub starting after commit 887f98f0d

--------------1k8QGzBVxIk50qda7hYBgeyL
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGksDQpqdXN0IHN1YnNjcmliZWQgY29taW5nIGZyb20gYXJjaCBmb3J1bSANCihodHRwczov
L2Jicy5hcmNobGludXgub3JnL3ZpZXd0b3BpYy5waHA/aWQ9Mjc5MDA2KSB0byByZXBvcnQg
c2xvd2VyIA0KbG9hZGluZyBvZiBncnViIGFmdGVyIGNvbW1pdCA4ODdmOThmMGQuDQpUaGUg
YWRkaXRpb25hbCBkZWxheSBpcyBhcm91bmQgMjBzIGFuZCBoYXBwZW5zIHJpZ2h0IGFmdGVy
IEkgZ2V0IHRoZSANCm1lc3NhZ2UgU2xvdCAwIG9wZW5lZCAoYXMgSSBoYXZlIGEgbHVrcyBl
bmNyeXB0ZWQgcGFydGl0aW9uKSBhbmQgYWZ0ZXIgDQpzZWxlY3RpbmcgYSBtZW51IGVudHJ5
Lg0KIEZyb20gd2hhdCBJIGhhdmUgZmlndXJlZCBvdXQgYWxyZWFkeSBhIG5ldyB3YXkgb2Yg
YWxsb2NhdGluZyBtZW1vcnkgDQptb3JlIGR5bmFtaWNhbGx5IHdhcyBpbnRyb2R1Y2VkLg0K
U28gSSBwbGF5ZWQgYSBiaXQgd2l0aCB0aGUgY29kZSBhbmQgZmlndXJlZCBvdXQsIHRoYXQg
aW5jcmVhc2luZyB0aGUgDQpuZXdseSBpbnRyb2R1Y2VkIERFRkFVTFRfSEVBUF9TSVpFIHNw
ZWVkcyB1cCB0aGUgYm9vdCBwcm9jZXNzIGFnYWluLCANCnVudGlsIGl0IGhhcyByZWFjaGVk
IG5vIG5vdGljZWFibGUgY2hhbmdlIGZyb20gYmVmb3JlLiBBdCAyTUIgaXQgd2FzIA0KYWxy
ZWFkeSBmYXN0ZXIgbG9hZGluZywgYXQgNE1CIEkgY291bGQgbm90IHNlZSBhbnkgZGlmZmVy
ZW5jZSBmcm9tIA0KYmVmb3JlIHRoZSBjaGFuZ2UgYW55bW9yZS4NCg0KTXkgZ3Vlc3MgaXMg
dGhhdCB0aGUgbm93IGFkZGl0aW9uYWwgY2FsbHMgdG8gZ2V0IHRoZSBuZWVkZWQgbWVtb3J5
IHNsb3dzIA0KZG93biB0aGUgcHJvY2Vzcy4gTm90IGFsbCB1c2VycyB0aGF0IHJlcG9ydGVk
IGluIHRoZSBhcmNoIGZvcnVtIHNlZW0gdG8gDQpiZSBpbXBhY3RlZC4gSSBndWVzcyBpdCBk
ZXBlbmRzIG9uIHdoYXQgbW9kdWxlcyB0aGV5IHVzZSBhbmQgaG93IG11Y2ggDQptZW1vcnkg
aW50ZXJuYWxseSBpcyB1c2VkIGRlcGVuZGluZyBvbiB3aGF0IGlzIGluZGl2aWR1YWxseSBj
b25maWd1cmVkIA0KYW5kIGhvdyAoZS5nLiBlbmNyeXB0aW9uLCB0eXBlIG9mIHJvb3QgZnMu
Li4pLg0KDQpJIHVuZGVyc3Rvb2QgdGhlIGZvcm1lciBsb2dpYyBvZiBhbGxvY2F0aW9uIGlu
IGEgd2F5IHRoYXQgKGlmIG5lZWRlZCkgDQplaXRoZXIgYSBtYXhpbXVtIDEuNkdCIG9mIG1l
bW9yeSBpcyBhbGxvY2F0ZWQgb3IgMS80IG9mIHRoZSBpbnN0YWxsZWQgDQptZW1vcnkuIEZv
ciBteSBzeXN0ZW0gdGhlIG5ldyBjb2RlIG5vdyBzdGFydHMgYXQgMU1CIChpbnN0ZWFkIG9m
IG92ZXIgDQoxR0IpIGFuZCBuZWVkcyB0byB3b3JrIGl0cyB3YXkgdXAuDQpUaGlzIG5ldyB3
YXkgb2YgYWxsb2NhdGluZyBzZWVtcyB0byB0cnkgdG8gbm90IHNpbXBseSBjYW5jZWwgaWYg
YSBoYXJkIA0KY29kZWQgYWxsb2NhdGlvbiB2YWx1ZSBmYWlscyBidXQgc3RhcnRzIGF0IGEg
dmVyeSBsb3cgbWluaW11bSBhbmQgdHJpZXMgDQp1bnRpbCB0aGUgYXZhaWxhYmxlIHN5c3Rl
bSBtZW1vcnkgaXMgcmVhbGx5IGV4aGF1c3RlZC4gU28gYmFzaWNhbGx5IA0KdHJpZXMgdG8g
YWxzbyBzdXBwb3J0IGxvd2VyIG1lbW9yeSBzaXR1YXRpb25zIGJldHRlciBidXQgYXNzdW1p
bmcgYSANCm1pbmltdW0gb2YgMU1CLg0KU28gZmFyIG15IHVuZGVyc3RhbmRpbmcuDQoNCkFz
c3VtaW5nIG15IGZpbmRpbmdzIGNhbiBiZSBzdXBwb3J0ZWQgYnkgeW91LCBtYXliZSBhbiBh
ZGp1c3RlZCANCmFsbG9jYXRpb24gc2NoZW1lIHdoZXJlIDEvNCBvZiB0aGUgYXZhaWxhYmxl
IG1lbW9yeSBjYW4gYmUgdXNlZCBhcyB0aGUgDQpkZWZhdWx0IGFuZCBpZiB0aGlzIGlzIG5v
dCAxTUIgb25lIGNvdWxkIHN0aWxsIGNhbmNlbCBhbmQgdGhyb3cgZXJyb3JzPw0KDQpNYXJj
ZWwNCg0K

--------------1k8QGzBVxIk50qda7hYBgeyL--

--------------fF7LTFVBE68kXIQrlWVx5N71
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEENdilycmRgohNp+vH0cwTBDQrvuwFAmMQ4WgFAwAAAAAACgkQ0cwTBDQrvuzd
8Q/8DR+cuApixLO4TnVrusFpWpnHGgw9O3tdTySYg7W8Xae2fLBX5UYH97deo7zSAUS87wndViYg
aBQn3+WuXKbcdEmmVe8fyetgiNXBlFpmnCjnA0+LQx3YIR3hUfu0NrAtgEzj8IRXQkoc7bh83cQh
lOOQY2m/SbCpuwMdwYGAiAogbKBZH2SEJqFpEU4thHZE5YYd4vVBNCnTbC5SmAO8UziRFqs/1zuy
a5pXdv3tKz/pxOL7z3XwL/JvHf/Ap3T/X3sAFeFXVP+9qX1AaIgpghey0rpCEzH3MJodTCEqCq+j
kgeME1qUo6OsxjxexSoFPp06vbmOJQFpC8qV17BlI7qG+z4GU9AkP4KSlO6QNpEiTbuwDccS/xzS
qnVY4I1QWcpbZiqecng1MaPj2lKGS0teq//HAG2W0xVNbdHtdTpIEKFCtH1/7PvGp+l29Y//BH+z
qUlAXQUJlMx/HaBQRQgz+A8ovzQCl3icJheDCc0/zS9+F9L4DwpdRdqrsxrKJ1dbRKEWPVvk6jSz
TobECFcKQ1cNfBTDH/meq31Y+gNGgVdRBvtMoYnNh6D1tEHxkibFmLYcT6aNaN/uxDIdENE1ijqE
SKuqqQ8jeUGAWF1lXqOm1xAOOP3FZCTdHitaU9wjrB6SrwZk87Qrnrug8IgRiz4r+wgyLEiK3cRr
BBs=
=n3W6
-----END PGP SIGNATURE-----

--------------fF7LTFVBE68kXIQrlWVx5N71--

