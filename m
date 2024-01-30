Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 875A8C46CD2
	for <grub-devel@archiver.kernel.org>; Tue, 30 Jan 2024 19:35:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rUtt1-0007UE-NV; Tue, 30 Jan 2024 14:35:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1rUtsy-0007Te-NI
 for grub-devel@gnu.org; Tue, 30 Jan 2024 14:35:09 -0500
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1rUtsp-0006lK-Ok
 for grub-devel@gnu.org; Tue, 30 Jan 2024 14:35:08 -0500
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 39FDA107607A; Tue, 30 Jan 2024 22:34:42 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1706643284;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references:autocrypt;
 bh=727R3X0LJGLaYGFNQ2fbSL1XuscoJOdAz87tZU3CUdg=;
 b=Bxnu1kU4Jo1lPjTkJL3gSzi7jcLeo1Ku0EBECpcEPZkrmf+3wQByJLz9N/NprzqRW6EBdf
 hP5AaVS/19Qbtp4+na4aNrof3oRov88TwizsJl8tr07dt4yj/cL6REn+sG9HMh/Pi15he8
 9T9eMBpaXkXT6iXCQSULLecO2vozfWtr1J0Wh4CBt24UjUmlvra4MCdoXofEwvBGHiZpm7
 RGFLzNspIaUP32u4LEt6+OPPPcFivxuz8/W3QmJJL3ITTlje2X27kkb7YvlcLGKkfLUabJ
 HjMQadQ41bFdfsJI71nvvq6sc6PS4jy3fsUjNtB5DMsOgCVKhW8GgUHIc2a8bw==
Message-ID: <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>
Date: Tue, 30 Jan 2024 22:34:33 +0300
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
Content-Language: en-MW
To: Daniel Kiper <dkiper@net-space.pl>
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
 <20240129181654.qxp3wpdkcpdpqkvn@tomti.i.net-space.pl>
Autocrypt: addr=iam@valdikss.org.ru; keydata=
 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
 OEcVmRU/pw5/zoQyQg==
In-Reply-To: <20240129181654.qxp3wpdkcpdpqkvn@tomti.i.net-space.pl>
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=2a02:e00:ffe7:c::2;
 envelope-from=iam@valdikss.org.ru; helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
From: ValdikSS via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============0633368400285141664=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============0633368400285141664==
Content-Language: en-MW
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------GCYhJjtg66jggKU8uxKAVlVO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------GCYhJjtg66jggKU8uxKAVlVO
Content-Type: multipart/mixed; boundary="------------3NaUVn5yOI0FfdhB30Ho53zi";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
 <20240129181654.qxp3wpdkcpdpqkvn@tomti.i.net-space.pl>
In-Reply-To: <20240129181654.qxp3wpdkcpdpqkvn@tomti.i.net-space.pl>

