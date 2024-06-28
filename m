Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34B5CC30659
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:20:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6pU-0004um-7H; Fri, 28 Jun 2024 04:19:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pO-0004tP-Tp
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:31 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pM-0000ED-Oc
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:30 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-36743a79dceso902081f8f.0
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:19:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562766; x=1720167566; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=A0ti6OKy8qKdLekNPto8lOJXNgT1HMn9pOVwKmnEQyY=;
 b=Eexx4nN6/gMNM4A9Qr9rXqRJ72uOdhGKHxi6H6a9YYmxTKq2P1iQt1HdHWuO6HRtIH
 CoWof3ORvN/MafQfqK7A9tYjjvom/mnSRPCMcP9IjVK8cpCA5oYNZWtPq92kNsAY/KYa
 NcYkgtmtLnbLWTjT/n58+85VeUqIMvHXilacUEnwLuJUaqQNrmX3cGMZb0Npfo5eVz+z
 TPm2pPYg3O5UEb9yutlq4WCNMSmyN1S7aAmD/VS5+uaguRNSw08ApWThrGx4iEJhaLsc
 OsYVoMrbwJzXJO25dO4Qvy5ZLnGCOhq93gR8a2xZeBg578rMWOVSFNRJc7yFhJbvGm9M
 SOkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562766; x=1720167566;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=A0ti6OKy8qKdLekNPto8lOJXNgT1HMn9pOVwKmnEQyY=;
 b=ABXnJdFVfMcw+MYRcygFH5xaqpWiO/ZpuED8SH1dvy2K4tLGTQXOK2SsAxA2Fctz0R
 rPHa59AbZzzUPrAS0slYlFez5VQl7IgaxX18WhgkCYT+oZCYFDvTwCLFcamgLjI19l71
 Mb2Ka9C/JFdNb1y+nEHYPMA+r5hShpM6oDm1n99l4MGdg1C/L4eTF9qMdfcGcoQqtTqn
 84SXDX3nOl0p0I071tLGvOb645K0L/kXzEjmnMtB6TBLZlWMmMkkgUgN4LItBRFDoL4W
 818X9YuhPSWamp5RHijB23XY6p2/sZV13FBIlrtiQBBqrAoLssAgBu7K5alBMyXDh0bW
 bBmg==
X-Gm-Message-State: AOJu0YyAi5jf0y6AKurTfmwIlXFsx6YsP99W9ZG/BJxWBzIVV7XQexbc
 nKXe5JGURLZwiu6euAkCCRoIz/HxB9FFSfGycVCkCG6XapHreK5Ab1up9dfmQfEnB2+Bf4sdUh6
 i
X-Google-Smtp-Source: AGHT+IHWLTHUzeTC/6nEWAHdxlzlXZray3SSvo+XDxZUJ4i+dH9WDM1zV7nS6vvfpdhfo7PMWOYRkA==
X-Received: by 2002:a05:6000:1b0f:b0:361:e909:60c3 with SMTP id
 ffacd0b85a97d-36760a71c23mr725878f8f.9.1719562765974; 
 Fri, 28 Jun 2024 01:19:25 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-72c69b51be0sm861466a12.1.2024.06.28.01.19.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:19:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 04/25] libtasn1: use bound-checked _asn1_str_cat()
