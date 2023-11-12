Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34448C4332F
	for <grub-devel@archiver.kernel.org>; Sun, 12 Nov 2023 07:23:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r24o1-0005nu-TY; Sun, 12 Nov 2023 02:22:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1r24o0-0005nl-67
 for grub-devel@gnu.org; Sun, 12 Nov 2023 02:22:52 -0500
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1r24ny-00053I-2P
 for grub-devel@gnu.org; Sun, 12 Nov 2023 02:22:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.de; s=s31663417;
 t=1699773764; x=1700378564; i=xypron.glpk@gmx.de;
 bh=4y4GPQ+ZRTJK/+6fKfcRT84OycopHG32n8WQZFm6Lwo=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:
 In-Reply-To;
 b=l8ZgR6z0UernPjUZUop/JAnJ5nuUdq6aEkYf0Q1TM6xuoZlAqkOXV1Nc6kLzbLje
 RAndeNWJjP88uGc6aFQWeQD242OY+cw2+rObW3SzdHmvs6PTwKSrOho0xh45ac4Ce
 qf263I5fC9ciRVGOjsmv3QoJ+z5TOCDFWfKPula12VvkHkiTVA0mBxt41e8bvs17z
 rsvi1jiD4Y6IjPrIwLIH4qHOZID8V73uTTw+zEemitb66N0eQdFFFJyfQTbFjl3p8
 72ZUk6UECKi3ETAVcZRPa2EQDPl/aUiCsJWCa3a4TC4ow9ULqkR9hPCjqB5kbyU6v
 5YjpZFl3hTeKkRQIlA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [192.168.123.94] ([178.202.40.247]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N8obG-1rPjyE0PAc-015tYH; Sun, 12
 Nov 2023 08:22:44 +0100
Message-ID: <cd0c4bfb-314d-4d6c-a342-1eed700a15a1@gmx.de>
Date: Sun, 12 Nov 2023 08:22:42 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] efi: Initialize canary to non-zero value
Content-Language: en-US, de-DE
To: Glenn Washburn <development@efficientek.com>
Cc: Chris Coulson <chris.coulson@canonical.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20231112032342.2889770-1-development@efficientek.com>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20231112032342.2889770-1-development@efficientek.com>
X-Provags-ID: V03:K1:psYqP8uM7/UYDRgIIRge7Qdy7EKDQ9imyYhW5bT7XX//ovnoH0G
 ++1RSYHo86HkExSYCZo8iWnsIMdInlwClS5IgJgVIpZr9EQGhApu347GMb3y2wxyFw3QWM7
 IFYqsnhOGy6bQVb2kgbaMVoOidAAz14ATovIvUTfvHi4650wxfqVs4PYwOpsKYxVsI1d8xO
 IHaa/Omy1wEH7aooMaSSg==
