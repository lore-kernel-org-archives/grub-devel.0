Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E915CCA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:18:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLHe-0001Wo-Sr; Tue, 02 Sep 2025 03:18:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHc-0001WP-UK
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:24 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHa-0005PF-8Z
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:24 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3d4dcf3863dso1347283f8f.1
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797500; x=1757402300; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ws1mNSj2rS5mptiFfYbdqN8geutQYzXKMpy1y7/R/BU=;
 b=RZae2WSc+bcRVGld6FeTlFYeM80RIA9PXrju2tDseePpzoaEn5K5YgnCpKuVBvwyMW
 8UPVtYVqRDNhkZAe3+xdTxnZUILYZajxA86y4XV7RvJNyHySKEEgNrisMIU26WVd4NGN
 TCafKPaAW5Mb4eSovdnO9i11auOMdgh1swXRfM9IM4gInFor3AsWqbb1+mvRy16bx07F
 DmfmSvHQ7sLjV511+Na/cA9tJDbyBMGLmR0yApi8DJAXRxhVQxS3SpaI+tzhaVNMfBwX
 R3d4A8oa8AgSir0uU5zRFGISSfKh+iccY1b0w/TbzovR73qxZWy18/o1fxjD9k5pfqfL
 6B7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797500; x=1757402300;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ws1mNSj2rS5mptiFfYbdqN8geutQYzXKMpy1y7/R/BU=;
 b=T1PlmdVEjsbFiNqRus6ozj0Bxkt/Izq0kaGU9JOGmAfsm1hKy8j5NCUoDC64fOrgf4
 8zEWMCI7px4e5fFxAMA5m99DVKx7iMAMJhcOdXc6P2DTGIQcmJqEb8rZXzUuYnSdOtq9
 6Zqc1F1d7ynzogymFWBmxlhrlHoSYZ41z7EMU2DZrxUDDh/QKyZBjpCopaJy4PV8QlD4
 oV0oRSbmvWy/khN2NbrVt5SqDxig5/KVJ5VvS3JJVcgVb2UOmXKPXAECjg8WyNU9+N6X
 NvhbpmB414Cg/UibuUSAOAPW7U/zETMrzwNznRpWnlcB/UJ+ELsSRjKJB1B/ktA4Hmmv
 +yzA==
X-Gm-Message-State: AOJu0Yw9SRAjpd28jqXg7wMPQwg6jw6LzicTR4cpriJj/uGGepJK+Giz
 aCudMup/N7AZMkHw+Qs8Dcpdywl0qNEI/GpKuXWHYcPFvktD4IqQNl7q0ggHY9ZIiqqz07Xr7Vl
 SS8dX
X-Gm-Gg: ASbGncvoqW8L9L4612yF0KwmAeJgER9l3IkpuG6Wq26HcSDqiN9PWJ0o5RZu0DaCtLx
 sgZEAQ78ZfSQQIhaqHEDix1V4ixVZzy937K5Idecm+nxovyD499U0ovvsmAxj+NJ5/iRAtHGqoA
 kZimokoc33XI76zz7XbeB300zHRzvNFLL1OAsbihlJEy+agJAQD9mLDrxK5W4Zzk8n44mHECdvh
 3CiaJnG6Z6lbzbv6r0xn1qtVGJezrRlpWVUNroTneh7eQOv0L2UPwUk19IPzP3D4tYIvP8jadYi
 xjXiWlALzzCCw6F5PyDf7zpm7c+ZHs2esOeru0XKeoKQhqo8bQJgMpGrvZFtW4Q4HJdLZIkc/r5
 zzo6X9xm8KP9w7ks1U8/N7pNG2+dTTGNNCqq+KT2dpevjsq7+P1dKeqZxs1Bmx8A=
