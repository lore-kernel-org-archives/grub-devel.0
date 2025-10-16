Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF070CCD194
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 09:10:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Jyu-0004EB-3a; Thu, 16 Oct 2025 05:09:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jys-0004DR-4E
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:09:06 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jyh-00077l-Ay
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:09:05 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-46e2e363118so3603155e9.0
 for <grub-devel@gnu.org>; Thu, 16 Oct 2025 02:08:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760605733; x=1761210533; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+/ysoGs3GQ+vyvhLjyy42DDQRUs+67g71tQBMoppCsk=;
 b=cqDh5pST5Q/Lhu5xq54tbSlrGKw/MxMuxPsOwdgNFjDFAIAn37bV4vWY5ugNDNSJEZ
 7UYKUwcUY82Vst08nlgFKNwmN6XbdIcvCP1SswexoCuXokHQ5go53Zn5b5Lf26FfwEC5
 MdMLadaqh3NNiv7Zy9h30cKwne75d7ZjH3i/bPkqgyoLZh9VoZFtQ1O+YJmU70Hj8+vK
 oXnpoMR6FAbUommvErzxBDd3oi4KcNYQ++HnknIrwPyOWWDSzJxxNx3EKGCvNAKMcaMI
 guhCWzckog3wy1QMLH8x+noxCePdgpMpMViQ3KsIIv02nXNsaAIUJ3h5WCQgSdwHuad/
 X9ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760605733; x=1761210533;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+/ysoGs3GQ+vyvhLjyy42DDQRUs+67g71tQBMoppCsk=;
 b=sAMQu5Ymntr3x1O00fMhiyhnvLUrmoy3KhWy2uGST3h8UMG3mFa5IVCJk9uNcCG65F
 gKnfGNwupX66O88u7XBs9CWM6KL9OkRuf8Pat5F3hjr4JrdVTMTLguEllBPTJnYgP+MO
 5cnAfix/7vKybo/XwkTaL0Ju9O6hiXW82eFSxjWragaltlJmmb0ObZagwEsjZVYsCy6W
 x7BqCGmQ4iQ0ntJnXEgoF8BZbwRpAsQwfhw6WYGp4ch5PrJAOKd0g8jOaSEWi6ctwuum
 GJWDvVJXACpeWnLy6mNorrNRyg/qBsw7mpHBYux6szWPcna4CjkiXwk1Mwgri9a823EN
 LFCg==
X-Gm-Message-State: AOJu0Yw2rjy1QD67MEDgxrJwBRgHOev5PB9oVc4nOrCKxt08qT996uEp
 US63HmYoFSX8hmql8nX2yl5OMCQ1sv1MzLhXwFF7mjDFt9Ieig1HHtr4g3ZreAYpfUPdH+ATUIG
 5ohhw
X-Gm-Gg: ASbGncvOi0ygbWaIEzNh62vZ6L4vH6WWqBAhSWcKM0oR4LZpQ18ySyAFlnh073aTIoJ
 jbViE5P++thnfI1EHu5PSi1E2IWoP2oV7TS2yBadcJJJV+qTZdRlOKHJg9tcE+vs+OtVpvek/93
 xlGG9xidM+7w4k4C8TkJ9MBiUNVtZ0becL0v49ZyV6eeKxH/kq6n+PMV8j2PctHUlOgu/BVqhCp
 Wx30YOqfiKGTmuTv1ijID4j0lkQ0OWxN6WRjU3SLpGlfp28c0lywVGhV0gaKCgtqJzynXSOewlZ
 nkoTWZZEjNPa4ycgaaWVhgTSuj8muzXTlOItvPXdzozjxpKtdNvQA4DXac0W/Yu4dSDRsgYaJ/1
 JP2ua8jVUW/bFRKkEwuHdKZ+xxxqxAgk4khsSN/lrm3qayOWSOzgaMYRpXXpQbcRAIHPr7lLdjD
 LvNNuWfqkYtuUilf5V77NWQ+tPo6/LSxKR5O9c0GC6
X-Google-Smtp-Source: AGHT+IG+NWSAVcz9FbN4jgUyH+sDq82ngohsqmBDrBoZ755i6jjIMTWMJabTc2ZUVFnj8IU0H2UWEQ==
X-Received: by 2002:a05:6000:4028:b0:425:825d:25d5 with SMTP id
 ffacd0b85a97d-4266e8de0demr20782049f8f.45.1760605732943; 
 Thu, 16 Oct 2025 02:08:52 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7992b63d90asm21320376b3a.24.2025.10.16.02.08.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 Oct 2025 02:08:52 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 08/10] libgcrypt: Add hardware acceleration for gcry_sha256
