Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4ED9CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:03:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlI-0004ux-Nw; Tue, 14 Oct 2025 23:01:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlB-0004pM-N7
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:05 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rl4-0007zg-HA
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:05 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-3ee1221ceaaso4929683f8f.3
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:00:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497250; x=1761102050; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zUuissjer+hFzC8o3hJrDEn+seJEeHh+S0X52hw7Ncs=;
 b=gErSDlZ6A8gy+Fb2cYUsBp6V+6Icr1aoUTN8SCYUkNmLgc1t+i137GxXoTzLEfQHRI
 +0vCy7ZIWwF9FoLViqG2N80Ixn59Ig5hQfHBctTBdbeo2U0pSYPq7CpPTXl9Sjt2O2Q3
 CnoT3Ud77jwwsH65tJdehnqvqOQLycXkA6mj5e1BDcDDw8xzQBf7FKMkPiimF1Z95Gwj
 Bph+2Y/mjMOh8rfjmCtg2jJ7qpH8Auz5jfNqRYMK8nw2B8HpsNALjaVsfLlagqoltmlr
 6ZZxiixMIlHCQPmDOnNz+60ephWsgsY4OS3yhGNalI5nDgFI2+KcUW3tannGyDQAxoiT
 zVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497250; x=1761102050;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zUuissjer+hFzC8o3hJrDEn+seJEeHh+S0X52hw7Ncs=;
 b=MDUFhOG0DbsOsy4VleOhMidApPNBZfeuK+8Efq1pfHwFitys8igprKOosezpjRfMXu
 k5aiwDf5EitqF7HvHIsN68RYgX14PIS3ySMHlqWgCw0Zq+7Ccqub67I6vfRDihMG8zEI
 lmjumwOVXnCQ9qU3Lhiy4TSUXoaNlhS8bnuXL2+FPcOeNxgOYmxiKmyEecIK2ozYVI8N
 SNxq+5zCY77WAtlE1S6mOtXy3BjLhznfZTpwzKgaEZ2bUM/XwDXxXzrlKSoBCCDSoVGt
 j2vRaA8hE3QAKWR9w8cQe9q5oRFYoWAnl6FXVfab8dmhGU9SHPxGb0Iby6tI7Zv90bv8
 Ve+w==
X-Gm-Message-State: AOJu0YxrsqYoroAKTe+VmyN5zbBqBu56tAY6cEhMlnOWs/forbGshhW1
 rpgVVlVbRi1QynqGf/5fj/wnE14qVEJ3ZLuNUg0/sjz/HwEkWi/L6j0yZYQDg8ySQcL/OLSphyY
 ifIKH
X-Gm-Gg: ASbGnctBIp4fHqTtvO6ScXB9F0XxYPDcbva/IZesYgFnuYlDFFphCpsF+c82evmE1j6
 RARmWAq69BacLqaKwNe5ImttVzXxjjYw6TMJFGlHBQ3w+px5tFVQuGnUPtsFbngj02dqQr0nBvy
 RCNW73Risa/OLAfKDDyRaj3ooV7zq+17pN5v5CQX5SCBIdlazh989MW7XekNIFSlghej6T5doyn
 k2LyvIwGPQgEqPcUXpJxVFVDMfR/fAWV3jrJ7ItOhm6hCL6UJZZs5N9ft0fDNQ3mim8WHE+48Sr
 geaiEo84KnRul4PkM0cuAz8E3LH9MRDRvDSFhz1lsrg4MTy2i92Oh+EEx0xmhaCUDuEe8CxWvi4
 QwmI5VLvmyeFFCN1+J1A91UMtf/NSgPDOjc8zlebzeFhoCi2JSCorkLv+MPVZNdJgIbxU/RffNV
 vSFjkKRA==
X-Google-Smtp-Source: AGHT+IFhUTTBj3DZiZW+V7zxdsXYD/8hO8g1lC/KdZbm8kfKaCzFiRh62399YUkBSZVzLzAEyZFgMw==
X-Received: by 2002:a05:6000:603:b0:425:8bff:69fe with SMTP id
 ffacd0b85a97d-4266e8e6c55mr17086809f8f.57.1760497249823; 
 Tue, 14 Oct 2025 20:00:49 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7992d0e2ab3sm16600725b3a.64.2025.10.14.20.00.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:00:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 06/13] libgcrypt/kdf: Fix 64-bit modulus on 32-bit platforms
Date: Wed, 15 Oct 2025 11:00:21 +0800
Message-ID: <20251015030028.22451-7-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=glin@suse.com; helo=mail-wr1-x435.google.com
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

