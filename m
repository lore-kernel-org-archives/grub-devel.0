Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF0E7E77180
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 08:05:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN65D-0002gA-8k; Mon, 16 Dec 2024 03:04:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65B-0002fy-VV
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:01 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65A-0000Dl-97
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:01 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-43618283d48so26470165e9.1
 for <grub-devel@gnu.org>; Mon, 16 Dec 2024 00:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734336237; x=1734941037; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=nNtVmceMKTMyLcWnQSubBgMNeRMhseczxLUd/Y+3viY=;
 b=Cb3vLe15RMK/9liNPQL9gxAdTE2xFxSD8GxSk27WNebaqlDGKd0EdnZmvyoO7M2nkU
 6vawK5tX6tj98TgVoPERV809AlBeSRdysWwGuRwQE3YryRDGexJdYYy/Un0fnOZAqqem
 ny5PXs2ZG7Pu8lV8c9xh36ccI+wUVE5Z/KCyJwq+0eVyh4MNljdbvvTpVkpERpVyrLZJ
 TDY5c4BZNxKErNwuTMsfTfIYvbI6V5dBRZf2pbUenss/VA01g6A3A6TeTvSK0PfKSsre
 pKj3C31Vd8Xvt+dI+8MFZzp7ZANVVJya7E50OQSHi4RQFQbjP3PS3GEx6oGAe6wXCwXd
 sMsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734336237; x=1734941037;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=nNtVmceMKTMyLcWnQSubBgMNeRMhseczxLUd/Y+3viY=;
 b=Img+y1Mea23Rrr0GFruYkZa64rB5I42LJ3YeB6ATrBhirN3/HmT57b+AR9zKJJPewl
 QJYAjbJr+MGiNCs7MCHOnVz4rv2YdjS+5AvlsJnaeDLYUJseuObeUu0WJYqBoy84NdUs
 iS8RuhOXNN1doAW5IxKZWqRdIKFDTnfNqbsDirX0JzE851Wxf3/DB9o0VBsdvKNS+sYs
 nLgTnkVcLYqqTmGAURiOkYBfAcUKHbZHSVdXkHIIEWOpOduphfkZybIGFnFE6PD9yR6p
 ly8x14o2/QCYXFdAcwpNujlFRlkInldUM+vYSQGACAqXw+UGhSPIBZjDLPTHWDSDqebm
 PQDw==
X-Gm-Message-State: AOJu0Yzhjjv378O3Ao1snnl9yilMmMaj4jDfzNgBFwQVJ+6QZMGRrWi5
 4gXWBI5XFfUUKVEKs6eY0xzO7iCAuPF/XLmcRLf814ixfoUnxNKhrenYcxzCCxO3gwJqyA/onkz
 Iv5M=
X-Gm-Gg: ASbGnctRE7gJSylWvrFC/SPs07Y6VIf+PywlT10tkSNpuXalkiDXzprJhB6FjT7r0m4
 QSAOr6u/PvQDZBPZtVmaUNjrVCbdP0pI6Yb21RjSUWuIJQrHsdXs5F4JIZyFPuhlOVxs6Pfy0nH
 NbcPcG+toN2uIosy55Sko87BxaVgWUrFYEe5txf41pyYDLF9c00knbz5N6gO1hoiW6VptMiIU2x
 01BBQ2KnBev/R7m/6Kd6i8G804yDqKMJLARvQATcA/w8wZSMjZwsRd/hLX9920OQG1C8QJrnQt0
 /Slir9gjELDKIRvHxnC6dFpNu39PEjnjWwiOmX+2cGVuPp8p
