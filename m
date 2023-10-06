Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E02E4E94114
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 20:28:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qorQq-0004FG-BN; Fri, 06 Oct 2023 16:28:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qorQo-0004Dy-Bm
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:28:18 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qorQm-0007Gz-JE
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:28:18 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 971E0DCF771; Fri,  6 Oct 2023 23:28:13 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696624094;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=ztekDkRB4uyV6LA5tOwgUnONMX59OxZQ6qEOuk6sHy4=;
 b=YSxBvVgoZmWXoC+3NUv7O+RAbvXbvYogxKkHxcoZNdw7REvDujGJjBchEanERrYEqpfZf/
 YTJ+mymVfmjH+LolMGR1IA1VEoo2nJiV2/Mr878qKBUYB4POiedK6aeJ32uCR5CHJGwHGA
 wyD9o9orfKP4WxD1TS0Tn5waqSONYMDN0b/Cr1Gykw3R0EBR2F5U4lRvR+2UkZikKygAl6
 H4GYc0l/kRt822oVKmI6/L9qI6PH54U5J9RPL2743/g6vX1iMYKnRTgOg5ZExpliFiTCN2
 vf8wESMa6mXT1+HzENYmjlBBOKdsfTUN1YpAgrBJuvUTPqDCSWamLxkMCvE2NQ==
Message-ID: <aba72088-d72f-00aa-cae1-3cfd83001257@valdikss.org.ru>
Date: Fri, 6 Oct 2023 23:28:11 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Content-Language: en-US, ru-RU
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
 <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
In-Reply-To: <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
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
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1746235726425565703=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============1746235726425565703==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Rcz1NQHHoqCC0fAeYkoMXdqi"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Rcz1NQHHoqCC0fAeYkoMXdqi
Content-Type: multipart/mixed; boundary="------------E0eDoNTr0Hz020AVOFrnY2Yw";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <aba72088-d72f-00aa-cae1-3cfd83001257@valdikss.org.ru>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
 <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
In-Reply-To: <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>

--------------E0eDoNTr0Hz020AVOFrnY2Yw
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDYuMTAuMjAyMyAyMTozNCwgVmFsZGlrU1Mgd3JvdGU6DQo+IFdoYXQgY2FuIGNoYW5n
ZSBteSBtaW5kOg0KPj4gMSkgUHJvb2YgdGhhdCB3aW5kb3dzIGRvZXMgc3VjaCBjYWxscw0K
PiANCj4gV2luZG93cyBYUCAqKmJvb3Rsb2FkZXIqKiB1c2VzIHNpbmdsZS1zZWN0b3IgcmVh
ZHMgd2l0aCBpbnQgMTNoIHRvIHJlYWQgDQo+IHRoZSBrZXJuZWwgKGp1c3QgY2hlY2tlZCB3
aXRoIHFlbXUpLiBCdXQgdGhlIGtlcm5lbCBzZWVtIHRvIHVzZSBkaXJlY3QgDQo+IElERSBj
b250cm9sbGVyIG1ldGhvZCByZWFkaW5nLg0KDQpJIHdhcyBjaGVja2luZyBpbiB0aGUgd3Jv
bmcgcGxhY2UuIE5vdywgY2hlY2tpbmcgd2l0aCBzZWFiaW9zLCBXaW5kb3dzIA0KWFAgYm9v
dGxvYWRlciBpcyByZWFkaW5nIGJ5IGEgc2luZ2xlIHNlY3RvciwgYW5kIHRoZSBrZXJuZWwg
dXNlcyB1cCB0byANCjYzIHNlY3RvcnMgcmVhZGluZy4NCg0KZGlza19vcCBkPTB4MDAwZjNh
MjAgbGJhPTExNDU4MzkgYnVmPTB4MDAwMzAwMDAgY291bnQ9NSBjbWQ9Mg0KZGlza19vcCBk
PTB4MDAwZjNhMjAgbGJhPTExNDU4NDQgYnVmPTB4MDAwMzAwMDAgY291bnQ9NTkgY21kPTIN
CmRpc2tfb3AgZD0weDAwMGYzYTIwIGxiYT0xMTQ1OTAzIGJ1Zj0weDAwMDMwMDAwIGNvdW50
PTQgY21kPTINCmRpc2tfb3AgZD0weDAwMGYzYTIwIGxiYT0xMTQ1OTA3IGJ1Zj0weDAwMDMw
MDAwIGNvdW50PTYwIGNtZD0yDQpkaXNrX29wIGQ9MHgwMDBmM2EyMCBsYmE9MTE0NTk2NyBi
dWY9MHgwMDAzMDAwMCBjb3VudD0zIGNtZD0yDQpkaXNrX29wIGQ9MHgwMDBmM2EyMCBsYmE9
MTE0NTk3MCBidWY9MHgwMDAzMDAwMCBjb3VudD02MSBjbWQ9Mg0KZGlza19vcCBkPTB4MDAw
ZjNhMjAgbGJhPTExNDYwMzEgYnVmPTB4MDAwMzAwMDAgY291bnQ9MiBjbWQ9Mg0KZGlza19v
cCBkPTB4MDAwZjNhMjAgbGJhPTExNDYwMzMgYnVmPTB4MDAwMzAwMDAgY291bnQ9NjIgY21k
PTINCmRpc2tfb3AgZD0weDAwMGYzYTIwIGxiYT0xMTQ2MDk1IGJ1Zj0weDAwMDMwMDAwIGNv
dW50PTEgY21kPTINCmRpc2tfb3AgZD0weDAwMGYzYTIwIGxiYT0xMTQ2MDk2IGJ1Zj0weDAw
MDMwMDAwIGNvdW50PTYzIGNtZD0yDQpkaXNrX29wIGQ9MHgwMDBmM2EyMCBsYmE9MTE0NjE1
OSBidWY9MHgwMDAzMDAwMCBjb3VudD02MyBjbWQ9Mg0KZGlza19vcCBkPTB4MDAwZjNhMjAg
bGJhPTExNDYyMjIgYnVmPTB4MDAwMzAwMDAgY291bnQ9MSBjbWQ9Mg0KZGlza19vcCBkPTB4
MDAwZjNhMjAgbGJhPTExNDYyMjMgYnVmPTB4MDAwMzAwMDAgY291bnQ9NjIgY21kPTINCmRp
c2tfb3AgZD0weDAwMGYzYTIwIGxiYT0xMTQ2Mjg1IGJ1Zj0weDAwMDMwMDAwIGNvdW50PTIg
Y21kPTINCmRpc2tfb3AgZD0weDAwMGYzYTIwIGxiYT0xMTQ2Mjg3IGJ1Zj0weDAwMDMwMDAw
IGNvdW50PTYxIGNtZD0yDQoNCnN5c2xpbnV4IHJlYWRzIGJ5IDEyNyBhbGwgdGhlIHRpbWUN
Cg0KZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTY1NDQgYnVmPTB4MDAwMTAwMDAgY291bnQ9
MTI3IGNtZD0yDQpkaXNrX29wIGQ9MHgwMDBmM2EyMCBsYmE9NjY3MSBidWY9MHgwMDAxMDAw
MCBjb3VudD0xMjcgY21kPTINCmRpc2tfb3AgZD0weDAwMGYzYTIwIGxiYT02Nzk4IGJ1Zj0w
eDAwMDEwMDAwIGNvdW50PTEyNyBjbWQ9Mg0KZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTY5
MjUgYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3IGNtZD0yDQpkaXNrX29wIGQ9MHgwMDBmM2Ey
MCBsYmE9NzA1MiBidWY9MHgwMDAxMDAwMCBjb3VudD0xMjcgY21kPTINCmRpc2tfb3AgZD0w
eDAwMGYzYTIwIGxiYT03MTc5IGJ1Zj0weDAwMDEwMDAwIGNvdW50PTEyNyBjbWQ9Mg0KZGlz
a19vcCBkPTB4MDAwZjNhMjAgbGJhPTczMDYgYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3IGNt
ZD0yDQpkaXNrX29wIGQ9MHgwMDBmM2EyMCBsYmE9NzQzMyBidWY9MHgwMDAxMDAwMCBjb3Vu
dD0xMjcgY21kPTINCg0KQ3VycmVudGx5IEdSVUIgZmFsbHMgYmFjayB0byBDSFMgcmVhZGlu
ZyBpZiBMQkEgaGFzIGZhaWxlZC4NCg==

