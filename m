Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4245E81E17
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 16:42:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qontr-0005oj-JD; Fri, 06 Oct 2023 12:42:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qontn-0005fl-3p
 for grub-devel@gnu.org; Fri, 06 Oct 2023 12:41:59 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qontj-00022z-TA
 for grub-devel@gnu.org; Fri, 06 Oct 2023 12:41:58 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 43965DCE9FA; Fri,  6 Oct 2023 19:41:48 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696610510;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=Fgl/Nge5jymVTDip+QuJmEJ9QKeGU4KPHFaOFsJtwso=;
 b=4mlTKOpjt4aXkpnUYpj4o0IAP8x9DVWMsSlILZo0kFyPQiFmnJi13sX0tE4cD/6IPHP38N
 0oQKLykrUGchHnMutPI6aRmuFbZOc9VtYjn1ZmA27CRYgMCIxigM6TGodqoeRpgC8QDglG
 bpXA4QHC77OEi3t9TP9SD6Loc2Tqwmz7ziOwfqwA+DizpYr1kt+OO4n25qfRvW27ymwl4H
 ewh5BF//m2YRSSDXPlfFXjWs1ZAUa/8am6qUAROREq8nyKgvH+HwEoxxgOzsE4nCXozeDX
 IXXlH4pII1346aAEHNgjRpIH/I/SY1fLv2UscOadSd8zW4ahtNzWb00zW7mPHw==
Message-ID: <c7bf8805-4697-3911-be20-b5c129d64556@valdikss.org.ru>
Date: Fri, 6 Oct 2023 19:41:46 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH 2/2] disk: increase sector size up to 127 for LBA reads
Content-Language: en-US, ru-RU
To: development@efficientek.com
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20230706214750.74065-3-iam@valdikss.org.ru>
 <20231005141111.1827bf01@crass-HP-ZBook-15-G2>
In-Reply-To: <20231005141111.1827bf01@crass-HP-ZBook-15-G2>
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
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
Cc: ValdikSS <iam@valdikss.org.ru>,
 ValdikSS via Grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5835125494367807596=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============5835125494367807596==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------7Zke9NL3R5v2dJkeU1mddiA0"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------7Zke9NL3R5v2dJkeU1mddiA0
Content-Type: multipart/mixed; boundary="------------Glw740a0kq93DiL8qwxRg1tT";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: development@efficientek.com
Cc: ValdikSS via Grub-devel <grub-devel@gnu.org>
Message-ID: <c7bf8805-4697-3911-be20-b5c129d64556@valdikss.org.ru>
Subject: Re: [PATCH 2/2] disk: increase sector size up to 127 for LBA reads
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20230706214750.74065-3-iam@valdikss.org.ru>
 <20231005141111.1827bf01@crass-HP-ZBook-15-G2>
In-Reply-To: <20231005141111.1827bf01@crass-HP-ZBook-15-G2>

