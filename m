Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77CDAE94116
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 20:28:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qorQS-00042o-9V; Fri, 06 Oct 2023 16:27:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qorQP-0003w6-Rg
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:27:53 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qorQL-00075j-QA
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:27:52 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5BDC7DCF756; Fri,  6 Oct 2023 23:27:43 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696624066;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=koMGmd+dorH9j8rRsrPyVgpaJL+tHyFtqhqA2FO6jts=;
 b=onLyMoRyZtJzGvVron8dE60gte4aMDS82Ce8dnNJZpjQEJFHfXjc+I3wGJC+wmoh+3Pvws
 DA3AszVqp1aXKg//5gP05I1aSsxACe6MhjoYH8QHjFARN422bL2AWcyXY1ieWw71QnBffo
 ntkxV44uoHyOFnvG7IjCAnb16Fakm+TohNgeD9uZ/MPaTIQTJ4NI0xLhqNBew4G3/CZ7jQ
 jtAkcJyFJuVrwCBtqcLVF1selIfhRpbqLD41scRwzIfo1WWkdbhV8uMA05FAoNVGLxEdEt
 xXvltmFwKjm+fg7L821J084n/iyxbz48ORMytFMaAFxEALtPZCsrsJ0QM/ZV5w==
Message-ID: <d915475b-57c5-3fcc-81e4-9a3835f46b14@valdikss.org.ru>
Date: Fri, 6 Oct 2023 23:27:34 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Content-Language: en-US, ru-RU
To: development@efficientek.com
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
 <96635f88-3d2f-02af-1b81-b0d48b1970c2@valdikss.org.ru>
 <20231006133351.5c796fe0@crass-HP-ZBook-15-G2>
In-Reply-To: <20231006133351.5c796fe0@crass-HP-ZBook-15-G2>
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
Cc: ValdikSS <iam@valdikss.org.ru>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============0192964621848254921=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============0192964621848254921==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ZvTt0Wvp6oPKohhUKvkl4qit"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ZvTt0Wvp6oPKohhUKvkl4qit
Content-Type: multipart/mixed; boundary="------------uGSfQ2KAPxke9ZoHChcfvd83";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: development@efficientek.com
Cc: grub-devel@gnu.org
Message-ID: <d915475b-57c5-3fcc-81e4-9a3835f46b14@valdikss.org.ru>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
 <96635f88-3d2f-02af-1b81-b0d48b1970c2@valdikss.org.ru>
 <20231006133351.5c796fe0@crass-HP-ZBook-15-G2>
In-Reply-To: <20231006133351.5c796fe0@crass-HP-ZBook-15-G2>