X-Google-Smtp-Source: AGHT+IFa3rtWqg6vmGj9E7O1gepeIuBLtqKkbUCIAMgPLGxjOCmTaXpx9nNAOTkNQcvrTMFEJ/AC/w==
X-Received: by 2002:a05:6000:2c0b:b0:3d6:5e37:8047 with SMTP id
 ffacd0b85a97d-3d65e560868mr5301467f8f.27.1756797499829; 
 Tue, 02 Sep 2025 00:18:19 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24b0e860ab5sm15542855ad.5.2025.09.02.00.18.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:19 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 04/13] libgcrypt/kdf: Get rid of gpg_err_code_from_errno()
Date: Tue,  2 Sep 2025 15:17:56 +0800
Message-ID: <20250902071805.2584-5-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=glin@suse.com; helo=mail-wr1-x42f.google.com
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
MDAwMC4uNTNjYTUyZDUzCi0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5
cHQtcGF0Y2hlcy8xMC1rZGYtdXNlLUdQRy1lcnJzLnBhdGNoCkBAIC0wLDAgKzEsNDggQEAKK0Zy
b20gODlmNzkzNTE1ZDkyN2Q4ZjcwOTliNjFkMGI3YjIwMDYxMWU1NmFjZCBNb24gU2VwIDE3IDAw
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
aWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jCitpbmRleCAwOGUzZWY2NTguLjZlMDM1MWQ4
YSAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5j
CisrKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworQEAgLTI2
NSw3ICsyNjUsNyBAQCBhcmdvbjJfaW5pdCAoYXJnb24yX2N0eF90IGEsIHVuc2lnbmVkIGludCBw
YXJhbGxlbGlzbSwKKyAgIGJsb2NrID0geHRyeW1hbGxvYyAoMTAyNCAqIG1lbW9yeV9ibG9ja3Mp
OworICAgaWYgKCFibG9jaykKKyAgICAgeworLSAgICAgIGVjID0gZ3BnX2Vycl9jb2RlX2Zyb21f
ZXJybm8gKGVycm5vKTsKKysgICAgICBlYyA9IEdQR19FUlJfT1VUX09GX01FTU9SWTsKKyAgICAg
ICByZXR1cm4gZWM7CisgICAgIH0KKyAgIG1lbXNldCAoYmxvY2ssIDAsIDEwMjQgKiBtZW1vcnlf
YmxvY2tzKTsKK0BAIC0yNzMsNyArMjczLDcgQEAgYXJnb24yX2luaXQgKGFyZ29uMl9jdHhfdCBh
LCB1bnNpZ25lZCBpbnQgcGFyYWxsZWxpc20sCisgICB0aHJlYWRfZGF0YSA9IHh0cnltYWxsb2Mg
KGEtPmxhbmVzICogc2l6ZW9mIChzdHJ1Y3QgYXJnb24yX3RocmVhZF9kYXRhKSk7CisgICBpZiAo
IXRocmVhZF9kYXRhKQorICAgICB7CistICAgICAgZWMgPSBncGdfZXJyX2NvZGVfZnJvbV9lcnJu
byAoZXJybm8pOworKyAgICAgIGVjID0gR1BHX0VSUl9PVVRfT0ZfTUVNT1JZOworICAgICAgIHhm
cmVlIChibG9jayk7CisgICAgICAgcmV0dXJuIGVjOworICAgICB9CitAQCAtNjI0LDcgKzYyNCw3
IEBAIGFyZ29uMl9vcGVuIChnY3J5X2tkZl9oZF90ICpoZCwgaW50IHN1YmFsZ28sCisgICBuID0g
b2Zmc2V0b2YgKHN0cnVjdCBhcmdvbjJfY29udGV4dCwgb3V0KSArIHRhZ2xlbjsKKyAgIGEgPSB4
dHJ5bWFsbG9jIChuKTsKKyAgIGlmICghYSkKKy0gICAgcmV0dXJuIGdwZ19lcnJfY29kZV9mcm9t
X2Vycm5vIChlcnJubyk7CisrICAgIHJldHVybiBHUEdfRVJSX09VVF9PRl9NRU1PUlk7CisgCisg
ICBhLT5hbGdvID0gR0NSWV9LREZfQVJHT04yOworICAgYS0+aGFzaF90eXBlID0gaGFzaF90eXBl
OworLS0gCisyLjUxLjAKKwotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
