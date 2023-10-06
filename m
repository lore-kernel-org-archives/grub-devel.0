Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28B7CE94114
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 20:32:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qorUk-0006fT-2A; Fri, 06 Oct 2023 16:32:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qorUi-0006f5-Rn
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:32:20 -0400
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qorUh-00005N-4t
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:32:20 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C2B16DCF7BC; Fri,  6 Oct 2023 23:32:13 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696624334;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=do81ttMDAtw2q1I7ynERIKtcmXD9dmWTDG3JbepONy4=;
 b=CygOOJaNF6VJTF1sn+z4lfQNqJrpShOH9opp7FPJqNC0tAwYQrTUwvI5A2iQnHKL8vygjA
 D/F3ZGO+FCkjlN4z+dnEBqz+BA57Jtml79vVf73hU9cI2fClt653seYq0zKBvt27kVsTBQ
 5gyRR4i7dfwK1czOouEGLYqxJgP/xy1RgBSqDlIFmTcrcdz9c2Lz3owZcmiIgeZsH4xe9X
 K2M2FuPE4s27HmUCU7Xq/80qxNIE7LxNQtSylQldkjt1yOfEWLMwQOFRuw7Gsff+3Mzbcl
 xKJOYGg38/cFA2S9/Fj0nlGIf3hn1RbPxxOYJ4d+ltap/UxbWAFyMaP0u36RMQ==
Message-ID: <bdb12ecb-edcf-b4ef-52df-587f19f88f10@valdikss.org.ru>
Date: Fri, 6 Oct 2023 23:32:11 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH v2 2/2] disk: increase sector size up to 127 for LBA reads
Content-Language: en-US, ru-RU
To: development@efficientek.com
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231006171142.14846-3-iam@valdikss.org.ru>
 <20231006132154.125886c3@crass-HP-ZBook-15-G2>
In-Reply-To: <20231006132154.125886c3@crass-HP-ZBook-15-G2>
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
Cc: ValdikSS <iam@valdikss.org.ru>,
 ValdikSS via Grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1692012771848346618=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============1692012771848346618==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------BDp2NfU8Wn0aZGdHEVAQ60DB"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------BDp2NfU8Wn0aZGdHEVAQ60DB
Content-Type: multipart/mixed; boundary="------------Lz4MbYPIqjBzOKJLePXxVH7S";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: development@efficientek.com
Cc: ValdikSS via Grub-devel <grub-devel@gnu.org>
Message-ID: <bdb12ecb-edcf-b4ef-52df-587f19f88f10@valdikss.org.ru>
Subject: Re: [PATCH v2 2/2] disk: increase sector size up to 127 for LBA reads
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231006171142.14846-3-iam@valdikss.org.ru>
 <20231006132154.125886c3@crass-HP-ZBook-15-G2>
In-Reply-To: <20231006132154.125886c3@crass-HP-ZBook-15-G2>