Date: Fri, 28 Jun 2024 16:18:47 +0800
Message-Id: <20240628081908.32502-5-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVtb3ZlIF9hc24xX3N0cmNhdCgpIGFuZCByZXBsYWNlIHN0cmNhdCgpIHdpdGggdGhlIGJvdW5k
LWNoZWNrZWQKX2FzbjFfc3RyX2NhdCgpIGV4Y2VwdCB0aGUgb25lIGluc2lkZSBfYXNuMV9zdHJf
Y2F0KCkuIFRoYXQgc3RyY2F0CmlzIHJlcGxhY2VkIHdpdGggc3RyY3B5LgoKU2lnbmVkLW9mZi1i
eTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgotLS0KIC4uLmFzbjEtdXNlLWJvdW5kLWNoZWNrZWQtX2FzbjFfc3Ry
X2NhdC5wYXRjaCB8IDg1ICsrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA4NSBp
bnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1w
YXRjaGVzLzAwMDItbGlidGFzbjEtdXNlLWJvdW5kLWNoZWNrZWQtX2FzbjFfc3RyX2NhdC5wYXRj
aAoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRh
c24xLXVzZS1ib3VuZC1jaGVja2VkLV9hc24xX3N0cl9jYXQucGF0Y2ggYi9ncnViLWNvcmUvbGli
L2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS11c2UtYm91bmQtY2hlY2tlZC1fYXNuMV9z
dHJfY2F0LnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uODdiYjEz
ZTA2Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAw
MDItbGlidGFzbjEtdXNlLWJvdW5kLWNoZWNrZWQtX2FzbjFfc3RyX2NhdC5wYXRjaApAQCAtMCww
ICsxLDg1IEBACitGcm9tIGQ4N2Q4ZTc4MzcxZTNhZmJkZDg3NjE5MzI5NWFiOWUzZjYwYzE0MGIg
TW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
K0RhdGU6IFR1ZSwgMjUgSnVuIDIwMjQgMTY6Mjc6NTcgKzA4MDAKK1N1YmplY3Q6IFtQQVRDSCAy
LzZdIGxpYnRhc24xOiB1c2UgYm91bmQtY2hlY2tlZCBfYXNuMV9zdHJfY2F0KCkKKworUmVtb3Zl
IF9hc24xX3N0cmNhdCgpIGFuZCByZXBsYWNlIHN0cmNhdCgpIHdpdGggdGhlIGJvdW5kLWNoZWNr
ZWQKK19hc24xX3N0cl9jYXQoKSBleGNlcHQgdGhlIG9uZSBpbnNpZGUgX2FzbjFfc3RyX2NhdCgp
LiBUaGF0IHN0cmNhdAoraXMgcmVwbGFjZWQgd2l0aCBzdHJjcHkuCisKK1NpZ25lZC1vZmYtYnk6
IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgorU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2Rl
Y29kaW5nLmMgfCA4ICsrKystLS0tCisgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9l
bGVtZW50LmMgIHwgMiArLQorIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvZ3N0ci5j
ICAgICB8IDIgKy0KKyBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2ludC5oICAgICAg
fCAxIC0KKyA0IGZpbGVzIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlvbnMoLSkK
KworZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvZGVjb2Rpbmcu
YyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvZGVjb2RpbmcuYworaW5kZXggYmY5
Y2IxM2FjLi41MTg1OWZlMzYgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdy
dWIvbGliL2RlY29kaW5nLmMKKysrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIv
ZGVjb2RpbmcuYworQEAgLTIwMTYsOCArMjAxNiw4IEBAIGFzbjFfZXhwYW5kX29jdGV0X3N0cmlu
ZyAoYXNuMV9ub2RlX2NvbnN0IGRlZmluaXRpb25zLCBhc24xX25vZGUgKiBlbGVtZW50LAorIAkg
IChwMi0+dHlwZSAmIENPTlNUX0FTU0lHTikpCisgCXsKKyAJICBzdHJjcHkgKG5hbWUsIGRlZmlu
aXRpb25zLT5uYW1lKTsKKy0JICBzdHJjYXQgKG5hbWUsICIuIik7CistCSAgc3RyY2F0IChuYW1l
LCBwMi0+bmFtZSk7CisrCSAgX2FzbjFfc3RyX2NhdCAobmFtZSwgc2l6ZW9mIChuYW1lKSwgIi4i
KTsKKysJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2YgKG5hbWUpLCBwMi0+bmFtZSk7Cisg
CisgCSAgbGVuID0gc2l6ZW9mICh2YWx1ZSk7CisgCSAgcmVzdWx0ID0gYXNuMV9yZWFkX3ZhbHVl
IChkZWZpbml0aW9ucywgbmFtZSwgdmFsdWUsICZsZW4pOworQEAgLTIwMzQsOCArMjAzNCw4IEBA
IGFzbjFfZXhwYW5kX29jdGV0X3N0cmluZyAoYXNuMV9ub2RlX2NvbnN0IGRlZmluaXRpb25zLCBh
c24xX25vZGUgKiBlbGVtZW50LAorIAkgICAgICBpZiAocDIpCisgCQl7CisgCQkgIHN0cmNweSAo
bmFtZSwgZGVmaW5pdGlvbnMtPm5hbWUpOworLQkJICBzdHJjYXQgKG5hbWUsICIuIik7CistCQkg
IHN0cmNhdCAobmFtZSwgcDItPm5hbWUpOworKwkJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXpl
b2YgKG5hbWUpLCAiLiIpOworKwkJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2YgKG5hbWUp
LCBwMi0+bmFtZSk7CisgCisgCQkgIHJlc3VsdCA9IGFzbjFfY3JlYXRlX2VsZW1lbnQgKGRlZmlu
aXRpb25zLCBuYW1lLCAmYXV4KTsKKyAJCSAgaWYgKHJlc3VsdCA9PSBBU04xX1NVQ0NFU1MpCitk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9lbGVtZW50LmMgYi9n
cnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1lbnQuYworaW5kZXggYmM0YzNjOGQ3
Li44Njk0ZmVjYjkgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGli
L2VsZW1lbnQuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9lbGVtZW50
LmMKK0BAIC02ODgsNyArNjg4LDcgQEAgYXNuMV93cml0ZV92YWx1ZSAoYXNuMV9ub2RlIG5vZGVf
cm9vdCwgY29uc3QgY2hhciAqbmFtZSwKKyAgICAgICAgICAgICAgICAgcmV0dXJuIEFTTjFfTUVN
X0VSUk9SOyBcCisgICAgICAgICB9IGVsc2UgeyBcCisgICAgICAgICAgICAgICAgIC8qIHRoaXMg
c3RyY2F0IGlzIGNoZWNrZWQgKi8gXAorLSAgICAgICAgICAgICAgICBpZiAocHRyKSBfYXNuMV9z
dHJjYXQgKHB0ciwgZGF0YSk7IFwKKysgICAgICAgICAgICAgICAgaWYgKHB0cikgX2FzbjFfc3Ry
X2NhdCAoKGNoYXIgKilwdHIsIHB0cl9zaXplLCAoY29uc3QgY2hhciAqKWRhdGEpOyBcCisgICAg
ICAgICB9CisgCisgLyoqCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnVi
L2xpYi9nc3RyLmMgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2dzdHIuYworaW5k
ZXggZWVmNDE5NTU0Li5hOWMxNmY1ZDMgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLWdydWIvbGliL2dzdHIuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xp
Yi9nc3RyLmMKK0BAIC0zNiw3ICszNiw3IEBAIF9hc24xX3N0cl9jYXQgKGNoYXIgKmRlc3QsIHNp
emVfdCBkZXN0X3RvdF9zaXplLCBjb25zdCBjaGFyICpzcmMpCisgCisgICBpZiAoZGVzdF90b3Rf
c2l6ZSAtIGRlc3Rfc2l6ZSA+IHN0cl9zaXplKQorICAgICB7CistICAgICAgc3RyY2F0IChkZXN0
LCBzcmMpOworKyAgICAgIHN0cmNweSAoZGVzdCArIGRlc3Rfc2l6ZSwgc3JjKTsKKyAgICAgfQor
ICAgZWxzZQorICAgICB7CitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnVi
L2xpYi9pbnQuaCBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvaW50LmgKK2luZGV4
IGQ5NGQ1MWM4Yy4uY2FkZDgwZGY2IDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS1ncnViL2xpYi9pbnQuaAorKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9p
bnQuaAorQEAgLTExNSw3ICsxMTUsNiBAQCBleHRlcm4gY29uc3QgdGFnX2FuZF9jbGFzc19zdCBf
YXNuMV90YWdzW107CisgIyBkZWZpbmUgX2FzbjFfc3RydG91bChuLGUsYikgc3RydG91bCgoY29u
c3QgY2hhciAqKSBuLCBlLCBiKQorICMgZGVmaW5lIF9hc24xX3N0cmNtcChhLGIpIHN0cmNtcCgo
Y29uc3QgY2hhciAqKWEsIChjb25zdCBjaGFyICopYikKKyAjIGRlZmluZSBfYXNuMV9zdHJjcHko
YSxiKSBzdHJjcHkoKGNoYXIgKilhLCAoY29uc3QgY2hhciAqKWIpCistIyBkZWZpbmUgX2FzbjFf
c3RyY2F0KGEsYikgc3RyY2F0KChjaGFyICopYSwgKGNvbnN0IGNoYXIgKiliKQorIAorICMgaWYg
U0laRU9GX1VOU0lHTkVEX0xPTkdfSU5UID09IDgKKyAjICBkZWZpbmUgX2FzbjFfc3RydG91NjQo
bixlLGIpIHN0cnRvdWwoKGNvbnN0IGNoYXIgKikgbiwgZSwgYikKKy0tIAorMi4zNS4zCisKLS0g
CjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
