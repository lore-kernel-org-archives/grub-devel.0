Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 796F9C8303F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 02:04:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqj1e-0006fn-JH; Mon, 25 Aug 2025 22:03:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj17-0006Sd-1G
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:33 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj11-0004JI-S1
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:32 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3b9edf4cf6cso4178744f8f.3
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 19:02:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756173742; x=1756778542; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2tBt2UYjv9/dllh6R6RIARmt+zN+aG9frY18vOMqweE=;
 b=SZ2JDmnOJGi9WUUs/QqfWZR09ChrrqBb/1HXD/zOQJq4omZ6N4BMzm1sAWcbh0bMwB
 EiqhUUVzFz/DhkelVfQ+W8K00SjRDdw4RKJKvcP3PbE+6OoDEjrxjLAJFVx1Pu1COyNY
 S4op0cZbp61FlYYba1rxBzPDpW5ekGs+jeGiXNa2iwnojQoGBzmHcKWYNUnx/zVjVlwu
 nL7GyOLHrw99d/M0fOWv/bU+weKPHenyecWutaTY68+yhovIX8wGGhM1eDrM+bR+yL+j
 Nu37reRPNCQw3XaoZImtva4Cec0dBlHEmUjn3dfV1Sx6qVU5v7ICEkOXu6xwD/mfJRjN
 BJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756173742; x=1756778542;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2tBt2UYjv9/dllh6R6RIARmt+zN+aG9frY18vOMqweE=;
 b=taoJv4wGe8mwLZ7PSuFbGm+UP/uxhQcm6d28Xvi0Udg6uttFKYFyf/bZlZXZuep90U
 8m38D7HeOeh9k+1gJzcIpu8o97774mWDH01MDf62e4IqcPKEYBZp6ro4paUIjEA+Hwbj
 UjKj0Z9ZvqMWdqWhiVdjAcEXZwymk1ZabWDvMREYRKFCliSJ3aFTefMyCB8B/juMzH0h
 GNZGyMRMbDNq7xHFHavFk/X308Km8WHRWGBJSR79Czwne+koJKT3B3NbkIJI33RMX/7g
 UkuXg6pQP0fcq4N6bDsTt9CNZvAa3j/mSayKAQ2e5OvjqRRwDB+TcqK+g+Qv89s4J9uK
 Yrng==
X-Gm-Message-State: AOJu0YyJQzabiIoHt2vGNavPsk3YWY5tq/AXI/b+MscRFAotyJWmw2rn
 E0UGpFXlABP8TUJ2o5k+qI14M9xSuQCxX6KNFwkR1KzfYCFi4KAoIPiQWFQGP4PHdXDnGb2kLGW
 e1+ni
X-Gm-Gg: ASbGncsBl/ceZNUB088mlIHRTnrsAIY85KqlAzTF3pKXFITBu8SDPydftCxp+FXP4zm
 Xt74tCQH626Uz0YFRtYLmmRUY/pYbFgD2LvEhiBoqpWrqkJ7SDK+pghdm2MHug42/byYN5DplXI
 54jNclaRY6RFqquxZVZtJUV+xWnqtKtXXYlPCyyBA936HEILmIleI2O7P3ETE/wSY4fww/eCCsX
 Xny5eBdy3PEh4Erz52+kHF4vR3AWIac9nWU6iDUXgZ1sYcWz/5i2WZBJFAzLPnE7Jwxsx9yq0fw
 jrVzRH4wbbkHFuvc7w0IIFPeoak+Jq6cIG8XME3OUEfH71BK7yCsWeyOoHpxhcmNhARovtuu1WN
 cAWH+mTcKm//dkq478pHsvdyk7S5pa+rwEwYA3nSDeFFws3xaa2YeBbH9GDWzp9c=
X-Google-Smtp-Source: AGHT+IHrv63XPzXYNeG+lR2JKHsTbXEh98IVyHtNCkfzA9k3DKObHcCk2A0nyXoMgaCErcC72L7Z2w==
X-Received: by 2002:a5d:5d84:0:b0:3b8:f863:672c with SMTP id
 ffacd0b85a97d-3c5dc5409bfmr10732401f8f.33.1756173742074; 
 Mon, 25 Aug 2025 19:02:22 -0700 (PDT)
Received: from localhost (111-240-141-138.dynamic-ip.hinet.net.
 [111.240.141.138]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b4c1b2f5a3csm3633732a12.4.2025.08.25.19.02.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 19:02:21 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 06/12] libgcrypt/kdf: Fix 64-bit modulus on 32-bit platforms