--------------Lz4MbYPIqjBzOKJLePXxVH7S
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDYuMTAuMjAyMyAyMToyMSwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6DQo+IENvbW1pdCBt
ZXNzYWdlcyBzaG91bGQgbm90IHVzZSBsaW5rcyB0byBkb3duc3RyZWFtIHByb2plY3RzLiBU
aGUgY29tbWl0DQo+IGhhc2ggcmVmZXJyZWQgdG8gaW4gdGhhdCBsaW5rIGRvZXMgbm90IGV4
aXN0IGluIEdSVUIgbWFzdGVyLiBIZXJlJ3MgYQ0KPiBtb3JlIGFwcHJvcHJpYXRlIGxpbms6
DQo+IA0KPiBodHRwczovL2dpdC5zYXZhbm5haC5nbnUub3JnL2NnaXQvZ3J1Yi5naXQvdHJl
ZS9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jpb3NkaXNrLmM/aD1ncnViLTIuMTItcmMxI240
MzANCj4gDQo+PiBTZWU6IGh0dHBzOi8vZ2l0aHViLmNvbS9nZW5lQy9zeXNsaW51eC9ibG9i
LzVlNDI2NTMyMjEwYmI4MzBkMmQ3NDI2ZWI4ZDhjMTU0ZDlkZmNiYTYvY29yZS9mcy9kaXNr
aW9fYmlvcy5jI0wzNDkNCj4gDQo+IEkgd291bGQgYWxzbyBjaGFuZ2UgdGhpcyB0byBsaW5r
IHRvIHRoZSBvZmZpY2lhbCBzeXNsaW51eCByZXBvc2l0b3J5LA0KPiBub3QgYW4gdW5vZmZp
Y2lhbCBtaXJyb3IgdGhhdCBtYXkgYmUgZ29uZSB0b21vcnJvdy4gSSdkIHVzZSB0aGlzIGxp
bmsNCj4gaW5zdGVhZDoNCj4gDQo+IGh0dHBzOi8vcmVwby5vci5jei9zeXNsaW51eC5naXQv
YmxvYi9yZWZzL3RhZ3Mvc3lzbGludXgtNi4wMzovY29yZS9mcy9kaXNraW9fYmlvcy5jI2wz
NDkNCg0KSW5kZWVkLCBJIGp1c3QgdG9vayB0aGUgZmlyc3QgbGlua3Mgd2l0aG91dCB2YWxp
ZGF0aW9uLCB0aGFua3MuDQpJJ2xsIHdhaXQgZm9yIG90aGVyIGNvbW1lbnRzLCBhbmQgaWYg
dGhlcmUgYXJlbid0IGFueSwgd2lsbCBzZW5kIHVwZGF0ZWQgDQpwYXRjaHNldC4NCg0KTm90
ZSB0aGF0IDYzIHZzIDEyNyBwYXRjaCAoMi8yKSBoYXZlIG9ubHkgbWFyZ2luYWwgc3BlZWR1
cCBhbmQgdGh1cyBub3QgDQp0aGF0IGltcG9ydGFudC4gU2luY2UgaXQgY2F1c2VzIGxvdHMg
b2YgcXVlc3Rpb25zIGFuZCBmZWFyIG9mIGJyZWFraW5nIA0KdGhpbmdzIGZyb20geW91IGFu
ZCBWbGFkaW1pciwgSSBndWVzcyB3ZSBzaG91bGQganVzdCBub3QgYXBwbHkgaXQuDQo=

--------------Lz4MbYPIqjBzOKJLePXxVH7S--

--------------BDp2NfU8Wn0aZGdHEVAQ60DB
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgbssFAwAAAAAACgkQXNcgLu+I93Lu
qRAA1RcS6qjlDFaAiVJHrbwZR/GqsbjvYBBwYiMBEcqt62Cb6NcN/rOCs7wNgdSJqvGmAlf5raD5
W474CiEKj1+vHF7VBzc+88Pz03vdhdLGzYmWDadJWBCPYPqZaQo6Ir0cOZ/2I1liVsncJQnzQOQZ
q2mh2EnSI1PLwePny6Zg5HjS0uwf0bXsJs/l3mYDAz3lillQ5peNwQDhuSrJYscqOgyYZ6NuhGfI
6m+4ZePQqeG6tj7ugKic8/llL1HmqYHretlWS0CKpI8gFIyRvX27f9tPpaeuRkHz8zWoocnvmsxE
xpnZaVTNE/H3F0/esRkVdVqsNRO92MwlMRAKbOtGVBjSNaVIxMH00/QePzLzxLqkhM298MqXHxuX
9jgN3Psfg1h0wHOCs8izCnDoY1bTT4klAWDfGLOAHzPUkLe9aUWLoVFHSvYRp/ksIffkDv0d0Wl3
nY+DUnShVrRYy/ayuhYmyEz3nigOfW2W5GMCBg8Mtb37968t+OvxRYSPBVeDkbH8SJCthrm5av9T
XoZcdfV0JYF14IDCN3opmqVtIqY3q0ebLdUSHDTsbb/R3pRwNkflOmsBBewwNQ8zMUBIbvfgdzHJ
u8hm41WHG1+LmU/MpD40nNgkXHukiftiaBBMgK16YBkGme1lmRLKSEB43gH5afpadjTGn19XaxZb
z+U=
=dbhQ
-----END PGP SIGNATURE-----

--------------BDp2NfU8Wn0aZGdHEVAQ60DB--


--===============1692012771848346618==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1692012771848346618==--