--------------E0eDoNTr0Hz020AVOFrnY2Yw--

--------------Rcz1NQHHoqCC0fAeYkoMXdqi
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgbdsFAwAAAAAACgkQXNcgLu+I93Ii
+g/9Hsu44FvGC9D9UJGg+ajhJywioOFz7+OHHRDGwf6oWV8Yzeexn0eRxgTNEtRBH+Ar/6x75Mxf
uSG2L7WLv2oq1rs3/b4QWtVhVso8C1JqGgY3W1lo9PgY2bGRlr52WeZ7rjoL4pqhr9r0hYASTb6d
z8tJBaORrTwstrjTNBc9wkq8F4izggsKkdo8OiavIbGelRrnIckon6ePN8Mep98coRiqsPV306hY
g+078WbR0XHr1UYPtoG9Pak/W8ADU2UGBaGNewNvERoRj30+y+qbCN6E9ngfD6p8JUVKqRj72Fxu
2sG0zGnH1DtMVdxCa6MXl5kaVT4uXZJP51ML6VgLCwbf7leMt0TStqpmA78gdQAhhqRss7x6rNcl
E7X4lc+5lQiPD2oPU+NpVHUKYfqQL2jNUchCjPCRAHF/TtuN9+vVlD+kEgGlKCUBRzCfw6KZ5SIJ
BjABLs+W62X09RX9UhDZJolnc7PW+GIBGQEWL98ON5cYTfWOG9AaJ//hWp1v9fyudaAGJC+mjgvP
G05kCpCfqkuHwaLWGuLuoRdT4hk+ge4QmfwfDD7v0pJSOiYQpHV3GG9HmXb2YrzQ3QCtn8apZzQS
wapK3Hk2hOhAoNAKlZ6N0zLSSw2k2s6U6vOINkdyUqZZ1qcmGl+ByChQPLA0/JbhydErErAxvf6s
RIE=
=PzIB
-----END PGP SIGNATURE-----

--------------Rcz1NQHHoqCC0fAeYkoMXdqi--


--===============1746235726425565703==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1746235726425565703==--

