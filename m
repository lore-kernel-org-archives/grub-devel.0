Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8php-000516-7C
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 18:08:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <antiz@archlinux.org>)
 id 1q8oWz-0000m6-UW
 for grub-devel@gnu.org; Mon, 12 Jun 2023 16:52:54 -0400
Received: from mail.archlinux.org ([2a01:4f9:c010:3052::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <antiz@archlinux.org>)
 id 1q8oWx-000545-Ku
 for grub-devel@gnu.org; Mon, 12 Jun 2023 16:52:53 -0400
Message-ID: <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1686603166;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=EJ5D/sJxnEyyiDuvKlf3kXtojY/la2m1ihA+dLE+Z0Y=;
 b=zMLBOPOPiW00K1YkIyixaDy8Hv9i0gUaHUcetGqTYcQVpI3uj6kZN7N8IZZPl5bsDM19if
 jBxQSTh6bE6lVgCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1686603166;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=EJ5D/sJxnEyyiDuvKlf3kXtojY/la2m1ihA+dLE+Z0Y=;
 b=V4NMBNFTKmoB405dXHmPOt8gyVNIeBpEk69oIPdKhLOCS+Xa8Z0QX8WU8xVdBOBJDMVV29
 ASX9AVeIkYsWf+na81jkdlJo7DR006Z851DJAWCqMJmazterOgs5ys/+GV87+BULvCbPpd
 SWiz4Q9CD1puCkgBAhitFMrEbrzsat9LEFCiHbfV2cwZUKQ77gG6h4enLcLxdlJoB4l9Vn
 lKcpN+XTBvITcoQgIWmqv0jTm6VDd8QXM3YOvJzAfnenjL5jLr7ZoiFsYNYrcLL7ccIO49
 d6Xve3PdZ417eXiygHP73x0ukVmBwf+mBkxy7S8+iYoRdCZDw0+rBfhsxnPnTQ3yj1UL1n
 41D3gnSSTRy0SCZbT6K8pZLvve+GPMz9ugZ0D1Nin0yAcI+F9Jz+rZO1T506Awwp8I2gzw
 e7bGGfjEVAirjoVPUr4Deg52xRdasSQrs2koeVdCnJD4yVg2u3cy05YL7JYE/SCDH5rlYU
 4ta//iehaUJZ4oS9P2Wkhw0aESs7IKK5pHkC/DoJ2smGsiI3ch9w7AP+b0WkSIkm9+7u4q
 KLUZ51EFC711fvcRZAtbYvKpoFdZe1DBn9AHJDw26p4kgaLmn9k+ILt3YYWC+OXcn6+/2y
 u8R39pU10cv6l7uxt88eCyv8jmt1no92zr+beE2Twq2EUnwtranQY=
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=antiz smtp.mailfrom=antiz@archlinux.org
Date: Mon, 12 Jun 2023 22:53:09 +0200
MIME-Version: 1.0
To: Daniel Kiper <daniel.kiper@oracle.com>, Christian Hesse <list@eworm.de>
Cc: Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
Content-Language: en-US, fr
From: Robin Candau <antiz@archlinux.org>
Autocrypt: addr=antiz@archlinux.org; keydata=
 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
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
In-Reply-To: <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------zg7TvaSmaPCoZuFpoIgKBQoQ"
Received-SPF: pass client-ip=2a01:4f9:c010:3052::1;
 envelope-from=antiz@archlinux.org; helo=mail.archlinux.org
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01, URI_DOTEDU=1.999 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 12 Jun 2023 18:08:07 -0400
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
X-List-Received-Date: Mon, 12 Jun 2023 20:52:54 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------zg7TvaSmaPCoZuFpoIgKBQoQ
Content-Type: multipart/mixed; boundary="------------j6gGN9K0KwTOpxDIUvaTjyV8";
 protected-headers="v1"
From: Robin Candau <antiz@archlinux.org>
To: Daniel Kiper <daniel.kiper@oracle.com>, Christian Hesse <list@eworm.de>
Cc: Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Message-ID: <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
In-Reply-To: <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>

--------------j6gGN9K0KwTOpxDIUvaTjyV8
Content-Type: multipart/mixed; boundary="------------QGd009k8SI4csrSBMsVSJxUm"

--------------QGd009k8SI4csrSBMsVSJxUm
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTIvMDYvMjAyMyDDoCAyMTowNSwgRGFuaWVsIEtpcGVyIGEgw6ljcml0wqA6DQo+IE9u
IE1vbiwgSnVuIDEyLCAyMDIzIGF0IDA3OjE5OjUzUE0gKzAyMDAsIENocmlzdGlhbiBIZXNz
ZSB3cm90ZToNCj4+IEFyZCBCaWVzaGV1dmVsIDxhcmRiQGtlcm5lbC5vcmc+IG9uIFR1ZSwg
MjAyMy8wNS8yMyAxNzozMToNCj4+PiBOb3cgdGhhdCBHQ0MgY2FuIGdlbmVyYXRlIGZ1bmN0
aW9uIGNhbGxzIHVzaW5nIHRoZSBjb3JyZWN0IGNhbGxpbmcNCj4+PiBjb252ZW50aW9uIGZv
ciB1cywgd2UgY2FuIHN0b3AgdXNpbmcgdGhlIGVmaV9jYWxsX1hYICgpIHdyYXBwZXJzLCBh
bmQNCj4+PiBqdXN0IGRlcmVmZXJlbmNlIHRoZSBmdW5jdGlvbiBwb2ludGVycyBkaXJlY3Rs
eS4NCj4+Pg0KPj4+IFRoaXMgYXZvaWRzIHRoZSB1bnR5cGVkIHZhcmlhZGljIHdyYXBwZXIg
cm91dGluZXMsIHdoaWNoIG1lYW5zIGJldHRlcg0KPj4+IHR5cGUgY2hlY2tpbmcgZm9yIHRo
ZSBtZXRob2QgY2FsbHMuDQo+PiBCdWlsZGluZyBhbiBBcmNoIHBhY2thZ2UgZnJvbSBjdXJy
ZW50IGdpdCBtYXN0ZXIgbWFrZXMgdGhlIHN5c3RlbSB1bmJvb3RhYmxlDQo+PiB3aXRoIGp1
c3QgYSBibGFjayBzY3JlZW4uIFdlIGRpZCBiaXNjZWN0IHRoaXMgYW5kIGZvdW5kIHRoaXMg
Y29tbWl0DQo+PiAoYmI0YWE2ZTA2ZWUzODc3MTEwYTFkYzBlYjBkNzY2ZmZhYzk3ODk5MyBp
biBtYXN0ZXIpIHRvIGJlIHRoZSBmaXJzdCBiYWQgb25lLg0KPj4NCj4+IEFzIGdjYyBpcyBt
ZW50aW9uZWQgaW4gdGhlIGNvbW1pdCBtZXNzYWdlLi4uIFdlIGFyZSBidWlsZGluZyB3aXRo
IGdjYw0KPj4gMTMuMS4xLTEuIEFueSBpZGVhIHdoYXQgaXMgZ29pbmcgb24gaGVyZT8NCj4g
Q291bGQgeW91IHByb3ZpZGUgdXMgbW9yZSBkZXRhaWxzPyBPbiB3aGljaCBhcmNoaXRlY3R1
cmUvdGFyZ2V0IGRvDQo+IHlvdSBydW4gdGVzdHM/IERvZXMgR1JVQiBzdGFydD8gSWYgeWVz
IHdoaWNoIGtlcm5lbCB2ZXJzaW9uIGRvIHlvdQ0KPiB0cnkgdG8gYm9vdD8gQ291bGQgeW91
IHNlbmQgdXMgYSBsaW5rIHRvIHRoZSBHUlVCIGFuZCBrZXJuZWwgcGFja2FnZXMNCj4gYW5k
IHNvdXJjZXM/IEV0Yy4uLg0KPg0KPiBEYW5pZWwNCg0KSGksDQoNClRlc3RzIGhhdmUgYmVl
biByYW4gb24gYSB4ODZfNjQgbGFwdG9wIChidXQgdGhlIGlzc3VlIGhhcyBiZWVuIA0KcmVw
cm9kdWNlZCBvbiBzZXZlcmFsIG90aGVyIHg4Nl82NCBtYWNoaW5lcykuIEdSVUIgZG9lcyBu
b3Qgc3RhcnQsIHdlIA0KZG9uJ3QgZXZlbiByZWFjaCB0aGUgR1JVQiBtZW51LCBub3RoaW5n
IG1vcmUgdGhhbiBhIGJsYWNrIHNjcmVlbiBhdCBib290Lg0KVGhlIGtlcm5lbCB3ZSdyZSB0
cnlpbmcgdG8gYm9vdCBpcyBgbGludXggNi4zLjctYXJjaDEtMWAgWzFdIChwYWNrYWdlIA0K
WzJdKSwgYnV0IEkgZG91YnQgdGhlIGtlcm5lbCBpdHNlbGYgaXMgaW4gY2F1c2UgYXMgd2Un
cmUgYWJsZSB0byBib290IGl0IA0Kd2l0aCBhIEdSVUIgcGFja2FnZSBidWlsdCB3aXRob3V0
IHRoZSANCmJiNGFhNmUwNmVlMzg3NzExMGExZGMwZWIwZDc2NmZmYWM5Nzg5OTMgY29tbWl0
LiBIZXJlJ3MgYSB3b3JraW5nIEdSVUIgDQpwYWNrYWdlIFszXSBhbmQgYSBmYXVsdHkgb25l
IFs0XS4NClNvdXJjZXMgYXJlIHRha2VuIGZyb20gaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251
Lm9yZy9naXQvZ3J1Yi5naXQgWzVdLg0KDQpJIHJlbWFpbiBhdmFpbGFibGUgaWYgeW91IG5l
ZWQgc3BlY2lmaWMgdGVzdHMgb3IgYWRkaXRpb25hbCBpbmZvcm1hdGlvbi4NCg0KWzFdIGh0
dHBzOi8vYXJjaGxpbnV4Lm9yZy9wYWNrYWdlcy9jb3JlL3g4Nl82NC9saW51eC8NClsyXSAN
Cmh0dHA6Ly93d3cuZ3RsaWIuZ2F0ZWNoLmVkdS9wdWIvYXJjaGxpbnV4L2NvcmUvb3MveDg2
XzY0L2xpbnV4LTYuMy43LmFyY2gxLTEteDg2XzY0LnBrZy50YXIuenN0DQpbM10gDQpodHRw
czovL3BrZ2J1aWxkLmNvbS9+ZXdvcm0vZ3J1Yi9ncnViLTI6Mi4wNi5yNTM1Lmc2YTA4MGI5
Y2QtMi14ODZfNjQucGtnLnRhci56c3QNCls0XSANCmh0dHBzOi8vcGtnYnVpbGQuY29tL35l
d29ybS9ncnViL2dydWItMjoyLjA2LnI1NTQuZ2MwMTZhOTY5ZC0yLXg4Nl82NC5wa2cudGFy
LnpzdA0KWzVdIA0KaHR0cHM6Ly9naXRsYWIuYXJjaGxpbnV4Lm9yZy9hcmNobGludXgvcGFj
a2FnaW5nL3BhY2thZ2VzL2dydWIvLS9ibG9iL21haW4vUEtHQlVJTEQjTDYwDQoNCi0tIA0K
UmVnYXJkcywNClJvYmluIENhbmRhdSAvIEFudGl6DQoNCg==
--------------QGd009k8SI4csrSBMsVSJxUm
Content-Type: application/pgp-keys; name="OpenPGP_0xFDC3040B92ACA748.asc"
Content-Disposition: attachment; filename="OpenPGP_0xFDC3040B92ACA748.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
s4ZSrdhY1YEifw=3D=3D
=3Di8fF
-----END PGP PUBLIC KEY BLOCK-----

--------------QGd009k8SI4csrSBMsVSJxUm--

--------------j6gGN9K0KwTOpxDIUvaTjyV8--

--------------zg7TvaSmaPCoZuFpoIgKBQoQ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEJipY7GxR9+o5Wy4t/cMEC5Ksp0gFAmSHhbUFAwAAAAAACgkQ/cMEC5Ksp0jr
TxAAlRSN1uJWUKY8ykFQK3DtYUZx5YmIb2ckDPCTQrlcj/hRp0bqXYB74hhDyHwS8+kMFlWsHiuR
8AtPk8+coBTdTX9aaJOTSFHqUoPQxJQxTnzOCikULakheSqGNI1SQ9vvCPnVNWooAZj4lC+vd8lt
5gGKgssc65dI9sOZ6gjc9JmTYxfqIW8yo0FYqcMYg+nfau4HUhksYJ9GwDFfjEzdDVoqgMnd9gz3
U8fWhSZM5bIAjVY+YX25j5d/bql/NzGQcy/Iy8ecEnLQ4JsXD9oiJmBjC2FPmpZHrxy7JV3vezJu
hGtBm0eIcEK7dIJZAmOaYqETwTKkJbJlceQDyRf4jjMF/WUO6qglrx28ZQuLokhV3H3FGseu7GcC
P6kCHL9x+cpAds01EaURYRw8mB9+PhfBhMoAm4f2CrMKUW0+qpfRogJiSQYjOLltboc6iH2PUVqH
bCQqrGzi5SAdw9v64nQr1uEZsUSEDzHeNa+mVlAFNK2L3zoLxIPe1wrw0NEcLP/MmiUHpzNuuWUI
pICMcudYJvEA6MpAAvaa4eUn5vH+DZNgdQgpMr4HdFyytva4ILX+qlFiTf694EykcKYub2PO/dPz
0XW/ZXbf+INdVExI3y/NCCXBLy1f6jIs6oQR/X1f31ahQ1cZKSKY3W+SXlIcQhAGh7VBi2Gi4SeY
W30=
=0Vuk
-----END PGP SIGNATURE-----

--------------zg7TvaSmaPCoZuFpoIgKBQoQ--

