Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EC34C8303F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 02:04:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqj1I-0006Ux-Nn; Mon, 25 Aug 2025 22:02:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj10-0006Pp-Uc
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:28 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj0t-0004IC-Kx
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:26 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3c6743a10e3so1982989f8f.0
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 19:02:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756173735; x=1756778535; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0Fh6Vc5NTGTyWaKsH1uwin1O4H3eE8WEwiTjK1iggtA=;
 b=Cyhv41kPGuEzJx2zyYLtHdTlCv32ZVhGNrbI//7KyzrpsJ24dqxgIRp8O/uasM3kgT
 K3Y40EXC9GY1+lghjwuiM5zaRqA7Y4AHdSEMlG6fFJgYY+1OsFL1t9lAFOnim0nneOl/
 aiyeacwivUXVwUDAIqC4LvbjRB4rfQEd4u3vc/ohFTzhBliHrzofkjbNOXPWodGl1MOs
 SctlW92ch72cXww2bCYqGmTsjcBzXpcMjBgDxcEPtS0t8fqHNPzHMAUo+KGlvIq1aMJb
 NAXo/uBiLLkxBAUpAPxI+QkbFd4OG+5159iitqbMpi2SEh4BXlYJ6OMLT+Ku7T3qiQna
 myAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756173735; x=1756778535;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0Fh6Vc5NTGTyWaKsH1uwin1O4H3eE8WEwiTjK1iggtA=;
 b=jy1oPlqUC4JesKS1kImRp0opVe6pJ1lXVUjYf3vw9ZbWynRgkJZxNvEQFVDfxyrSG2
 VKC0ntce2YT0aFShMzqFr7TMlE/yQF9q1qhlTnNQC4s91ukLpc5xFLwj4cykujZStw7N
 zNjsaFeLCrPLGD5oew3fZfiJgWbGI9/xovhElQeWc3RRRRG395Cn3nrAhUvmZyJWniSB
 ynMX1Y2UYT4Tzp9ZF5X87bSMbCgVXS9DU7YfSEE8NSJsMxd9LVNvnitqzAqaNP4XjzuL
 6FXnMrx90KW3OPtzSWrI2RgFyekqjilK6F8U4pKjohdFdu/8TbRzA7dLRyZ6r0vn9IoK
 EosQ==
X-Gm-Message-State: AOJu0YzJHlBnOXkmwt1VCsnTvMNwcFetSAaXEV/0sk81/HURaCFSLAzw
 /sfQFIqxzgFvlNH/cNGyG+FBowHrRD+ebWCfQYWT8MKHot+gH+YFbV4PkwnsB1otQJWXgNEoWdV
 L2Q/l
X-Gm-Gg: ASbGnct5+Qy+1lc2WI7Lrtny2mFpzEutEd/hTibpBhDVrDRDWDbFb3KWZ8i+r5DdFAD
 nlehbc8PqDYv6nhyCdDdLArVFgGKOTPzFNqghTZKHzQyHQhNlM5pVy+MzWrDLL9hE881vvHufkG
 u7fMgSQGxqCzVqBzZdvCR5tb2S8K7FgeokGz+Y0qhUFVSJjHCdlkyp/iOXkVkvdrXXsSBmyorBx
 vrmGg1P/8L1vIgoG3lOvjc8bkHXk/mTri5lx8GPPqnQJ3qlrq51u9rStCD/IDWFTwk+fJhiA34i
 B8aO1ciNvZwplIqyisfsB1/trilhRLVVxJ0juIyARyybS7xvPgDZQHrArybxOLjf70rXUICeesz
 rVnNQgzIvAS87RnKOKLR4z9sJ4eHwxrA4STSSIMjPBw2hE6EdkY8g
X-Google-Smtp-Source: AGHT+IHMPtmh29gXI7DSXWe6XDC/+XdAc8ncJdNkxFFml3yRGoWtrNU1168McmdP6Rc3v7uNDeSq9g==
X-Received: by 2002:a05:6000:25ee:b0:3c7:44eb:dd77 with SMTP id
 ffacd0b85a97d-3c744ebe211mr8782034f8f.12.1756173735142; 
 Mon, 25 Aug 2025 19:02:15 -0700 (PDT)