Date: Thu, 16 Oct 2025 17:08:24 +0800
Message-ID: <20251016090826.14983-9-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016090826.14983-1-glin@suse.com>
References: <20251016090826.14983-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=glin@suse.com; helo=mail-wm1-x336.google.com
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RW5hYmxlIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgdGhlIGdjcnlfc2hhMjU2IG1vZHVsZSB3
aGVuIGJ1aWxkaW5nCmZvciB0aGUgeDg2XzY0IEVGSSB0YXJnZXQuCgpTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAg
ICAgICAgICAgICAgIHwgIDEgKwogLi4uLzE1X2J1aWxkX3NoYTI1Nl94ODZfNjRfZWZpX29wdF9j
b2RlLnBhdGNoIHwgNDMgKysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCA0NCBp
bnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
cGF0Y2hlcy8xNV9idWlsZF9zaGEyNTZfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaAoKZGlmZiAt
LWdpdCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlz
dAppbmRleCBjZWJmNzgwYjUuLmY1MjRmOTQ0YiAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5l
eHRyYS1kaXN0CisrKyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdApAQCAtNDksNiArNDksNyBA
QCBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTEta2RmLXJl
bW92ZS11bnN1cHBvcnRlZC1rZGZzLnBhdAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xp
YmdjcnlwdC1wYXRjaGVzLzEyLWtkZi11c2UtZ3J1Yl9kaXZtb2Q2NC5wYXRjaAogRVhUUkFfRElT
VCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEzX2FkZF9od2ZlYXR1cmVzLnBh
dGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTRfZml4
X2J1aWxkX3NoYWV4dC5wYXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzE1X2J1aWxkX3NoYTI1Nl94ODZfNjRfZWZpX29wdF9jb2RlLnBhdGNoCiAKIEVY
VFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDEtbGlidGFzbjEt
ZGlzYWJsZS1jb2RlLW5vdC1uZWVkZWQtaW4tZ3J1Yi5wYXRjaAogRVhUUkFfRElTVCArPSBncnVi
LWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13
aXRoLXN0cmNweS1pbi1fYXNuMV9zdHJfY2F0LnBhdGNoCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzE1X2J1aWxkX3NoYTI1Nl94ODZfNjRfZWZpX29wdF9jb2Rl
LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xNV9idWlsZF9zaGEyNTZf
eDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAw
MDAwMDAuLjhjYWI5Yjg2NgotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGliZ2Ny
eXB0LXBhdGNoZXMvMTVfYnVpbGRfc2hhMjU2X3g4Nl82NF9lZmlfb3B0X2NvZGUucGF0Y2gKQEAg
LTAsMCArMSw0MyBAQAorRnJvbSAzNDQzYjIxM2JiODcxMTIxNDRkNzUzNjc4ZDBmMWJiYmM3MmIy
YjdhIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+CitEYXRlOiBGcmksIDE4IEp1bCAyMDI1IDE1OjIzOjI1ICswODAwCitTdWJqZWN0OiBbUEFU
Q0ggMy80XSBsaWJnY3J5cHQ6IEFkZCBoYXJkd2FyZSBhY2NlbGVyYXRpb24gZm9yIGdjcnlfc2hh
MjU2CisKK0VuYWJsZSBoYXJkd2FyZSBhY2NlbGVyYXRpb24gZm9yIHRoZSBnY3J5X3NoYTI1NiBt
b2R1bGUgd2hlbiBidWlsZGluZworZm9yIHRoZSB4ODZfNjQgRUZJIHRhcmdldC4KKworU2lnbmVk
LW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUvTWFrZWZp
bGUuZ2NyeS5kZWYgfCA4ICsrKysrKystCisgMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnku
ZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCitpbmRleCBjOGNhZjE3ZGMuLmFjMWQ5
YTA4OCAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5nY3J5LmRlZgorKysrIGIvZ3J1
Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCitAQCAtMTcsNiArMTcsNyBAQCBtb2R1bGUgPSB7Cisg
bW9kdWxlID0geworICAgbmFtZSA9IGdjcnlfYmxha2UyOworICAgY29tbW9uID0gbGliL2xpYmdj
cnlwdC1ncnViL2NpcGhlci9ibGFrZTIuYzsKKysKKyAgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZ
KSc7CisgICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkpJzsKKyB9OworQEAgLTE3Miw4ICsx
NzMsMTMgQEAgbW9kdWxlID0geworIG1vZHVsZSA9IHsKKyAgIG5hbWUgPSBnY3J5X3NoYTI1NjsK
KyAgIGNvbW1vbiA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LmM7CisrICB4ODZf
NjRfZWZpID0gbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtc3NzZTMtYW1kNjQuUzsK
KysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1hdngtYW1k
NjQuUzsKKysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1h
dngyLWJtaTItYW1kNjQuUzsKKysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lw
aGVyL3NoYTI1Ni1pbnRlbC1zaGFleHQuYzsKKysKKyAgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZ
KSAtV25vLWNhc3QtYWxpZ24nOworLSAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7Cisr
ICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkpIC1EVVNFX1NIQTI1NiAkKENQUEZMQUdTX0dD
UllfQVNNKSc7CisgfTsKKyAKKyBtb2R1bGUgPSB7CistLSAKKzIuNTEuMAorCi0tIAoyLjUxLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