VXNlIGdydWJfZGl2bW9kNjQoKSBmb3IgdGhlIDY0LWJpdCBtb2R1bHVzIHRvIHByZXZlbnQgY3Jl
YXRpb24gb2YKc3BlY2lhbCBkaXZpc2lvbiBjYWxscyBzdWNoIGFzIF9fdW1vZGRpMygpIGFuZCBf
X2FlYWJpX3VsZGl2bW9kKCkgb24KMzItYml0IHBsYXRmb3Jtcy4KClNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgICAgICAgICAg
ICAgICAgICAgICAgfCAgMSArCiAuLi4vMTIta2RmLXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoICAg
ICAgICAgICAgfCA3OSArKysrKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDgwIGlu
c2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1w
YXRjaGVzLzEyLWtkZi11c2UtZ3J1Yl9kaXZtb2Q2NC5wYXRjaAoKZGlmZiAtLWdpdCBhL2NvbmYv
TWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAppbmRleCBiYzY3
Njg1NDkuLjQ4YzJiNzVmOCAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0Cisr
KyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdApAQCAtNDYsNiArNDYsNyBAQCBFWFRSQV9ESVNU
ICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDhfc2V4cF9sZWFrLnBhdGNoCiBF
WFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDktYmxha2UyYi1o
YXNoLWJ1ZmZlcnMucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
cGF0Y2hlcy8xMC1rZGYtdXNlLUdQRy1lcnJzLnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29y
ZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTEta2RmLXJlbW92ZS11bnN1cHBvcnRlZC1rZGZzLnBh
dGNoCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTIta2Rm
LXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMS1wYXRjaGVzLzAwMDEtbGlidGFzbjEtZGlzYWJsZS1jb2RlLW5vdC1uZWVkZWQtaW4t
Z3J1Yi5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMv
MDAwMi1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRoLXN0cmNweS1pbi1fYXNuMV9zdHJfY2F0
LnBhdGNoCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEyLWtk
Zi11c2UtZ3J1Yl9kaXZtb2Q2NC5wYXRjaCBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNo
ZXMvMTIta2RmLXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0Cmlu
ZGV4IDAwMDAwMDAwMC4uNjQ0NDg1ZWJmCi0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHQtcGF0Y2hlcy8xMi1rZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0Y2gKQEAgLTAs
MCArMSw3OSBAQAorRnJvbSA5OTBhNWY3ZGYwNzYyMDBhYTAzMWIxYmNkZTZiYzRiMTNkNGYxOThl
IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+
CitEYXRlOiBNb24sIDI1IEF1ZyAyMDI1IDE2OjAxOjQ1ICswODAwCitTdWJqZWN0OiBbUEFUQ0gg
NC80XSBsaWJnY3J5cHQva2RmOiBGaXggNjQtYml0IG1vZHVsdXMgb24gMzItYml0IHBsYXRmb3Jt
cworCitVc2UgZ3J1Yl9kaXZtb2Q2NCgpIGZvciB0aGUgNjQtYml0IG1vZHVsdXMgdG8gcHJldmVu
dCBjcmVhdGlvbiBvZgorc3BlY2lhbCBkaXZpc2lvbiBjYWxscyBzdWNoIGFzIF9fdW1vZGRpMygp
IGFuZCBfX2FlYWJpX3VsZGl2bW9kKCkgb24KKzMyLWJpdCBwbGF0Zm9ybXMuCisKK1NpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgorLS0tCisgZ3J1Yi1jb3JlL2xpYi9saWJn
Y3J5cHQtZ3J1Yi9jaXBoZXIva2RmLmMgfCAxNiArKysrKysrKysrKystLS0tCisgMSBmaWxlIGNo
YW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCisKK2RpZmYgLS1naXQgYS9n
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYyBiL2dydWItY29yZS9saWIv
bGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jCitpbmRleCBjNTFhNzBlZmYuLmY0YmI1MTgwOSAx
MDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jCisr
KysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworQEAgLTM3NSw2
ICszNzUsNyBAQCBpbmRleF9hbHBoYSAoYXJnb24yX2N0eF90IGEsIGNvbnN0IHN0cnVjdCBhcmdv
bjJfdGhyZWFkX2RhdGEgKnQsCisgICB1MzIgcmVmZXJlbmNlX2FyZWFfc2l6ZTsKKyAgIHU2NCBy
ZWxhdGl2ZV9wb3NpdGlvbjsKKyAgIHUzMiBzdGFydF9wb3NpdGlvbjsKKysgIHU2NCByZW1haW5k
ZXI7CisgCisgICBpZiAodC0+cGFzcyA9PSAwKQorICAgICB7CitAQCAtNDExLDcgKzQxMiw4IEBA
IGluZGV4X2FscGhhIChhcmdvbjJfY3R4X3QgYSwgY29uc3Qgc3RydWN0IGFyZ29uMl90aHJlYWRf
ZGF0YSAqdCwKKyAgICAgICA/IDAKKyAgICAgICA6ICh0LT5zbGljZSArIDEpICogYS0+c2VnbWVu
dF9sZW5ndGg7CisgCistICByZXR1cm4gKHN0YXJ0X3Bvc2l0aW9uICsgcmVsYXRpdmVfcG9zaXRp
b24pICUgYS0+bGFuZV9sZW5ndGg7CisrICBncnViX2Rpdm1vZDY0IChzdGFydF9wb3NpdGlvbiAr
IHJlbGF0aXZlX3Bvc2l0aW9uLCBhLT5sYW5lX2xlbmd0aCwgJnJlbWFpbmRlcik7CisrICByZXR1
cm4gcmVtYWluZGVyOworIH0KKyAKKyBzdGF0aWMgdm9pZAorQEAgLTQyNSw2ICs0MjcsNyBAQCBh
cmdvbjJfY29tcHV0ZV9zZWdtZW50ICh2b2lkICpwcml2KQorICAgdTY0IGlucHV0X2Jsb2NrWzEw
MjQvc2l6ZW9mICh1NjQpXTsKKyAgIHU2NCBhZGRyZXNzX2Jsb2NrWzEwMjQvc2l6ZW9mICh1NjQp
XTsKKyAgIHU2NCAqcmFuZG9tX2Jsb2NrID0gTlVMTDsKKysgIHU2NCByZW1haW5kZXI7CisgCisg
ICBpZiAoYS0+aGFzaF90eXBlID09IEdDUllfS0RGX0FSR09OMkkKKyAgICAgICB8fCAoYS0+aGFz
aF90eXBlID09IEdDUllfS0RGX0FSR09OMklEICYmIHQtPnBhc3MgPT0gMCAmJiB0LT5zbGljZSA8
IDIpKQorQEAgLTQ0OSw3ICs0NTIsOCBAQCBhcmdvbjJfY29tcHV0ZV9zZWdtZW50ICh2b2lkICpw
cml2KQorICAgICBpID0gMDsKKyAKKyAgIGN1cnJfb2Zmc2V0ID0gdC0+bGFuZSAqIGEtPmxhbmVf
bGVuZ3RoICsgdC0+c2xpY2UgKiBhLT5zZWdtZW50X2xlbmd0aCArIGk7CistICBpZiAoKGN1cnJf
b2Zmc2V0ICUgYS0+bGFuZV9sZW5ndGgpKQorKyAgZ3J1Yl9kaXZtb2Q2NCAoY3Vycl9vZmZzZXQs
IGEtPmxhbmVfbGVuZ3RoLCAmcmVtYWluZGVyKTsKKysgIGlmIChyZW1haW5kZXIpCisgICAgIHBy
ZXZfb2Zmc2V0ID0gY3Vycl9vZmZzZXQgLSAxOworICAgZWxzZQorICAgICBwcmV2X29mZnNldCA9
IGN1cnJfb2Zmc2V0ICsgYS0+bGFuZV9sZW5ndGggLSAxOworQEAgLTQ1OSw3ICs0NjMsOCBAQCBh
cmdvbjJfY29tcHV0ZV9zZWdtZW50ICh2b2lkICpwcml2KQorICAgICAgIHU2NCAqcmVmX2Jsb2Nr
LCAqY3Vycl9ibG9jazsKKyAgICAgICB1NjQgcmFuZDY0OworIAorLSAgICAgIGlmICgoY3Vycl9v
ZmZzZXQgJSBhLT5sYW5lX2xlbmd0aCkgPT0gMSkKKysgICAgICBncnViX2Rpdm1vZDY0IChjdXJy
X29mZnNldCwgYS0+bGFuZV9sZW5ndGgsICZyZW1haW5kZXIpOworKyAgICAgIGlmIChyZW1haW5k
ZXIgPT0gMSkKKyAgICAgICAgIHByZXZfb2Zmc2V0ID0gY3Vycl9vZmZzZXQgLSAxOworIAorICAg
ICAgIGlmIChyYW5kb21fYmxvY2spCitAQCAtNDc1LDcgKzQ4MCwxMCBAQCBhcmdvbjJfY29tcHV0
ZV9zZWdtZW50ICh2b2lkICpwcml2KQorICAgICAgIGlmICh0LT5wYXNzID09IDAgJiYgdC0+c2xp
Y2UgPT0gMCkKKyAgICAgICAgIHJlZl9sYW5lID0gdC0+bGFuZTsKKyAgICAgICBlbHNlCistICAg
ICAgICByZWZfbGFuZSA9IChyYW5kNjQgPj4gMzIpICUgYS0+bGFuZXM7CisrCXsKKysJICBncnVi
X2Rpdm1vZDY0IChyYW5kNjQgPj4gMzIsIGEtPmxhbmVzLCAmcmVtYWluZGVyKTsKKysJICByZWZf
bGFuZSA9IHJlbWFpbmRlcjsKKysJfQorIAorICAgICAgIHJlZl9pbmRleCA9IGluZGV4X2FscGhh
IChhLCB0LCBpLCAocmFuZDY0ICYgMHhmZmZmZmZmZiksCisgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHJlZl9sYW5lID09IHQtPmxhbmUpOworLS0gCisyLjUxLjAKKwotLSAKMi41MS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