--------------uGSfQ2KAPxke9ZoHChcfvd83
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDYuMTAuMjAyMyAyMTozMywgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6DQo+IFRoaXMgZ2l2
ZXMgbWUgbW9yZSBjb25maWRlbmNlIGluIHVzaW5nIDEyNywgYWx0aG91Z2ggaXRzIG5vdCBj
bGVhciB0bw0KPiBtZSB3aXRob3V0IGRpZ2dpbmcgaW4gdGhlIHN5c2xpbnV4IGNvZGUgdGhh
dCAxMjcgaXMgYWN0dWFsbHkgYmVpbmcNCj4gdXNlZCBhcyB0aGUgdHJhbnNmZXIgc2l6ZSAo
b3Igd2hlbiBpdCBpcykuIEl0IGFwcGVhcnMgdG8gYmUgYSBoYXJkIG1heA0KPiB0cmFuc2Zl
ciwgd2hpY2ggbWVhbnMgdGhlIGFjdHVhbCB0cmFuc2ZlciBzaXplIGNvdWxkIGJlIGxvd2Vy
LiBJbiB0aGlzDQo+IHNlcmllcywgd2UncmUgdXNpbmcgMTI3IGFzIHRoZSB0cmFuc2ZlciBz
aXplIGFsd2F5cy4gU28gcXVlc3Rpb25zIHRoYXQNCj4gd291bGQgaGVscCBjbGVhciB0aGF0
IHVwIGFyZTogd2hlcmUgZG9lcyBNYXhUcmFuc2ZlciB1bHRpbWF0ZWx5IGNvbWUNCj4gZnJv
bSBhbmQgd2hlbiBjYW4gaXQgYmUgbGVzcyB0aGFuIDEyNz8gSG93IGlzIGRpc2subWF4dHJh
bnNmZXIgdXNlZCBhbmQNCj4gd2hlbiBkb2VzIGl0IG5vdCByZXByZXNlbnQgdGhlIGFjdHVh
bCB0cmFuc2ZlciBzaXplLg0KDQpJIGhhdmVuJ3Qgc3R1ZGllZCBzeXNsaW51eCBjb2RlIGRl
ZXBseSwgYnV0IGl0IHNlZW1zIHRoZXkgaGF2ZSBhIA0KZmFsbGJhY2sgY29kZSB3aGljaCBk
ZWNyZWFzZXMgcmVhZGluZyBzZWN0b3IgbnVtYmVyIG9uIGZhaWx1cmVzIGlmIA0KbGFyZ2Vy
IHJlYWRzIHdlcmUgdW5zdWNjZXNzZnVsLg0KR1JVQiBqdXN0IGZhbGxzIGJhY2sgdG8gQ0hT
IHJlYWRpbmcgaWYgaW50MTNfZXh0ZW5zaW9ucyByZWFkIGZhaWxlZC4NCg0KSSd2ZSBjaGVj
a2VkIHdpdGggc2VhYmlvcyBkZWJ1Z2dpbmcgY2FwYWJpbGl0aWVzIGluIHFlbXUuDQoNCmRp
c2tfb3AgZD0weDAwMGYzYTIwIGxiYT02NTQ0IGJ1Zj0weDAwMDEwMDAwIGNvdW50PTEyNyBj
bWQ9Mg0KZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTY2NzEgYnVmPTB4MDAwMTAwMDAgY291
bnQ9MTI3IGNtZD0yDQpkaXNrX29wIGQ9MHgwMDBmM2EyMCBsYmE9Njc5OCBidWY9MHgwMDAx
MDAwMCBjb3VudD0xMjcgY21kPTINCmRpc2tfb3AgZD0weDAwMGYzYTIwIGxiYT02OTI1IGJ1
Zj0weDAwMDEwMDAwIGNvdW50PTEyNyBjbWQ9Mg0KZGlza19vcCBkPTB4MDAwZjNhMjAgbGJh
PTcwNTIgYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3IGNtZD0yDQpkaXNrX29wIGQ9MHgwMDBm
M2EyMCBsYmE9NzE3OSBidWY9MHgwMDAxMDAwMCBjb3VudD0xMjcgY21kPTINCmRpc2tfb3Ag
ZD0weDAwMGYzYTIwIGxiYT03MzA2IGJ1Zj0weDAwMDEwMDAwIGNvdW50PTEyNyBjbWQ9Mg0K
ZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTc0MzMgYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3
IGNtZD0yDQoNCj4gT2ssIHRoaXMgbGVuZHMgbW9yZSB3ZWlnaHQgdG8gbm90IHRha2luZyB0
aG9zZSB2YWx1ZXMgdG9vIHNlcmlvdXNseQ0KPiB0aGVuLiBEbyB5b3UgaGF2ZSBhbiBleHBs
YW5hdGlvbiBvZiBob3cgeW91IGdvdCBhbiBNQlIgd2l0aCBzZWN0b3JzID09DQo+IDI/IEkg
d291bGQgaGF2ZSBhIGhhcmQgdGltZSBiZWxpZXZpbmcgdGhhdCBkZWJpYW4gd291bGQgcHJv
ZHVjZSB0aGF0Lg0KDQpUaGF0IHdhcyBqdXN0IGEgcmVndWxhciBhdXRvbWF0aWMgRGViaWFu
IGluc3RhbGxhdGlvbiBpbiBhIFZNIG9uIGEgOEdCIA0KZGlzayBzaXplLg0KQ2hlY2sgdGhl
IHRocmVhZA0KaHR0cHM6Ly9saXN0cy5kZWJpYW4ub3JnL2RlYmlhbi1ib290LzIwMjMvMDcv
bXNnMDAwNDMuaHRtbA0K

--------------uGSfQ2KAPxke9ZoHChcfvd83--

--------------ZvTt0Wvp6oPKohhUKvkl4qit
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgbbYFAwAAAAAACgkQXNcgLu+I93Kt
hA/9Hc/eNeblXoDfvmHIXYJOKCu3+BbN+lEYXVRsgJAGoz4Q9Dpp7AJG68w/PjaolKb010QpHm8M
+stSHzu7ehLsD/xdbRbN32wPHCyWtLN3C3IIQylgE61zx+7FhxKsJFOzuiDLNEtnlQ6QyjoTg7qR
nmV4fDieHET1Ipn0v7S1BRuFRyB9/dJrYlqFaSfmlgvhDVvZ1hciefWhQuiDUoAy7qJkgc5+PF2m
ujcs38x0DHYrKV/lR0iOJVtXmzrPa7SClqES7aaqFjSKU4o839Go365CXbOsdBTd+aKX01h5U8ZM
40ND/+L0IATy4h3ojqM6Ec0N+INLB4xlO7L8A9yJ6KYTxmuKIWUth6joU1dATYZ+TrTwLnqMG59L
UUut2Y4RLgt4FT5MaKHgnJBCoxxQQZsulNrNYnIC6L1NKEqebU1CDNXm7zelbFCHBQ36trqDbWlu
RDreyvXakBQQU3OIXBnPnksE7ksUwdQOn72hPoSIMDnJRrV9KEskzMExr0RM5U9RSHqnzeG/kUhM
SdM9k9CnKDdX336sBZLvgZnx2ZIUY70qGd4EmZvhERl1mrqQ/h6pqlSGz9lysU9XyvQoIl0Bh/GW
gkCIoLNJAMUkIa7EavKcsF86FGZXwsT2NhLz2Dcx+p+l+z0hVLT5sSHhKohpsOWQHMWLGIx/nCTn
o7E=
=K6Tz
-----END PGP SIGNATURE-----

--------------ZvTt0Wvp6oPKohhUKvkl4qit--


--===============0192964621848254921==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0192964621848254921==--