--------------3NaUVn5yOI0FfdhB30Ho53zi
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SW5jcmVhc2UgdGhlIHZhbHVlIGZyb20gNjMgdG8gc3BlZWQgdXAgcmVhZGluZyBwcm9jZXNz
Lg0KDQpUaGlzIGNvbW1pdCBpbmNyZWFzZXMgdHdvIGxpbWl0czogdGhlIGxvdy1sZXZlbCBp
bnQgMTNoIHJlYWRpbmcgY29kZQ0KYW5kIGEgaGlnaC1sZXZlbCByZWFkaW5nIGNvZGUgd2l0
aCBkaXNrIGNhY2hlLg0KVGhlIGRpc2sgY2FjaGUgaW1wb3NlcyBhbiBvdmVyYWxsIGxpbWl0
YXRpb24gb2YgYSBoaWdoZXItbGF5ZXIgcmVhZGluZw0KY29kZS4gVGhlIG9yaWdpbmFsIGNv
bW1lbnQgcmVnYXJkaW5nIDE2SyBpcyBpbmNvcnJlY3QsIGl0IHdhcw0KNTEyPDw2ID0gMzI3
NjgsIGFuZCBub3cgaXQgaXMgNTEyPDw3ID0gNjU1MzYuDQoNCkFjY29yZGluZyB0byBbV2lr
aXBlZGlhXVsxXSBhbmQgW09TRGV2XVsyXSwgdGhlIHVwcGVyIHNhZmUgdmFsdWUgZm9yIExC
QQ0KcmVhZCB1c2luZyBJQk0vTVMgSU5UMTMgRXh0ZW5zaW9ucyBpcyAxMjcgc2VjdG9ycyBk
dWUgdG8gdGhlDQpsaW1pdGF0aW9ucyBvZiBzb21lIEJJT1Nlcy4NCkdSVUIgW2FscmVhZHkg
ZW5mb3JjZWRdWzNdIHRoZSBsaW1pdCwgYnV0IGl0IHdhcyBuby1vcCBkdWUgdG8gb3RoZXIN
CmNvbnN0cmFpbnRzLiBUaGlzIHZhbHVlIGlzIGFsc28gdXNlZCBpbiBbc3lzbGludXhdWzRd
Lg0KDQpBcyB3ZSdyZSBub3cgcmVhZGluZyB1cCB0byAxMjcgc2VjdG9ycyBvZiA1MTIgYnl0
ZXMsIHdlIG5lZWQgdG8gYmUgYWJsZQ0KdG8gc3RvcmUgaW4gdGhlIGNhY2hlIHVwIHRvIDY1
MDI0IGJ5dGVzLiBXaXRob3V0IHRoaXMgY2hhbmdlLCBHUlVCDQp3b3VsZG4ndCB0cnkgdG8g
cmVhZCBtb3JlIHRoYW4gNjQgc2VjdG9ycyBhdCBvbmNlDQooZXZlbiBpZiB0aGUgbG93ZXIg
cmVhZGluZyBsYXllciBhbGxvd3MgaXQpLg0KDQpbMV06IA0KaHR0cHM6Ly9lbi53aWtpcGVk
aWEub3JnL3dpa2kvSU5UXzEzSCNJTlRfMTNoX0FIPTQyaDpfRXh0ZW5kZWRfUmVhZF9TZWN0
b3JzX0Zyb21fRHJpdmUNClsyXTogDQpodHRwczovL3dpa2kub3NkZXYub3JnL0Rpc2tfYWNj
ZXNzX3VzaW5nX3RoZV9CSU9TXyhJTlRfMTNoKSNMQkFfaW5fRXh0ZW5kZWRfTW9kZQ0KWzNd
OiANCmh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5vcmcvY2dpdC9ncnViLmdpdC90cmVlL2dy
dWItY29yZS9kaXNrL2kzODYvcGMvYmlvc2Rpc2suYz9oPWdydWItMi4xMi1yYzEjbjQzMA0K
WzRdOiANCmh0dHBzOi8vcmVwby5vci5jei9zeXNsaW51eC5naXQvYmxvYi9yZWZzL3RhZ3Mv
c3lzbGludXgtNi4wMzovY29yZS9mcy9kaXNraW9fYmlvcy5jI2wzNDkNCg0KU2lnbmVkLW9m
Zi1ieTogVmFsZGlrU1MgPGlhbUB2YWxkaWtzcy5vcmcucnU+DQotLS0NCiAgaW5jbHVkZS9n
cnViL2Rpc2suaCB8IDYgKysrLS0tDQogIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMo
KyksIDMgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGlzay5o
IGIvaW5jbHVkZS9ncnViL2Rpc2suaA0KaW5kZXggZmJmMjNkZjdmLi44YmY2YzEzNDYgMTAw
NjQ0DQotLS0gYS9pbmNsdWRlL2dydWIvZGlzay5oDQorKysgYi9pbmNsdWRlL2dydWIvZGlz
ay5oDQpAQCAtMTg0LDE0ICsxODQsMTQgQEAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9kaXNrX21l
bWJlcmxpc3QgDQoqZ3J1Yl9kaXNrX21lbWJlcmxpc3RfdDsNCiAgI2RlZmluZSBHUlVCX01E
UkFJRF9NQVhfRElTS1MJNDA5Ng0KDQogIC8qIFRoZSBzaXplIG9mIGEgZGlzayBjYWNoZSBp
biA1MTJCIHVuaXRzLiBNdXN0IGJlIGF0IGxlYXN0IGFzIGJpZyBhcyB0aGUNCi0gICBsYXJn
ZXN0IHN1cHBvcnRlZCBzZWN0b3Igc2l6ZSwgY3VycmVudGx5IDE2Sy4gICovDQotI2RlZmlu
ZSBHUlVCX0RJU0tfQ0FDSEVfQklUUwk2DQorICAgbGFyZ2VzdCBzdXBwb3J0ZWQgc2VjdG9y
IHNpemUsIGN1cnJlbnRseSA2NEsuICAqLw0KKyNkZWZpbmUgR1JVQl9ESVNLX0NBQ0hFX0JJ
VFMJNw0KICAjZGVmaW5lIEdSVUJfRElTS19DQUNIRV9TSVpFCSgxIDw8IEdSVUJfRElTS19D
QUNIRV9CSVRTKQ0KDQogICNkZWZpbmUgR1JVQl9ESVNLX01BWF9NQVhfQUdHTE9NRVJBVEUg
KCgxIDw8ICgzMCAtIA0KR1JVQl9ESVNLX0NBQ0hFX0JJVFMgLSBHUlVCX0RJU0tfU0VDVE9S
X0JJVFMpKSAtIDEpDQoNCiAgLyogTWF4aW11bSBudW1iZXIgb2Ygc2VjdG9ycyB0byByZWFk
IGluIExCQSBtb2RlIGF0IG9uY2UuICovDQotI2RlZmluZSBHUlVCX0RJU0tfTUFYX0xCQV9T
RUNUT1JTIDYzDQorI2RlZmluZSBHUlVCX0RJU0tfTUFYX0xCQV9TRUNUT1JTIDEyNw0KDQog
IC8qIFJldHVybiB2YWx1ZSBvZiBncnViX2Rpc2tfbmF0aXZlX3NlY3RvcnMoKSBpbiBjYXNl
IGRpc2sgc2l6ZSBpcyANCnVua25vd24uICovDQogICNkZWZpbmUgR1JVQl9ESVNLX1NJWkVf
VU5LTk9XTgkgMHhmZmZmZmZmZmZmZmZmZmZmVUxMDQotLSANCjIuNDMuMA0KDQo=

