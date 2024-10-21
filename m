Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12534D0E6C1
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:08:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nRz-0004oh-KR; Mon, 21 Oct 2024 04:07:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nRx-0004oA-NF
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:07:37 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nRv-0001re-T4
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:07:37 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4314f38d274so57328685e9.1
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:07:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729498054; x=1730102854; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aLMo624j3IX5vyrwdruPaDHZx9qTnuANuAXvSaHHIbM=;
 b=XgVe1LDGE1EHUt1JGcuGE4vtdx6BxHIGf76ZfsdXyP1H5v0T3yRBm4p2uRYXCGQm28
 DtEAkYAsezyUjw2gtNXRv8aoDyVziHq7h6QxJsRHl2amqEmMryvHQ/6vtHxmr4ZSeAPV
 ljw0mxi4km0MieYTPe2xF5CKxkkiaofWb+finog6bKs04nCmaKQ9+WnOebuDfAVG+WSq
 HYMraTrM9aSa8eNPuJSz7M0u9GBZmB4ZUPwC4bMfQBtRcluBJheqHyrY7SVfU6OjJA3q
 X/0kwT5duQY166gNC8HYyGvH3SGENGNYLBDGsSVRdXQ+dUHGn+hiCjQ1lJBJxB9h3V2b
 Y0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729498054; x=1730102854;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aLMo624j3IX5vyrwdruPaDHZx9qTnuANuAXvSaHHIbM=;
 b=Iml4kGz9tGvI0MOA31t4bUImmRT3VBcK17nN45lIzxAu6uQhkgnG/akXR4x3EnG/k5
 hkzMwQWlpcrcNwCHQFGYRkZzqeFzvmgtiR02nvvYoBBLayL05+y6XsXBjMYg7OVwUszm
 +I+AilC3MQxS0nfCbDdcuDP2eXHxo9qAxkj2atRWS2+X03Q7kl1hoLxUD9JF7pWP04Ux
 1dM/QO2a9fH1oPhog1A7klWTWMWrpenw94LwPfrqsthG7GIPFcNe7ltTLFvYdrCjydyZ
 TivS4OEprFOJOl74sehxD8GvGjyUGijvc5L7rZA93nuQsKn4fDeY/RxX7PloDDvZHxlF
 fJQw==
X-Gm-Message-State: AOJu0YzLQqH+KHMWSTslWYmBQYHVMKZY4PVV+pG+w3VXUepXDGHdNNjF
 J7yhqJ87cRobd+yYOxlXe6ULmqdyGML7B/3iZ+vOSHKxwuD7fVMg6yVAvsKLX5hxoQs8isgubOp
 c
X-Google-Smtp-Source: AGHT+IF+xWLBeSCVxk0R0BD2jVgsziZE1GozrrlekRvT5/I6qk5IKTMdJEt5sxlYDCC4mg7SdJOgug==
X-Received: by 2002:a5d:45cd:0:b0:374:c1c5:43ca with SMTP id
 ffacd0b85a97d-37eab4d1157mr8266082f8f.32.1729498054081; 
 Mon, 21 Oct 2024 01:07:34 -0700 (PDT)
Received: from localhost (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-20e7f0de3fasm20493165ad.196.2024.10.21.01.07.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Oct 2024 01:07:33 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v20 05/33] libtasn1: replace strcat() with _asn1_str_cat()
Date: Mon, 21 Oct 2024 16:06:43 +0800
Message-ID: <20241021080712.14138-6-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241021080712.14138-1-glin@suse.com>
References: <20241021080712.14138-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=glin@suse.com; helo=mail-wm1-x335.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