Date: Tue, 26 Aug 2025 10:01:52 +0800
Message-ID: <20250826020158.738-7-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250826020158.738-1-glin@suse.com>
References: <20250826020158.738-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
YXRpb24gb2YKX191bW9kZGkzKCkgY2FsbHMgb24gMzItYml0IHBsYXRmb3Jtcy4KClNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuZXh0cmEt
ZGlzdCAgICAgICAgICAgICAgICAgICAgICB8ICAxICsKIC4uLi8xMi1rZGYtdXNlLWdydWJfZGl2
bW9kNjQucGF0Y2ggICAgICAgICAgICB8IDc4ICsrKysrKysrKysrKysrKysrKysKIDIgZmlsZXMg
Y2hhbmdlZCwgNzkgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9s
aWIvbGliZ2NyeXB0LXBhdGNoZXMvMTIta2RmLXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoCgpkaWZm
IC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtlZmlsZS5leHRyYS1k
aXN0CmluZGV4IGFiZDQyMjdlNy4uNWQ5ZmY5MWU5IDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxl
LmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBAIC00Niw2ICs0Niw3
IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOF9zZXhw
X2xlYWsucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hl
cy8wOS1ibGFrZTJiLWhhc2gtYnVmZmVycy5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzEwLWtkZi11c2UtR1BHLWVycnMucGF0Y2gKIEVYVFJBX0RJ
U1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMS1rZGYtcmVtb3ZlLXVuc3Vw
cG9ydGVkLWtkZnMucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
cGF0Y2hlcy8xMi1rZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0Y2gKIAogRVhUUkFfRElTVCArPSBn
cnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMS1saWJ0YXNuMS1kaXNhYmxlLWNvZGUt
bm90LW5lZWRlZC1pbi1ncnViLnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGli
dGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0LXdpdGgtc3RyY3B5LWlu
LV9hc24xX3N0cl9jYXQucGF0Y2gKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0
LXBhdGNoZXMvMTIta2RmLXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtcGF0Y2hlcy8xMi1rZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0Y2gKbmV3IGZpbGUg
bW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi5mNmUxMjUxYWUKLS0tIC9kZXYvbnVsbAorKysg
Yi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEyLWtkZi11c2UtZ3J1Yl9kaXZtb2Q2
NC5wYXRjaApAQCAtMCwwICsxLDc4IEBACitGcm9tIDIzMjEzM2Q1NjcyYTg5ZjVlNWE0NTExNjE3
MWU4MDJjMWViYWIyZTcgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8
Z2xpbkBzdXNlLmNvbT4KK0RhdGU6IE1vbiwgMjUgQXVnIDIwMjUgMTY6MDE6NDUgKzA4MDAKK1N1
YmplY3Q6IFtQQVRDSCA0LzRdIGxpYmdjcnlwdC9rZGY6IEZpeCA2NC1iaXQgbW9kdWx1cyBvbiAz
Mi1iaXQgcGxhdGZvcm1zCisKK1VzZSBncnViX2Rpdm1vZDY0KCkgZm9yIHRoZSA2NC1iaXQgbW9k
dWx1cyB0byBwcmV2ZW50IGNyZWF0aW9uIG9mCitfX3Vtb2RkaTMoKSBjYWxscyBvbiAzMi1iaXQg
cGxhdGZvcm1zLgorCitTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0t
LQorIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jIHwgMTYgKysrKysr
KysrKysrLS0tLQorIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9u
cygtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIv
a2RmLmMgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworaW5kZXgg
NmU4MjVkM2U4Li5lMGExYjI5MDEgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1ncnViL2NpcGhlci9rZGYuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9j
aXBoZXIva2RmLmMKK0BAIC0zNzAsNiArMzcwLDcgQEAgaW5kZXhfYWxwaGEgKGFyZ29uMl9jdHhf
dCBhLCBjb25zdCBzdHJ1Y3QgYXJnb24yX3RocmVhZF9kYXRhICp0LAorICAgdTMyIHJlZmVyZW5j
ZV9hcmVhX3NpemU7CisgICB1NjQgcmVsYXRpdmVfcG9zaXRpb247CisgICB1MzIgc3RhcnRfcG9z
aXRpb247CisrICB1NjQgcmVtYWluZGVyOworIAorICAgaWYgKHQtPnBhc3MgPT0gMCkKKyAgICAg
eworQEAgLTQwNiw3ICs0MDcsOCBAQCBpbmRleF9hbHBoYSAoYXJnb24yX2N0eF90IGEsIGNvbnN0
IHN0cnVjdCBhcmdvbjJfdGhyZWFkX2RhdGEgKnQsCisgICAgICAgPyAwCisgICAgICAgOiAodC0+
c2xpY2UgKyAxKSAqIGEtPnNlZ21lbnRfbGVuZ3RoOworIAorLSAgcmV0dXJuIChzdGFydF9wb3Np
dGlvbiArIHJlbGF0aXZlX3Bvc2l0aW9uKSAlIGEtPmxhbmVfbGVuZ3RoOworKyAgZ3J1Yl9kaXZt
b2Q2NCAoc3RhcnRfcG9zaXRpb24gKyByZWxhdGl2ZV9wb3NpdGlvbiwgYS0+bGFuZV9sZW5ndGgs
ICZyZW1haW5kZXIpOworKyAgcmV0dXJuIHJlbWFpbmRlcjsKKyB9CisgCisgc3RhdGljIHZvaWQK
K0BAIC00MjAsNiArNDIyLDcgQEAgYXJnb24yX2NvbXB1dGVfc2VnbWVudCAodm9pZCAqcHJpdikK
KyAgIHU2NCBpbnB1dF9ibG9ja1sxMDI0L3NpemVvZiAodTY0KV07CisgICB1NjQgYWRkcmVzc19i
bG9ja1sxMDI0L3NpemVvZiAodTY0KV07CisgICB1NjQgKnJhbmRvbV9ibG9jayA9IE5VTEw7Cisr
ICB1NjQgcmVtYWluZGVyOworIAorICAgaWYgKGEtPmhhc2hfdHlwZSA9PSBHQ1JZX0tERl9BUkdP
TjJJCisgICAgICAgfHwgKGEtPmhhc2hfdHlwZSA9PSBHQ1JZX0tERl9BUkdPTjJJRCAmJiB0LT5w
YXNzID09IDAgJiYgdC0+c2xpY2UgPCAyKSkKK0BAIC00NDQsNyArNDQ3LDggQEAgYXJnb24yX2Nv
bXB1dGVfc2VnbWVudCAodm9pZCAqcHJpdikKKyAgICAgaSA9IDA7CisgCisgICBjdXJyX29mZnNl
dCA9IHQtPmxhbmUgKiBhLT5sYW5lX2xlbmd0aCArIHQtPnNsaWNlICogYS0+c2VnbWVudF9sZW5n
dGggKyBpOworLSAgaWYgKChjdXJyX29mZnNldCAlIGEtPmxhbmVfbGVuZ3RoKSkKKysgIGdydWJf
ZGl2bW9kNjQgKGN1cnJfb2Zmc2V0LCBhLT5sYW5lX2xlbmd0aCwgJnJlbWFpbmRlcik7CisrICBp
ZiAocmVtYWluZGVyKQorICAgICBwcmV2X29mZnNldCA9IGN1cnJfb2Zmc2V0IC0gMTsKKyAgIGVs
c2UKKyAgICAgcHJldl9vZmZzZXQgPSBjdXJyX29mZnNldCArIGEtPmxhbmVfbGVuZ3RoIC0gMTsK
K0BAIC00NTQsNyArNDU4LDggQEAgYXJnb24yX2NvbXB1dGVfc2VnbWVudCAodm9pZCAqcHJpdikK
KyAgICAgICB1NjQgKnJlZl9ibG9jaywgKmN1cnJfYmxvY2s7CisgICAgICAgdTY0IHJhbmQ2NDsK
KyAKKy0gICAgICBpZiAoKGN1cnJfb2Zmc2V0ICUgYS0+bGFuZV9sZW5ndGgpID09IDEpCisrICAg
ICAgZ3J1Yl9kaXZtb2Q2NCAoY3Vycl9vZmZzZXQsIGEtPmxhbmVfbGVuZ3RoLCAmcmVtYWluZGVy
KTsKKysgICAgICBpZiAocmVtYWluZGVyID09IDEpCisgICAgICAgICBwcmV2X29mZnNldCA9IGN1
cnJfb2Zmc2V0IC0gMTsKKyAKKyAgICAgICBpZiAocmFuZG9tX2Jsb2NrKQorQEAgLTQ3MCw3ICs0
NzUsMTAgQEAgYXJnb24yX2NvbXB1dGVfc2VnbWVudCAodm9pZCAqcHJpdikKKyAgICAgICBpZiAo
dC0+cGFzcyA9PSAwICYmIHQtPnNsaWNlID09IDApCisgICAgICAgICByZWZfbGFuZSA9IHQtPmxh
bmU7CisgICAgICAgZWxzZQorLSAgICAgICAgcmVmX2xhbmUgPSAocmFuZDY0ID4+IDMyKSAlIGEt
PmxhbmVzOworKwl7CisrCSAgZ3J1Yl9kaXZtb2Q2NCAocmFuZDY0ID4+IDMyLCBhLT5sYW5lcywg
JnJlbWFpbmRlcik7CisrCSAgcmVmX2xhbmUgPSByZW1haW5kZXI7CisrCX0KKyAKKyAgICAgICBy
ZWZfaW5kZXggPSBpbmRleF9hbHBoYSAoYSwgdCwgaSwgKHJhbmQ2NCAmIDB4ZmZmZmZmZmYpLAor
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZWZfbGFuZSA9PSB0LT5sYW5lKTsKKy0t
IAorMi40My4wCisKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