UI-OutboundReport: notjunk:1;M01:P0:Hs9o+ORucn8=;Riv0AXc/r9u3ppcERh6yCGFizHC
 p+B7rpPod1XfJgVxnCG13xKkzcQ/UKzQsdG/67C3ZGY6c7vONpAQL6BWlhYyB1z1X2EfsekN0
 +IrwjBnWpzR3WHGDibHDYePeaYdBfgq0RiDZgMY0RlN7Fmle9lFjq9BjH+Q3JJWC5hO5IyNUI
 7g/tCWDf6vJeNNwa7VA8WGnMp7O82kS6O5wjQSCCScyUU8unfMwBU+4aGVvHIBax1FifRux5H
 dZxOfhafNqBKYGNTDxXx3PHuhPLi0nF8LGKD/7AEMYZS2nZqA2CqamM2beUsQBhI3Iail70Tz
 6I7G8yGarsUIPr+O8jsJU6dqo43NxsDoZE9rZL7zaVM5MbOrgowW2GFjNY0dq7svdatFDhZqp
 5S1a4jJw/MOfX+SxFhCajZ0qtRYLYfkp5L/dX1sjm3m5yekTdHv0JAemIrEwNjgubqv1+xjAY
 fEXXJ+CDL0UCRk6RGdsKtSug2ajqZ3m24xVegQBPwLls9ZEtjvWUCU7LHsJUH7UXXyr4PGGll
 uBWb9WOAXo+Oj6axF/fgu3nQbjilQ3NpVDw0TQSgN3XASlTHKYx+RdRHUU86/N3/bo9pMyLZP
 D3ke7rYJr3ebEPKIP6/q3keJ4BbSopi0U6LbxVxttT7YBIUOSnx80vdV1TDwb0ceMhWbfAI7y
 v6KL0pADMH9h+h7cm6j0mUt4xhbCYoQIeKDVyaejhK8ad79524CTaol3T7Wh3OBC2aS/tX75w
 eIXJGG2BRnlCBKXfOTUOIyx/DU/eKC9IEpJyOPUm0eu0YnPtL5ZA3YrToFXTfMme1n+XC2y4g
 gnkH5miD352zWxO9UtCnysE38s7Zw3JFNYDCIWBVygmH6rWdGO/9NaK3k233EsYVp3zRO5dZH
 HY7bmxqWmESZjNnV2Kil3sv2Lf/QoqHF5mi2GDnLA7goTdQ1KR8VybZUXrRdD82uNV+aeGM7d
 rQUzi2uHWzoZtJ6mIPHF5O+UOZ0=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTEvMTIvMjMgMDQ6MjMsIEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+IFRoZSBjYW5hcnksIF9f
c3RhY2tfY2hrX2d1YXJkLCBpcyBpbiB0aGUgQlNTIGFuZCBzbyB3aWxsIGdldCBpbml0aWFsaXpl
ZCB0bwo+IHplcm8gaWYgaXQgaXMgbm90IGV4cGxpY2l0bHkgaW5pdGlhbGl6ZWQuIElmIHRoZSBV
RUZJIGZpcm13YXJlIGRvZXMgbm90Cj4gc3VwcG9ydCB0aGUgUk5HIHByb3RvY29sLCB0aGVuIHRo
ZSBjYW5hcnkgd2lsbCBub3QgYmUgcmFuZG9taXplZCBhbmQgd2lsbAo+IGJlIHVzZWQgYXMgemVy
by4gVGhpcyBzZWVtcyBsaWtlIGEgcG9zc2libHkgZWFzaWVyIHZhbHVlIHRvIHdyaXRlIGJ5IGFu
Cj4gYXR0YWNrZXIuIEluaXRpYWxpemUgY2FuYXJ5IHRvIHN0YXRpYyByYW5kb20gYnl0ZXMsIHNv
IHRoYXQgaXQgaXMgc3RpbGwKPiByYW5kb20gd2hlbiB0aGVyZSBpcyBub3QgUk5HIHByb3RvY29s
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVu
dGVrLmNvbT4KClJldmlld2VkLWJ5OiBIZWlucmljaCBTY2h1Y2hhcmR0IDx4eXByb24uZ2xwa0Bn
bXguZGU+Cgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyB8IDIgKy0KPiAgIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9lZmkvaW5pdC5j
Cj4gaW5kZXggMGUyOGJlYTE3YTc2Li5iODVkOThjYTQ3ZmQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL2tlcm4vZWZpL2luaXQuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKPiBA
QCAtNDEsNyArNDEsNyBAQCBzdGF0aWMgZ3J1Yl9ndWlkX3Qgcm5nX3Byb3RvY29sX2d1aWQgPSBH
UlVCX0VGSV9STkdfUFJPVE9DT0xfR1VJRDsKPgo+ICAgc3RhdGljIGdydWJfZWZpX3VpbnQ4X3Qg
c3RhY2tfY2hrX2d1YXJkX2J1ZlszMl07Cj4KPiAtZ3J1Yl9hZGRyX3QgX19zdGFja19jaGtfZ3Vh
cmQ7Cj4gK2dydWJfYWRkcl90IF9fc3RhY2tfY2hrX2d1YXJkID0gKGdydWJfYWRkcl90KSAweDky
ZjJiN2UyZjE5M2IyNWM7Cj4KPiAgIHZvaWQgX19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKPiAg
IF9fc3RhY2tfY2hrX2ZhaWwgKHZvaWQpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