Received: from localhost (111-240-141-138.dynamic-ip.hinet.net.
 [111.240.141.138]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-771f4072ac4sm1197608b3a.34.2025.08.25.19.02.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 19:02:14 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 04/12] libgcrypt/kdf: Get rid of gpg_err_code_from_errno()
Date: Tue, 26 Aug 2025 10:01:50 +0800
Message-ID: <20250826020158.738-5-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250826020158.738-1-glin@suse.com>
References: <20250826020158.738-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3BnX2Vycl9jb2RlX2Zyb21fZXJybm8oKSByZXF1aXJlcyBsaWJnY3J5cHRfd3JhcC9tZW0uYyB3
aGljaCBpcyBub3QgaW4KTWFrZWZpbGUudXRpbGdjcnkuZGVmLiBUaGlzIGNvbW1pdCByZXBsYWNl
cyBncGdfZXJyX2NvZGVfZnJvbV9lcnJubygpCndpdGggR1BHX0VSUl8qIHRvIGF2b2lkIHRoZSBi
dWlsZCBlcnJvcnMuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0t
CiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgICAgICAgICAgICAgICAgICAgICAgfCAgMSArCiAu
Li4vMTAta2RmLXVzZS1HUEctZXJycy5wYXRjaCAgICAgICAgICAgICAgICAgfCA0OCArKysrKysr
KysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDQ5IGluc2VydGlvbnMoKykKIGNyZWF0ZSBt
b2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEwLWtkZi11c2UtR1BH
LWVycnMucGF0Y2gKCmRpZmYgLS1naXQgYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgYi9jb25m
L01ha2VmaWxlLmV4dHJhLWRpc3QKaW5kZXggOWRlZjYxNzIyLi5hYzcyYTdlY2YgMTAwNjQ0Ci0t
LSBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAorKysgYi9jb25mL01ha2VmaWxlLmV4dHJhLWRp
c3QKQEAgLTQ0LDYgKzQ0LDcgQEAgRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzA2X2JsYWtlLnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGli
Z2NyeXB0LXBhdGNoZXMvMDdfZGlzYWJsZV82NGRpdi5wYXRjaAogRVhUUkFfRElTVCArPSBncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA4X3NleHBfbGVhay5wYXRjaAogRVhUUkFfRElT
VCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA5LWJsYWtlMmItaGFzaC1idWZm
ZXJzLnBhdGNoCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMv
MTAta2RmLXVzZS1HUEctZXJycy5wYXRjaAogCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIv
bGlidGFzbjEtcGF0Y2hlcy8wMDAxLWxpYnRhc24xLWRpc2FibGUtY29kZS1ub3QtbmVlZGVkLWlu
LWdydWIucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVz
LzAwMDItbGlidGFzbjEtcmVwbGFjZS1zdHJjYXQtd2l0aC1zdHJjcHktaW4tX2FzbjFfc3RyX2Nh
dC5wYXRjaApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMC1r
ZGYtdXNlLUdQRy1lcnJzLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8x
MC1rZGYtdXNlLUdQRy1lcnJzLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAw
MDAwMC4uZTE4ZWY0ZDE1Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5
cHQtcGF0Y2hlcy8xMC1rZGYtdXNlLUdQRy1lcnJzLnBhdGNoCkBAIC0wLDAgKzEsNDggQEAKK0Zy
b20gMDM0NGI1YTFjMjA2YWFhOGVjNTkxODI0YzVkMGNjZjVkOWExZTZjMCBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKK0Zyb206IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgorRGF0ZTogTW9uLCAy
NSBBdWcgMjAyNSAxNTo1NjowMyArMDgwMAorU3ViamVjdDogW1BBVENIIDIvNF0gbGliZ2NyeXB0
L2tkZjogR2V0IHJpZCBvZiBncGdfZXJyX2NvZGVfZnJvbV9lcnJubygpCisKK2dwZ19lcnJfY29k
ZV9mcm9tX2Vycm5vKCkgcmVxdWlyZXMgbGliZ2NyeXB0X3dyYXAvbWVtLmMgd2hpY2ggaXMgbm90
IGluCitNYWtlZmlsZS51dGlsZ2NyeS5kZWYuIFRoaXMgY29tbWl0IHJlcGxhY2VzIGdwZ19lcnJf
Y29kZV9mcm9tX2Vycm5vKCkKK3dpdGggR1BHX0VSUl8qIHRvIGF2b2lkIHRoZSBidWlsZCBlcnJv
cnMuCisKK1NpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgorLS0tCisgZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIva2RmLmMgfCA2ICsrKy0tLQorIDEgZmls
ZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCisKK2RpZmYgLS1naXQg
YS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYyBiL2dydWItY29yZS9s
aWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jCitpbmRleCBmZDBjNGExMDYuLjU1Mjk0Njcy
YiAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5j
CisrKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworQEAgLTI2
MCw3ICsyNjAsNyBAQCBhcmdvbjJfaW5pdCAoYXJnb24yX2N0eF90IGEsIHVuc2lnbmVkIGludCBw
YXJhbGxlbGlzbSwKKyAgIGJsb2NrID0geHRyeW1hbGxvYyAoMTAyNCAqIG1lbW9yeV9ibG9ja3Mp
OworICAgaWYgKCFibG9jaykKKyAgICAgeworLSAgICAgIGVjID0gZ3BnX2Vycl9jb2RlX2Zyb21f
ZXJybm8gKGVycm5vKTsKKysgICAgICBlYyA9IEdQR19FUlJfT1VUX09GX01FTU9SWTsKKyAgICAg
ICByZXR1cm4gZWM7CisgICAgIH0KKyAgIG1lbXNldCAoYmxvY2ssIDAsIDEwMjQgKiBtZW1vcnlf
YmxvY2tzKTsKK0BAIC0yNjgsNyArMjY4LDcgQEAgYXJnb24yX2luaXQgKGFyZ29uMl9jdHhfdCBh
LCB1bnNpZ25lZCBpbnQgcGFyYWxsZWxpc20sCisgICB0aHJlYWRfZGF0YSA9IHh0cnltYWxsb2Mg
KGEtPmxhbmVzICogc2l6ZW9mIChzdHJ1Y3QgYXJnb24yX3RocmVhZF9kYXRhKSk7CisgICBpZiAo
IXRocmVhZF9kYXRhKQorICAgICB7CistICAgICAgZWMgPSBncGdfZXJyX2NvZGVfZnJvbV9lcnJu
byAoZXJybm8pOworKyAgICAgIGVjID0gR1BHX0VSUl9PVVRfT0ZfTUVNT1JZOworICAgICAgIHhm
cmVlIChibG9jayk7CisgICAgICAgcmV0dXJuIGVjOworICAgICB9CitAQCAtNjE5LDcgKzYxOSw3
IEBAIGFyZ29uMl9vcGVuIChnY3J5X2tkZl9oZF90ICpoZCwgaW50IHN1YmFsZ28sCisgICBuID0g
b2Zmc2V0b2YgKHN0cnVjdCBhcmdvbjJfY29udGV4dCwgb3V0KSArIHRhZ2xlbjsKKyAgIGEgPSB4
dHJ5bWFsbG9jIChuKTsKKyAgIGlmICghYSkKKy0gICAgcmV0dXJuIGdwZ19lcnJfY29kZV9mcm9t
X2Vycm5vIChlcnJubyk7CisrICAgIHJldHVybiBHUEdfRVJSX09VVF9PRl9NRU1PUlk7CisgCisg
ICBhLT5hbGdvID0gR0NSWV9LREZfQVJHT04yOworICAgYS0+aGFzaF90eXBlID0gaGFzaF90eXBl
OworLS0gCisyLjQzLjAKKwotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