--------------Glw740a0kq93DiL8qwxRg1tT
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDUuMTAuMjAyMyAyMjoxMSwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6DQo+PiBBY2NvcmRp
bmcgdG8gV2lraXBlZGlhIGFuZCB2YXJpb3VzIHNvdXJjZXMsIHRoZSByZWNvbW1lbmRlZA0K
Pj4gdmFsdWUgZm9yIExCQSByZWFkIHVzaW5nIElCTS9NUyBJTlQxMyBFeHRlbnNpb25zIGlz
IDEyNyBzZWN0b3JzLg0KPiANCj4gUGxlYXNlIGNpdGUgcmVmZXJlbmNlcy4gSSdtIG5vdCBz
ZWVpbmcgdGhhdCBvbiBXaWtpcGVkaWEgb3Igb3NkZXYub3JnLg0KPiBJIGRvIHNlZSB3aGVy
ZSBXaWtpcGVkaWEgc2F5cyB0aGF0IHNvbWUgUGhvZW5peCBiaW9zZXMgYXJlIGxpbWl0ZWQg
dG8gYQ0KPiBtYXhpbXVtIG9mIDEyNyBzZWN0b3JzLCBidXQgSSdtIG5vdCBzdXJlIHRoYXQn
cyBhIHJlY29tbWVuZGF0aW9uLg0KDQpEb25lLCBjaGVjayB2Mi4gQWxzbyBjaGVja2VkIHN5
c2xpbnV4IGNvZGUsIHRoZXkgYWxzbyBoYXZlIDEyNy4NCg0KPj4gLS0tDQo+PiAgIGluY2x1
ZGUvZ3J1Yi9kaXNrLmggfCA2ICsrKy0tLQ0KPj4gICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPj4NCj4+IGRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvZGlzay5oIGIvaW5jbHVkZS9ncnViL2Rpc2suaA0KPj4gaW5kZXggYmUwMzJhNzJj
Li42MDhkZWIwMzQgMTAwNjQ0DQo+PiAtLS0gYS9pbmNsdWRlL2dydWIvZGlzay5oDQo+PiAr
KysgYi9pbmNsdWRlL2dydWIvZGlzay5oDQo+PiBAQCAtMTg0LDE0ICsxODQsMTQgQEAgdHlw
ZWRlZiBzdHJ1Y3QgZ3J1Yl9kaXNrX21lbWJlcmxpc3QgKmdydWJfZGlza19tZW1iZXJsaXN0
X3Q7DQo+PiAgICNkZWZpbmUgR1JVQl9NRFJBSURfTUFYX0RJU0tTCTQwOTYNCj4+ICAgDQo+
PiAgIC8qIFRoZSBzaXplIG9mIGEgZGlzayBjYWNoZSBpbiA1MTJCIHVuaXRzLiBNdXN0IGJl
IGF0IGxlYXN0IGFzIGJpZyBhcyB0aGUNCj4+IC0gICBsYXJnZXN0IHN1cHBvcnRlZCBzZWN0
b3Igc2l6ZSwgY3VycmVudGx5IDE2Sy4gICovDQo+PiAtI2RlZmluZSBHUlVCX0RJU0tfQ0FD
SEVfQklUUwk2DQo+PiArICAgbGFyZ2VzdCBzdXBwb3J0ZWQgc2VjdG9yIHNpemUsIGN1cnJl
bnRseSA2NEsuICAqLw0KPj4gKyNkZWZpbmUgR1JVQl9ESVNLX0NBQ0hFX0JJVFMJNw0KPiAN
Cj4gVGhpcyBjaGFuZ2UgaXMgbm90IHJlZmxlY3RlZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2Ug
YW5kIGlzIG5vdCBvYnZpb3VzDQo+IHdoeSB0aGlzIGlzIGNoYW5nZWQuIElzIGl0IG5lY2Vz
c2FyeSBkdWUgdG8gdGhlIGNoYW5nZSBiZWxvdyBvcg0KPiBhZGRpdGlvbmFsIHBlcmZvcm1h
bmNlIGltcHJvdmVtZW50Pw0KPiANCg0KVGhlIGRpc2sgY2FjaGUgaW1wb3NlcyBhbiBvdmVy
YWxsIGxpbWl0YXRpb24gb2YgYSBoaWdoZXItbGF5ZXIgcmVhZGluZyANCmNvZGUuIFRoZSBv
cmlnaW5hbCBjb21tZW50IHJlZ2FyZGluZyAxNksgaXMgaW5jb3JyZWN0LCBpdCB3YXMgNTEy
PDw2ID0gDQozMjc2OCwgYW5kIG5vdyBpdCBpcyA1MTI8PDcgPSA2NTUzNi4NCg0KQXMgd2Un
cmUgbm93IHJlYWRpbmcgdXAgdG8gMTI3IHNlY3RvcnMgb2YgNTEyIGJ5dGVzLCB3ZSBuZWVk
IHRvIGJlIGFibGUgDQp0byBwdXQgaW4gdGhlIGNhY2hlIHVwIHRvIDY1MDI0IGJ5dGVzLiBX
aXRob3V0IHRoaXMgY2hhbmdlLCBHUlVCIA0Kd291bGRuJ3QgdHJ5IHRvIHJlYWQgbW9yZSB0
aGFuIDY0IHNlY3RvcnMgYXQgb25jZSAoZXZlbiBpZiB0aGUgbG93ZXIgDQpyZWFkaW5nIGxh
eWVyIGFsbG93cyBpdCkuDQo=

--------------Glw740a0kq93DiL8qwxRg1tT--

--------------7Zke9NL3R5v2dJkeU1mddiA0
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgOMoFAwAAAAAACgkQXNcgLu+I93Ja
hw//a5L3XaO3mAU7LoySjf1bHjyEdiwX3FMarG88EhO0zwprhB0sQ9os3rdMk6haV/gdTH4PwMKF
aQMi3FuQzHH+TYpcVuwkjZUmIhu8oqOlALYMYNy3oI04QqGAPfd/Ev2PigVd0FYvGd1ZVhoHE6hL
JIgpqQ28QQDe6jHrx361zy+PQb60DWe4fO4OwtFFFXhR+lZPpT98lq7jL4KubYVB5OpDFhDX+YSK
MD37k6NltI/efpOdSCfCBP9Dn46i6f3pyT+xUxxvoRYyvjEUFQNvozHjTwn4Yz5ZyoTqDzjR7IJt
y4yId2McqIK09X+ZMiOlQ/06zR5l4yHUm6+zORRYcEkF35Ta0H4VfLeQhKBibjUKa/f5RtB4tYBM
7y17jx57bMD+i8H751fqEUi0UJKhqtGmkIeGIlPxwzwhoiFW5vhJPGqFF8BjDJNqJTWq8maeSNwG
BUn502TLG0pAlIDyIdAexNA86Rkz5gYSo2NsfinWzLIlLSJ1ImmPiRC0rzAqFblQDbyZjRJv98hw
/msik3Xj/dBUHtQ11pXRNgy3qkBTyVA/szbeVB0V4PYmelA/gJG/VQjh2ME6q/EueTNse6ftBzvc
gEa6hOxkT7cDyCt0jWnojffs9Dw0OVRz9zhqp/Nqa817zjDoyYPhCBmE/tgCxyiCqoMlB4PG8OsE
geI=
=7SAV
-----END PGP SIGNATURE-----

--------------7Zke9NL3R5v2dJkeU1mddiA0--


--===============5835125494367807596==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5835125494367807596==--

