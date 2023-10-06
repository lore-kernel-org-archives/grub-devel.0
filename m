Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1FA1E81E1B
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 16:25:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qone1-0005eK-Lr; Fri, 06 Oct 2023 12:25:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qone0-0005e4-E5
 for grub-devel@gnu.org; Fri, 06 Oct 2023 12:25:40 -0400
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qondv-0005wL-C6
 for grub-devel@gnu.org; Fri, 06 Oct 2023 12:25:39 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5DC68DCE8C7; Fri,  6 Oct 2023 19:24:21 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696609464;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=pPrwi5qQO3mMdFS8pi35SP0dP+fGvmcZ3w7fLnVo5i0=;
 b=RWhphfozlwinV1hOpR3CmcQgrdo+kFhx9FVJOlO669oMklwwPouQr2/F3qJZK+F9VRWNrb
 eD2qjDi5dth3DhLZgZeEeSpoYtEqpg0t/+s7H0g3416WfujmJxMuOnQW4mbLRP2LCi+Jzq
 CDg7wQZjceo8VA5Lk0NpyC6QSAEZyMlNSMib5dVcL929luq2VOBpPR8WyyCia+KZePwa3o
 GLyQEUJ+TiTl/gdtSjbv+8WtmtLlH+XW1vz7InAmzbu7aKoQMDpiMjbCvhh5Srraj5roIB
 tEcleTe2h9byPjcDfvPZFO247P2QN/CkdF7JF5ZFgJokX+PzWlKx67DcdQ9pPw==
Message-ID: <96635f88-3d2f-02af-1b81-b0d48b1970c2@valdikss.org.ru>
Date: Fri, 6 Oct 2023 19:24:11 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Content-Language: en-US, ru-RU
To: development@efficientek.com
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
In-Reply-To: <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=2a02:e00:ffe7:c::2;
 envelope-from=iam@valdikss.org.ru; helo=mail.valdk.tel