c3RyY2F0KCkgaXMgbm90IGF2YWlsYWJsZSBpbiBHUlVCLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBz
dHJjYXQoKSBhbmQKX2FzbjFfc3RyY2F0KCkgd2l0aCB0aGUgYm91bmRzLWNoZWNraW5nIF9hc24x
X3N0cl9jYXQoKS4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0
PgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogLi4ubjEtcmVwbGFjZS1z
dHJjYXQtd2l0aC1fYXNuMV9zdHJfY2F0LnBhdGNoIHwgNzEgKysrKysrKysrKysrKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDcxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnVi
LWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13
aXRoLV9hc24xX3N0cl9jYXQucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRoLV9hc24xX3N0cl9j
YXQucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1y
ZXBsYWNlLXN0cmNhdC13aXRoLV9hc24xX3N0cl9jYXQucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2
NDQKaW5kZXggMDAwMDAwMDAwLi5kOTJhZTE1ODYKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNv
cmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRo
LV9hc24xX3N0cl9jYXQucGF0Y2gKQEAgLTAsMCArMSw3MSBAQAorRnJvbSBiNWVmYTcwNzYxOWZk
ZTE5MjFhM2NiZDgzZjRlZTk1YTdkOTk1ZmEwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJv
bTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitEYXRlOiBUdWUsIDIwIEF1ZyAyMDI0IDE2OjI2
OjQ1ICswODAwCitTdWJqZWN0OiBbUEFUQ0ggMDMvMTNdIGxpYnRhc24xOiByZXBsYWNlIHN0cmNh
dCgpIHdpdGggX2FzbjFfc3RyX2NhdCgpCisKK3N0cmNhdCgpIGlzIG5vdCBhdmFpbGFibGUgaW4g
R1JVQi4gVGhpcyBjb21taXQgcmVwbGFjZXMgc3RyY2F0KCkgYW5kCitfYXNuMV9zdHJjYXQoKSB3
aXRoIHRoZSBib3VuZHMtY2hlY2tpbmcgX2FzbjFfc3RyX2NhdCgpLgorCitTaWduZWQtb2ZmLWJ5
OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KK1NpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgorUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+CistLS0KKyBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2RlY29k
aW5nLmMgfCA4ICsrKystLS0tCisgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9lbGVt
ZW50LmMgIHwgMiArLQorIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvaW50LmggICAg
ICB8IDEgLQorIDMgZmlsZXMgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygt
KQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9kZWNvZGlu
Zy5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9kZWNvZGluZy5jCitpbmRleCBi
ZjljYjEzYWMuLjUxODU5ZmUzNiAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEt
Z3J1Yi9saWIvZGVjb2RpbmcuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xp
Yi9kZWNvZGluZy5jCitAQCAtMjAxNiw4ICsyMDE2LDggQEAgYXNuMV9leHBhbmRfb2N0ZXRfc3Ry
aW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMsIGFzbjFfbm9kZSAqIGVsZW1lbnQsCisg
CSAgKHAyLT50eXBlICYgQ09OU1RfQVNTSUdOKSkKKyAJeworIAkgIHN0cmNweSAobmFtZSwgZGVm
aW5pdGlvbnMtPm5hbWUpOworLQkgIHN0cmNhdCAobmFtZSwgIi4iKTsKKy0JICBzdHJjYXQgKG5h
bWUsIHAyLT5uYW1lKTsKKysJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2YgKG5hbWUpLCAi
LiIpOworKwkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFtZSksIHAyLT5uYW1lKTsK
KyAKKyAJICBsZW4gPSBzaXplb2YgKHZhbHVlKTsKKyAJICByZXN1bHQgPSBhc24xX3JlYWRfdmFs
dWUgKGRlZmluaXRpb25zLCBuYW1lLCB2YWx1ZSwgJmxlbik7CitAQCAtMjAzNCw4ICsyMDM0LDgg
QEAgYXNuMV9leHBhbmRfb2N0ZXRfc3RyaW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMs
IGFzbjFfbm9kZSAqIGVsZW1lbnQsCisgCSAgICAgIGlmIChwMikKKyAJCXsKKyAJCSAgc3RyY3B5
IChuYW1lLCBkZWZpbml0aW9ucy0+bmFtZSk7CistCQkgIHN0cmNhdCAobmFtZSwgIi4iKTsKKy0J
CSAgc3RyY2F0IChuYW1lLCBwMi0+bmFtZSk7CisrCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNp
emVvZiAobmFtZSksICIuIik7CisrCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFt
ZSksIHAyLT5uYW1lKTsKKyAKKyAJCSAgcmVzdWx0ID0gYXNuMV9jcmVhdGVfZWxlbWVudCAoZGVm
aW5pdGlvbnMsIG5hbWUsICZhdXgpOworIAkJICBpZiAocmVzdWx0ID09IEFTTjFfU1VDQ0VTUykK
K2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1lbnQuYyBi
L2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvZWxlbWVudC5jCitpbmRleCBiYzRjM2M4
ZDcuLjg2OTRmZWNiOSAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9s
aWIvZWxlbWVudC5jCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1l
bnQuYworQEAgLTY4OCw3ICs2ODgsNyBAQCBhc24xX3dyaXRlX3ZhbHVlIChhc24xX25vZGUgbm9k
ZV9yb290LCBjb25zdCBjaGFyICpuYW1lLAorICAgICAgICAgICAgICAgICByZXR1cm4gQVNOMV9N
RU1fRVJST1I7IFwKKyAgICAgICAgIH0gZWxzZSB7IFwKKyAgICAgICAgICAgICAgICAgLyogdGhp
cyBzdHJjYXQgaXMgY2hlY2tlZCAqLyBcCistICAgICAgICAgICAgICAgIGlmIChwdHIpIF9hc24x
X3N0cmNhdCAocHRyLCBkYXRhKTsgXAorKyAgICAgICAgICAgICAgICBpZiAocHRyKSBfYXNuMV9z
dHJfY2F0ICgoY2hhciAqKXB0ciwgcHRyX3NpemUsIChjb25zdCBjaGFyICopZGF0YSk7IFwKKyAg
ICAgICAgIH0KKyAKKyAvKioKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdy
dWIvbGliL2ludC5oIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9pbnQuaAoraW5k
ZXggZDk0ZDUxYzhjLi5jYWRkODBkZjYgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLWdydWIvbGliL2ludC5oCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGli
L2ludC5oCitAQCAtMTE1LDcgKzExNSw2IEBAIGV4dGVybiBjb25zdCB0YWdfYW5kX2NsYXNzX3N0
IF9hc24xX3RhZ3NbXTsKKyAjIGRlZmluZSBfYXNuMV9zdHJ0b3VsKG4sZSxiKSBzdHJ0b3VsKChj
b25zdCBjaGFyICopIG4sIGUsIGIpCisgIyBkZWZpbmUgX2FzbjFfc3RyY21wKGEsYikgc3RyY21w
KChjb25zdCBjaGFyICopYSwgKGNvbnN0IGNoYXIgKiliKQorICMgZGVmaW5lIF9hc24xX3N0cmNw
eShhLGIpIHN0cmNweSgoY2hhciAqKWEsIChjb25zdCBjaGFyICopYikKKy0jIGRlZmluZSBfYXNu
MV9zdHJjYXQoYSxiKSBzdHJjYXQoKGNoYXIgKilhLCAoY29uc3QgY2hhciAqKWIpCisgCisgIyBp
ZiBTSVpFT0ZfVU5TSUdORURfTE9OR19JTlQgPT0gOAorICMgIGRlZmluZSBfYXNuMV9zdHJ0b3U2
NChuLGUsYikgc3RydG91bCgoY29uc3QgY2hhciAqKSBuLCBlLCBiKQorLS0gCisyLjQzLjAKKwot
LSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
