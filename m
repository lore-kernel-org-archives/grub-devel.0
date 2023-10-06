Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F338E81E19
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 16:27:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qonfn-0006ep-BB; Fri, 06 Oct 2023 12:27:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qonfm-0006ed-AV
 for grub-devel@gnu.org; Fri, 06 Oct 2023 12:27:30 -0400
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qonfi-0006cn-1x
 for grub-devel@gnu.org; Fri, 06 Oct 2023 12:27:30 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CB860DCE905; Fri,  6 Oct 2023 19:27:22 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696609643;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=wolsDR7GJ4BIjZ2iNZRunb1+AZ5rgeEuzFFEPgKjpE0=;
 b=iSwmJCeOrNPdw65Z7qz+a1F6dYtZ0p75Luua7zXDhEAyVLm37cXw45xoKW+EcdSWOZd36m
 XU+IiOWWT3B4Ehek9l1NHXNW5oPmRURZT9jT24kEraNlIs6QcrkEtPziSVqkcm8LxFUC3V
 fVa9p3GZVLgSl9qGXO3aUrrd1aDgiFVjN/i5xayHhwISDbWdugVMUzRXY/oWeshjbHfnJY
 sD584BAo5G1cGyq2ihfwrSiCQ7d24eOdvdsGPshAAxPiw4VM3/mYomWkOpbkJaqbURf8wk
 1eLO6mcXH0n/du9hXbyfWO/nZFo2Wlp3JxeGxOsVxUa+rqOxWuhdC625nME9KA==
Message-ID: <dd0545a4-a74a-63a7-516b-aca6cc084ed9@valdikss.org.ru>
Date: Fri, 6 Oct 2023 19:27:20 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH 1/2] disk: read up to 63 sectors in LBA mode
Content-Language: en-US, ru-RU
To: development@efficientek.com
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20230706214750.74065-2-iam@valdikss.org.ru>
 <20231005141034.21514b8f@crass-HP-ZBook-15-G2>
In-Reply-To: <20231005141034.21514b8f@crass-HP-ZBook-15-G2>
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
Content-Type: multipart/mixed; boundary="===============3053255010210444230=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============3053255010210444230==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------WpNB5c10dRl4K7kq0tREbktO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------WpNB5c10dRl4K7kq0tREbktO
Content-Type: multipart/mixed; boundary="------------loNSXicrAch1auUyVfBMMNlL";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: development@efficientek.com
Cc: ValdikSS via Grub-devel <grub-devel@gnu.org>
Message-ID: <dd0545a4-a74a-63a7-516b-aca6cc084ed9@valdikss.org.ru>
Subject: Re: [PATCH 1/2] disk: read up to 63 sectors in LBA mode
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20230706214750.74065-2-iam@valdikss.org.ru>
 <20231005141034.21514b8f@crass-HP-ZBook-15-G2>
In-Reply-To: <20231005141034.21514b8f@crass-HP-ZBook-15-G2>

--------------loNSXicrAch1auUyVfBMMNlL
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDUuMTAuMjAyMyAyMjoxMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6DQo+PiAtLS0gYS9p
bmNsdWRlL2dydWIvZGlzay5oDQo+PiArKysgYi9pbmNsdWRlL2dydWIvZGlzay5oDQo+PiBA
QCAtMTkwLDYgKzE5MCw5IEBAIHR5cGVkZWYgc3RydWN0IGdydWJfZGlza19tZW1iZXJsaXN0
ICpncnViX2Rpc2tfbWVtYmVybGlzdF90Ow0KPj4gICANCj4+ICAgI2RlZmluZSBHUlVCX0RJ
U0tfTUFYX01BWF9BR0dMT01FUkFURSAoKDEgPDwgKDMwIC0gR1JVQl9ESVNLX0NBQ0hFX0JJ
VFMgLSBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpKSAtIDEpDQo+PiAgIA0KPj4gKy8qIE1heGlt
dW0gbnVtYmVyIG9mIHNlY3RvcnMgdG8gcmVhZCBpbiBMQkEgbW9kZSBhdCBvbmNlICovDQo+
PiArI2RlZmluZSBHUlVCX0RJU0tfTUFYX0xCQV9TRUNUT1JTIDYzDQo+IA0KPiBXaHkgaXMg
dGhpcyBzZXQgdG8gNjMgaWYgd2UncmUgbm90IG9iZXlpbmcgQ0hTIHJlc3RyaWN0aW9ucyBh
bnkgd2F5Pw0KDQpUaGUgY3VycmVudCBvdmVyYWxsIHJlYWRpbmcgbGltaXQgaW4gR1JVQiBp
cyB1cCB0byA2MyBzZWN0b3JzLiBUaGlzIA0KcGF0Y2gganVzdCByZW1vdmVzIENIUyBsYXlv
dXQgcmVzdHJpY3Rpb25zIGZvciBMQkEgcmVhZHMsIGFuZCB0aGUgbGF0ZXIgDQpwYXRjaCBp
bmNyZWFzZXMgb3ZlcmFsbCBsaW1pdCB2YWx1ZSB0byAxMjcuDQo=

--------------loNSXicrAch1auUyVfBMMNlL--

--------------WpNB5c10dRl4K7kq0tREbktO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgNWgFAwAAAAAACgkQXNcgLu+I93I6
9BAAp9kbIWMo/7n/ObLOVXA4RhDBQY4wBR76mFCZAghf3aC/OkRuAt145y9p2KKBD/TalKP5L1xV
rRWQZHL667ZnZLI8+ON/vIqCD8TvghXYhQTssZRBNuYIAUIwB+JIrVaLnxDLofFNIhRS82rojjE/
JiwGDVHQCP+dsPfxOawZwJy72SwrDNyWAZ809empQ+oudUvNqlNVZoAgWcHTgo7eoRKMQOdf1WHd
uBYeXksJpEHRnj0TKf8eif3X2JuWWYXvpA/oVbg+K3J6vfK3hOhYPs7kXiVpNO7Tfx61I079HXJv
97kKygT+gEoOoF4Ieyblh5sWmjGEJfujBDZ/DtPSLyHUGNoa1pi+MfYDFp/alzlxXFA3sHqFncVg
Kxo9LFUXkfEox1j5G+mqWV/w0J7yx4k9OxTn/YHkfuViC/TgMpr6rFxQgjNQdsRQ4uSzDGEb0xF2
9g7cEaT7ZUpXrSwgo9gyWkyKgqblX3giQFv3Kpok+eCi0tL+79kFrbBCnIsEYqxgimeaZJfNJVMx
PHFjYtzFcJKNp2LtzLcMlfAwU8MfSinRbmszo7o8H5r0BG8engIuq7y7tGT0iv4fHsceJREj/mm5
eNkUZQdA7n7yWS43TttucB04mwNddVDXcVCFEZDRXMIGrIRr5LWyPpq5FYj1DdLdwVmAmYyQly49
Wog=
=DW0g
-----END PGP SIGNATURE-----

--------------WpNB5c10dRl4K7kq0tREbktO--


--===============3053255010210444230==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3053255010210444230==--