X-Google-Smtp-Source: AGHT+IG2AWD+bPCcMEyuLlJ1CIXo070oczLPeLsvXspYHxNw/EREzCftx/waAIocF1pRbmKwINcR8w==
X-Received: by 2002:a5d:64ee:0:b0:382:6f3:a20f with SMTP id
 ffacd0b85a97d-38880ac4eacmr9095873f8f.11.1734336236908; 
 Mon, 16 Dec 2024 00:03:56 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-218a1e62bf2sm37180565ad.213.2024.12.16.00.03.55
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Dec 2024 00:03:56 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 05/10] bootp: Process DHCPACK packet during HTTP Boot
Date: Mon, 16 Dec 2024 16:03:34 +0800
Message-ID: <20241216080339.444308-6-mchang@suse.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20241216080339.444308-1-mchang@suse.com>
References: <20241216080339.444308-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=mchang@suse.com; helo=mail-wm1-x336.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHZlbmRvciBjbGFzcyBpZGVudGlmaWVyIHdpdGggdGhlIHN0cmluZyAiSFRUUENsaWVudCIg
aXMgdXNlZCB0bwppbmRpY2F0ZSB0aGF0IHRoZSBwYWNrZXQgaXMgcmVzcG9uZGluZyB0byBhbiBI
VFRQIGJvb3QgcmVxdWVzdC4gSW4gdGhlCkRIQ1B2NCBjb25maWd1cmF0aW9uLCB0aGUgYm9vdF9m
aWxlIGZvciBIVFRQIGJvb3Qgc3BlY2lmaWVzIHRoZSBVUkwgb2YKdGhlIGJvb3QgZmlsZSwgd2hp
bGUgZm9yIFBYRSBib290LCBpdCBzcGVjaWZpZXMgdGhlIHBhdGggdG8gdGhlIGJvb3QKZmlsZS4g
Q29uc2VxdWVudGx5LCB0aGUgbmV4dC1zZXJ2ZXIgZmllbGQgYmVjb21lcyBvYnNvbGV0ZSwgYXMg
dGhlIEhUVFAKVVJMIGFscmVhZHkgZW5jb2RlcyB0aGUgc2VydmVyIGFkZHJlc3MgZm9yIHRoZSBi
b290IGZpbGUuCgpJbiBESENQdjYgY29uZmlndXJhdGlvbiwgbm8gYW1iaWd1aXR5IGluIHRoZSBi
b290X2ZpbGUsIGFzCmRoY3A2LmJvb3RmaWxlLXVybCBpcyB1c2VkIHRvIHNwZWNpZnkgdGhlIFVS
TCBmb3IgYm90aCBIVFRQIGFuZCBQWEUgYm9vdApmaWxlcy4KClRoaXMgdXBkYXRlIGFkZHMgcHJv
Y2Vzc2luZyBmb3IgdGhlICJIVFRQQ2xpZW50IiB2ZW5kb3IgY2xhc3MgaWRlbnRpZmllcgppbiBE
SENQQUNLIHBhY2tldHMsIGludGVycHJldGluZyBpdCBhcyBhbiBIVFRQIGZvcm1hdCByYXRoZXIg
dGhhbiBhIFBYRQpmb3JtYXQuCgpTaWduZWQtb2ZmLWJ5OiBLZW4gTGluIDxrZW4ubGluQGhwZS5j
b20+ClNpZ25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxyaGFyd29vZEByZWRoYXQuY29tPgpT
aWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL25ldC9ib290cC5jIHwgMjggKysrKysrKysrKysrKysrKysrKysrKysrKysrLQogaW5jbHVk
ZS9ncnViL25ldC5oICAgIHwgIDEgKwogMiBmaWxlcyBjaGFuZ2VkLCAyOCBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25ldC9ib290cC5jIGIvZ3J1
Yi1jb3JlL25ldC9ib290cC5jCmluZGV4IGNjYTcxNDNlMC4uOGJmMGNhNzgyIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvbmV0L2Jvb3RwLmMKKysrIGIvZ3J1Yi1jb3JlL25ldC9ib290cC5jCkBAIC0y
MCw2ICsyMCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9lbnYuaD4KICNpbmNsdWRlIDxncnViL2kxOG4u
aD4KICNpbmNsdWRlIDxncnViL2NvbW1hbmQuaD4KKyNpbmNsdWRlIDxncnViL25ldC5oPgogI2lu
Y2x1ZGUgPGdydWIvbmV0L2lwLmg+CiAjaW5jbHVkZSA8Z3J1Yi9uZXQvbmV0YnVmZi5oPgogI2lu
Y2x1ZGUgPGdydWIvbmV0L3VkcC5oPgpAQCAtMzMzLDYgKzMzNCw5IEBAIGdydWJfbmV0X2NvbmZp
Z3VyZV9ieV9kaGNwX2FjayAoY29uc3QgY2hhciAqbmFtZSwKICAgZ3J1Yl91aW50OF90IG9wdF9s
ZW4sIG92ZXJsb2FkID0gMDsKICAgY29uc3QgY2hhciAqYm9vdF9maWxlID0gMCwgKnNlcnZlcl9u
YW1lID0gMDsKICAgZ3J1Yl9zaXplX3QgYm9vdF9maWxlX2xlbiwgc2VydmVyX25hbWVfbGVuOwor
ICBjaGFyICp2Y2lfc2VydmVyX25hbWUgPSBOVUxMOworICBjaGFyICp2Y2lfYm9vdF9maWxlID0g
TlVMTDsKKyAgY2hhciAqdmNpX3Byb3RvY29sID0gTlVMTDsKIAogICBhZGRyLnR5cGUgPSBHUlVC
X05FVF9ORVRXT1JLX0xFVkVMX1BST1RPQ09MX0lQVjQ7CiAgIGFkZHIuaXB2NCA9IGJwLT55b3Vy
X2lwOwpAQCAtMzgyLDYgKzM4NiwyMCBAQCBncnViX25ldF9jb25maWd1cmVfYnlfZGhjcF9hY2sg
KGNvbnN0IGNoYXIgKm5hbWUsCiAgICAgICBib290X2ZpbGVfbGVuID0gc2l6ZW9mIChicC0+Ym9v
dF9maWxlKTsKICAgICB9CiAKKyAgb3B0ID0gZmluZF9kaGNwX29wdGlvbiAoYnAsIHNpemUsIEdS
VUJfTkVUX0JPT1RQX1ZFTkRPUl9DTEFTU19JREVOVElGSUVSLCAmb3B0X2xlbik7CisgIGlmIChv
cHQgJiYgb3B0X2xlbikKKyAgICB7CisgICAgICBncnViX2Vudl9zZXRfbmV0X3Byb3BlcnR5IChu
YW1lLCAidmVuZG9yX2NsYXNzX2lkZW50aWZpZXIiLCAoY29uc3QgY2hhciAqKSBvcHQsIG9wdF9s
ZW4pOworICAgICAgaWYgKGdydWJfc3RybmNtcCAoKGNvbnN0IGNoYXIgKikgb3B0LCAiSFRUUENs
aWVudCIsIG9wdF9sZW4pID09IDAKKwkgICYmIGRpc3NlY3RfdXJsIChicC0+Ym9vdF9maWxlLCAm
dmNpX3Byb3RvY29sLCAmdmNpX3NlcnZlcl9uYW1lLCAmdmNpX2Jvb3RfZmlsZSkpCisJeworCSAg
c2VydmVyX25hbWUgPSB2Y2lfc2VydmVyX25hbWU7CisJICBzZXJ2ZXJfbmFtZV9sZW4gPSBncnVi
X3N0cmxlbiAodmNpX3NlcnZlcl9uYW1lKTsKKwkgIGJvb3RfZmlsZSA9IHZjaV9ib290X2ZpbGU7
CisJICBib290X2ZpbGVfbGVuID0gZ3J1Yl9zdHJsZW4gKHZjaV9ib290X2ZpbGUpOworCX0KKyAg
ICB9CisKICAgaWYgKGJwLT5zZXJ2ZXJfaXApCiAgICAgewogICAgICAgZ3J1Yl9zbnByaW50ZiAo
c2VydmVyX2lwLCBzaXplb2YgKHNlcnZlcl9pcCksICIlZC4lZC4lZC4lZCIsCkBAIC00MjMsNyAr
NDQxLDcgQEAgZ3J1Yl9uZXRfY29uZmlndXJlX2J5X2RoY3BfYWNrIChjb25zdCBjaGFyICpuYW1l
LAogCX0KICAgICAgIGlmIChkZXZpY2UgJiYgISpkZXZpY2UpCiAJewotCSAgKmRldmljZSA9IGdy
dWJfeGFzcHJpbnRmICgidGZ0cCwlcyIsIHNlcnZlcl9uYW1lKTsKKwkgICpkZXZpY2UgPSBncnVi
X3hhc3ByaW50ZiAoIiVzLCVzIiwgdmNpX3Byb3RvY29sID8gOiAidGZ0cCIsIHNlcnZlcl9uYW1l
KTsKIAkgIGdydWJfcHJpbnRfZXJyb3IgKCk7CiAJfQogICAgIH0KQEAgLTUyNiw3ICs1NDQsMTIg
QEAgZ3J1Yl9uZXRfY29uZmlndXJlX2J5X2RoY3BfYWNrIChjb25zdCBjaGFyICpuYW1lLAogCiAg
ICAgICB2YWwgPSBncnViX21hbGxvYyAoMiAqIG9wdF9sZW4gKyA0ICsgMSk7CiAgICAgICBpZiAo
IXZhbCkKKwl7CisJICBncnViX2ZyZWUgKHZjaV9wcm90b2NvbCk7CisJICBncnViX2ZyZWUgKHZj
aV9ib290X2ZpbGUpOworCSAgZ3J1Yl9mcmVlICh2Y2lfc2VydmVyX25hbWUpOwogICAgICAgICAg
IHJldHVybiBpbnRlcjsKKwl9CiAKICAgICAgIGZvciAoaSA9IDA7IGkgPCBvcHRfbGVuOyBpKysp
CiAgICAgICAgIHsKQEAgLTU1Miw2ICs1NzUsOSBAQCBncnViX25ldF9jb25maWd1cmVfYnlfZGhj
cF9hY2sgKGNvbnN0IGNoYXIgKm5hbWUsCiAgIGVsc2UKICAgICBncnViX2Vycm5vID0gR1JVQl9F
UlJfTk9ORTsKIAorICBncnViX2ZyZWUgKHZjaV9wcm90b2NvbCk7CisgIGdydWJfZnJlZSAodmNp
X2Jvb3RfZmlsZSk7CisgIGdydWJfZnJlZSAodmNpX3NlcnZlcl9uYW1lKTsKICAgcmV0dXJuIGlu
dGVyOwogfQogCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbmV0LmggYi9pbmNsdWRlL2dydWIv
bmV0LmgKaW5kZXggM2UyNzA0ZTNhLi5lN2Q3NWI5M2EgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1
Yi9uZXQuaAorKysgYi9pbmNsdWRlL2dydWIvbmV0LmgKQEAgLTUzMCw2ICs1MzAsNyBAQCBlbnVt
CiAgICAgR1JVQl9ORVRfREhDUF9NRVNTQUdFX1RZUEUgPSA1MywKICAgICBHUlVCX05FVF9ESENQ
X1NFUlZFUl9JREVOVElGSUVSID0gNTQsCiAgICAgR1JVQl9ORVRfREhDUF9QQVJBTUVURVJfUkVR
VUVTVF9MSVNUID0gNTUsCisgICAgR1JVQl9ORVRfQk9PVFBfVkVORE9SX0NMQVNTX0lERU5USUZJ
RVIgPSA2MCwKICAgICBHUlVCX05FVF9CT09UUF9DTElFTlRfSUQgPSA2MSwKICAgICBHUlVCX05F
VF9ESENQX1RGVFBfU0VSVkVSX05BTUUgPSA2NiwKICAgICBHUlVCX05FVF9ESENQX0JPT1RGSUxF
X05BTUUgPSA2NywKLS0gCjIuNDcuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