X-Spam_score_int: -48
X-Spam_score: -4.9
X-Spam_bar: ----
X-Spam_report: (-4.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-2.797,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: ValdikSS via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============8339028989653099042=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============8339028989653099042==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------PpK550Usyc0fRZjy2hoHKOV3"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------PpK550Usyc0fRZjy2hoHKOV3
Content-Type: multipart/mixed; boundary="------------FkquyNyXpnoe5r2sBP0MPIr3";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: development@efficientek.com
Cc: grub-devel@gnu.org
Message-ID: <96635f88-3d2f-02af-1b81-b0d48b1970c2@valdikss.org.ru>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
In-Reply-To: <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>

--------------FkquyNyXpnoe5r2sBP0MPIr3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDUuMTAuMjAyMyAyMjowOSwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6DQo+PiBHUlVCMiBs
aW1pdHMgbnVtYmVyIG9mIHNlY3RvcnMgcmVhZCBhdCBvbmNlIGluIExCQSBtb2RlIHRvIHRo
ZQ0KPj4gbnVtYmVyIHJlcG9ydGVkIGluIENIUyBkaXNrIGdlb21ldHJ5IGJ5IEJJT1MuDQo+
PiBUaGlzIGlzIHVubmVjZXNzYXJ5LCBhcyBJQk0vTVMgSU5UMTMgRXh0ZW5zaW9ucyBhbGxv
d3MgcmVhZGluZw0KPj4gdXAgdG8gMTI3IHNlY3RvcnMgaW4gYSBzaW5nbGUgY2FsbC4NCj4g
DQo+IFBsZWFzZSBwcm92aWRlIG1vcmUgZG9jdW1lbnRhdGlvbiBmb3IgdGhpcy4gV2lraXBl
ZGlhWzFdIHN1Z2dlc3RzIHRoYXQNCj4gSUJNL01TIElOVDEzIEV4dGVuc2lvbnMgYWxsb3dz
IHJlYWRpbmcgdXAgdG8gNjRLIHNlY3RvcnMgaW4gYSBzaW5nbGUNCj4gY2FsbC4gQnV0IHRo
YXQgInNvbWUgUGhvZW5peCBCSU9TZXMgYXJlIGxpbWl0ZWQgdG8gYSBtYXhpbXVtIG9mIDEy
Nw0KPiBzZWN0b3JzIi4gU28gdGhlIGFib3ZlIHNlZW1zIG1pc2xlYWRpbmcuDQoNClJlcGhy
YXNlZCBhcyAidXBwZXIgc2FmZSB2YWx1ZSBmb3IgTEJBIHJlYWQiLiBDaGVjayB2Mi4NCg0K
Pj4NCj4+IFRoaXMgZml4ZXMgZ3JlYXRseSBpbmNyZWFzZWQgYm9vdCB0aW1lcyBvbiBXWVNF
IEMxMExFIHg4NiB0aGluDQo+PiBjbGllbnQgd2l0aCBQaG9lbml4IGJpb3MuDQo+Pg0KPj4g
U2VlOiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAy
My0wNy9tc2cwMDAwMS5odG1sDQo+IA0KPiBGaXJzdCwgdGhpcyBzZWVtcyByaXNreSB0byBt
ZSB0byBiZSBhZGRlZCBmb3IgdGhlIHJlbGVhc2UuICBXaHkgZG8gd2UNCj4gYmVsaWV2ZSB0
aGF0IHNvbWUgb3RoZXIgYmlvcyBkb2Vzbid0IGhhdmUgYSBsaW1pdCBsZXNzIHRoYW4gMTI3
Pw0KDQpJJ3ZlIGNoZWNrZWQgV2lraXBlZGlhIGFuZCBPU0RldiwgYXMgd2VsbCBhcyBSdXNz
aWFuIGZvcnVtIChkb24ndCANCnJlbWVtYmVyIHdoaWNoKSwgYW5kIHRlc3RlZCBvbiB0d28g
b2YgbXkgb2xkIG1hY2hpbmVzIHdpdGggUGhvZW5peCBhbmQgDQpBd2FyZCBCSU9TLg0KDQpz
eXNsaW51eCBhbHNvIGxpbWl0cyB0byAxMjcgaWYgRUJJT1MgaXMgZGV0ZWN0ZWQ6DQoNCiAg
ICAgICAgIGhhcmRfbWF4X3RyYW5zZmVyID0gNjM7DQogICAgICAgICAuLi4NCiAgICAgICAg
IGlmICghKG9yZWcuZWZsYWdzLmwgJiBFRkxBR1NfQ0YpICYmDQogICAgICAgICAgICAgb3Jl
Zy5lYngud1swXSA9PSAweGFhNTUgJiYgKG9yZWcuZWN4LmJbMF0gJiAxKSkgew0KICAgICAg
ICAgICAgIGViaW9zID0gdHJ1ZTsNCiAgICAgICAgICAgICBoYXJkX21heF90cmFuc2ZlciA9
IDEyNzsNCg0KaHR0cHM6Ly9naXRodWIuY29tL2dlbmVDL3N5c2xpbnV4L2Jsb2IvNWU0MjY1
MzIyMTBiYjgzMGQyZDc0MjZlYjhkOGMxNTRkOWRmY2JhNi9jb3JlL2ZzL2Rpc2tpb19iaW9z
LmMjTDM0OQ0KDQpUaGF0J3Mgd2h5IEkgYXNzdW1lIGl0IHNob3VsZCBiZSBzYWZlIHRvIGVu
YWJsZS4NCg0KPiANCj4gQWxzbywgYmFzZWQgb24gcmVhZGluZyB0aGUgZW1haWwgaW4gdGhl
IGxpbmsgYWJvdmUsIGFtIEkgY29ycmVjdCBpbg0KPiBjb25jbHVkaW5nIHRoYXQgeW91ciBi
aW9zIHNldCB0aGUgQ0hTIHZhbHVlcyByZXR1cm5lZCBpbg0KPiBncnViX2Jpb3NkaXNrX3J3
X2ludDEzX2V4dGVuc2lvbnMoKSBmcm9tIHRoZSB2YWx1ZXMgaW4gdGhlIE1CUj8NCg0KWWVz
LCB0aGlzIGlzIGNvcnJlY3QuDQoNCj4gDQo+IEdsZW5uDQo+IA0KPiBbMV0NCj4gaHR0cHM6
Ly9lbi53aWtpcGVkaWEub3JnL3dpa2kvSU5UXzEzSCNJTlRfMTNoX0FIPTQyaDpfRXh0ZW5k
ZWRfUmVhZF9TZWN0b3JzX0Zyb21fRHJpdmUNCg==

--------------FkquyNyXpnoe5r2sBP0MPIr3--

--------------PpK550Usyc0fRZjy2hoHKOV3
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgNKsFAwAAAAAACgkQXNcgLu+I93KG
Tg//W2u+O9R+NU0khZCvoMfLC62rkLxPX4nI5yx5GNJXs4bCH0iXVpnw1OZm1PfpiwnqTEv4g+Vi
2tylkkC4xBkG7iCh1JyOTOIX9rW5iwhnYyccM8fp+hlDNa8IIcyE+KDiY5avM8N7dD9uAxvLmItf
RepTeeUomqGaY+sBOPlwIuUOVUzNiI/ogblAwNH4m81p38pvvlnIko1IyKC/r17E4TkLI97xS4Fj
EK+Y3y/EunZiyBJ3B8zUYFAp3WWAvPY74OC4DJdP34HJWbuqEgequTI/wkuY7B0WpJx9aPMHgRBi
NwN+cC/wOortaWCBk7TGDfsinh1deVEu4+f8CxBzXtvoX6vchZ3cU9GqFPZPhIjzoeKuo5UOL1WU
2xhfL1VxDX9TVbs76WQ/lf+aCSm7pEIZtpERHFsyisnZwJIvP1nDRooQngCB+HCbIzqAqiO/lYa+
tu7jY1OzfXwzRCLIn009s1fEeC+MSx1EOfdLFPzQAqfYWvkqAcvoIkT0nqem0f7EwqTQfHZW4I/w
MCWo+DanLfwtLsOB81NSmbe7uvvwO2ah7tZKvLT0tl3oo/sN+fnLsGs5IqVoU7VoFZ8xOWI5cESS
o6FiIntMH7eKiHNILr2VEWWBgZt4DgeDCVbIsPbK7Olw5Og25PlkxhMpYSyApmfMtreSpwiGCfTL
Y3I=
=53FJ
-----END PGP SIGNATURE-----

--------------PpK550Usyc0fRZjy2hoHKOV3--


--===============8339028989653099042==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8339028989653099042==--