--------------3NaUVn5yOI0FfdhB30Ho53zi--

--------------GCYhJjtg66jggKU8uxKAVlVO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmW5T0kFAwAAAAAACgkQXNcgLu+I93JZ
CQ/9GEjXOR7hMiWbSmMnH6FwB78Yp7y5oNwc6yB1ZhZcMaIVXXUcbE0+SnGtyx2pnuJdb1W42OR0
gyNWvE0ut/8uBVEvU9TjIWeRxK6H2Qu6IAL4R2twXXxRzEU4fE5IwSJLGdDfHdVgEnygHGm/pGE6
8JGvnBSj1jtuTsP6QqFe8BGX88hz+dU3M7C5vxACyqn4cHXwT7cqhl9taLDE78wKdqi9gMJEkJs/
kmNCev2BU0KU7oo6Nqa0lt6OsmzCHzQOf7lqVsUKFkfho7jMjqARufQq6GbFXsVdzWpthacEUa7j
HN2dudz54gGOqL72kAfqUTp2WiPx22Vg94wO/5uZBzssHiY1PxDFEIkh3Nl6TBqRaJ4hY0frHvFr
1H4O3I+Dvm3f5cIeUTxZYKPPC4W0qUFnkOpgx9eKCakNc/GTNxldeC4oifGGj3THLALEFox1ZAEs
K/4wpj/O6q2oQzG8AOWc7mpJ/o9xS23DunLefB1XrIsJqwnJahPXS7tD9KEOrvpyojvDSn9CsAMw
CRSFnd4KXol5Zjeo4Q4g7/OTiaPmEIYvZkU4Tq/NXVKDWNN8NEAQY6QCDKgOsYuzg9C7HvYfJYBw
vLKYtOYZQJ/RULH0i6NHtjLnpCVD2jQQEQAjyL30n6XJorPHFxCg0+SC+xhOWlt8/8Ymp9JlLQo1
KBU=
=p5V5
-----END PGP SIGNATURE-----

--------------GCYhJjtg66jggKU8uxKAVlVO--


--===============0633368400285141664==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0633368400285141664==--

