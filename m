Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A69E6C54FB3
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 18:22:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJcSs-00034d-R1; Mon, 26 May 2025 14:22:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJcSq-000303-61
 for grub-devel@gnu.org; Mon, 26 May 2025 14:22:20 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJcSn-0007qt-Pq
 for grub-devel@gnu.org; Mon, 26 May 2025 14:22:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748283732; bh=WNvnfBh/zgjWMvfIKmDIkdFDnFnySxYK3krGFQIMZK0=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=BmwVizzJyU7oQ0Wuxv0wJpqUYJN1h3yj11O6nEKPrYw5LZt//a6l+tVSUz5vCK+r7
 bn0K1d/hvCGFlE4b6zZdmm2NdBt+WN1tnh4GaIogqUT5VgnMK+O5ortb3lC8OlTH94
 MBMpxxx2Z1eJii8r2npedVYYhvhUxcpZmAn3671Kqkdmv+lhz4ZwUnZWEOKuVAwwri
 OyUoWTkMPS+b5IfLPH4eLGemI4UePvEp5eYeMdr5wBmplefwwoA5+vfFsOhncCJP+O
 aj+7EFy7JitWEBxuEpkC1KfHUBNDp0IFQh3aB0Lm+9Pb7sEE7KxSNChItl6YUhcT/D
 NmyGmdfDBWOJw==
Received: from gnat.jwo.cz (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1)
 server-digest SHA256) (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id D2DED4F29BB;
 Mon, 26 May 2025 18:22:12 +0000 (UTC)
Date: Mon, 26 May 2025 20:16:55 +0200
Message-Id: <87jz63dyp4.fsf@gnat.mail-host-address-is-not-set>
To: grub-devel@gnu.org
Subject: [PATCH 1/3] Customization of GRUB menu title
In-Reply-To: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz> (=?utf-8?B?Ikpp?=
 =?utf-8?B?xZnDrQ==?= 'bindiff'
 Wolker"'s message of "Mon, 26 May 2025 19:50:55 +0200")
References: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Draft-From: ("nnimap+wolf.jwo.cz:devel.gnu" 9669)
Gcc: nnfolder+archive:sent.2025-05
MIME-version: 1.0
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=projects@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 RDNS_NONE=0.793, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: =?utf-8?q?Ji=C5=99=C3=AD_Wolker_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?utf-8?B?SmnFmcOtIFdvbGtlcg==?= <projects@jwo.cz>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

ClNpbmNlIHRoZXNlIGNoYW5nZXMsIHRoZSBtb2R1bGUg4oCYbm9ybWFs4oCZIGluaXRpYWxpemVz
IGVudmlyb25tZW50IHZhcmlhYmxlCuKAmGdydWJfbWVudV90aXRsZeKAmSB3aXRoIHRoZSBwcmV2
aW91c2x5IGhhcmRjb2RlZCB0ZXh0LiBUaGUgdmFyaWFibGUgaXMKYXV0b21hdGljYWxseSBleHBv
cnRlZCwgc28gaXQgYXBwbGllcyBhbHNvIHRvIHN1Ym1lbnVzLgoKU2NyaXB0cyBtYXkgY2hhbmdl
IHRoaXMgdmFyaWFibGUgdG8gY2hhbmdlIHRoZSB0aXRsZSBvZiB0aGUgbWVudS4KLS0tCiBncnVi
LWNvcmUvbm9ybWFsL21haW4uYyB8IDE5ICsrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFu
Z2VkLCAxNCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9ub3JtYWwvbWFpbi5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMKaW5kZXggOTZhYmZk
YTJmLi5hMmY3YmFmZmEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCisrKyBi
L2dydWItY29yZS9ub3JtYWwvbWFpbi5jCkBAIC0yMDMsMTkgKzIwMywxOCBAQCBncnViX25vcm1h
bF9pbml0X3BhZ2UgKHN0cnVjdCBncnViX3Rlcm1fb3V0cHV0ICp0ZXJtLAogewogICBncnViX3Nz
aXplX3QgbXNnX2xlbjsKICAgaW50IHBvc3g7Ci0gIGNoYXIgKm1zZ19mb3JtYXR0ZWQ7CisgIGNv
bnN0IGNoYXIgKm1zZ190aXRsZTsKICAgZ3J1Yl91aW50MzJfdCAqdW5pY29kZV9tc2c7CiAgIGdy
dWJfdWludDMyX3QgKmxhc3RfcG9zaXRpb247CiAKICAgZ3J1Yl90ZXJtX2NscyAodGVybSk7CiAK
LSAgbXNnX2Zvcm1hdHRlZCA9IGdydWJfeGFzcHJpbnRmIChfKCJHTlUgR1JVQiAgdmVyc2lvbiAl
cyIpLCBQQUNLQUdFX1ZFUlNJT04pOwotICBpZiAoIW1zZ19mb3JtYXR0ZWQpCisgIG1zZ190aXRs
ZSA9IGdydWJfZW52X2dldCAoImdydWJfbWVudV90aXRsZSIpOworICBpZiAoIW1zZ190aXRsZSkK
ICAgICByZXR1cm47CiAKLSAgbXNnX2xlbiA9IGdydWJfdXRmOF90b191Y3M0X2FsbG9jIChtc2df
Zm9ybWF0dGVkLAorICBtc2dfbGVuID0gZ3J1Yl91dGY4X3RvX3VjczRfYWxsb2MgKG1zZ190aXRs
ZSwKICAgCQkJCSAgICAgJnVuaWNvZGVfbXNnLCAmbGFzdF9wb3NpdGlvbik7Ci0gIGdydWJfZnJl
ZSAobXNnX2Zvcm1hdHRlZCk7CiAKICAgaWYgKG1zZ19sZW4gPCAwKQogICAgIHsKQEAgLTMxNSw2
ICszMTQsMTYgQEAgc3RhdGljIGdydWJfZXJyX3QKIGdydWJfY21kX25vcm1hbCAoc3RydWN0IGdy
dWJfY29tbWFuZCAqY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAkJIGludCBhcmdjLCBj
aGFyICphcmd2W10pCiB7CisgIGlmIChncnViX2Vudl9nZXQgKCJncnViX21lbnVfdGl0bGUiKSA9
PSBOVUxMKQorICAgIHsKKyAgICAgIC8qIEluaXRpYWxpemUgdGhlIG1lbnUgdGl0bGUgd2l0aCBh
IEdSVUIgdmVyc2lvbiBpbmZvcm1hdGlvbi4gKi8KKyAgICAgIGNoYXIgKnRpdGxlOworICAgICAg
dGl0bGUgPSBncnViX3hhc3ByaW50ZiAoXygiR05VIEdSVUIgIHZlcnNpb24gJXMiKSwgUEFDS0FH
RV9WRVJTSU9OKTsKKyAgICAgIGdydWJfZW52X3NldCAoImdydWJfbWVudV90aXRsZSIsIHRpdGxl
KTsKKyAgICAgIGdydWJfZnJlZSAodGl0bGUpOworICAgICAgZ3J1Yl9lbnZfZXhwb3J0ICgiZ3J1
Yl9tZW51X3RpdGxlIik7CisgICAgfQorCiAgIGlmIChhcmdjID09IDApCiAgICAgewogICAgICAg
LyogR3Vlc3MgdGhlIGNvbmZpZyBmaWxlbmFtZS4gSXQgaXMgbmVjZXNzYXJ5IHRvIG1ha2UgQ09O
RklHIHN0YXRpYywKCjIuNDUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
