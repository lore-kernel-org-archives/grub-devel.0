Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE6B8CCFA18
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 07:14:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIiZx-0000OQ-Dr; Tue, 11 Nov 2025 02:14:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZp-0000HJ-CS
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:05 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZn-0001VV-8L
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:05 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-4edade7d5baso6767361cf.0
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 23:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762845242;
 x=1763450042; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l8QDSJF8tPUghOOk9krCXXJTpejXbQJH5bjskEhc8/g=;
 b=Si03Hnv2sacFh10Ub6t+RfUE0yQPZNgNE7r9uI4djBKYl4Y9Wbv7iD712ih8DmSGXh
 F35kotEG8LYlJN4gQtwVv7559euW92aOq5b0Bo+MttBFZV9HImfgAsiT3EY3ZYtqNt9r
 IFlnYdbuxSwvCb8HcfnvammeUuwunN/f7LbqfIbmFPg/wECfHWtkZ40cSD2LgCyQMvnx
 CNmZVIjy8JhcxbAU3iDEDs5awXOrXd35N3Wovc2nohiB07h2RAonz6ixWWst854r5jqr
 eTQ77AQOkwOcfM6d7BYWUxu5QTnqffxsssSpecnPTm+kummi6lSdmbB3YxFmDVi+acTC
 qBwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762845242; x=1763450042;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=l8QDSJF8tPUghOOk9krCXXJTpejXbQJH5bjskEhc8/g=;
 b=K7XaB2LVUALyM6xRRIiSGvWOdmunoQl/4hjmHBp5DzASmvw/L86G7XONk+dyqnTFQY
 GzAc0JuerGg1OwKW+bENoAzHxBHi0vMEGT/mqI85qJLEkeAMaFXNDI2JiBsdrP9fJoby
 KmYL6BUZM7XCPcZBq+vYGfAMJP5PtOXTncMMZi/t7a0FCZQrdF08WJbvn8EcOoD+Ze4F
 yqMt/J3wLWHaPD1GJ0pkqR/PiB9165cl/kke5W1cqAmqgxZgakhS2/bMcNTwWiCFtWMZ
 eXisgFeq7OZ7gz6M0ivJeGkZwSTGrznQa7s7XBUSmUU70OBXqsraSkADQh8IreJiq5Rp
 TPBA==
X-Gm-Message-State: AOJu0Yyzs0s51Mlrg5g/yHfBzkDPKMuFJz/O3ZwGymjvgqi6cFTTw9E8
 e6IUC+xlrLKOZYQZL5j0AjRFc99CWw1+5JF7VY1K3vg+8pL8qPSe32sBfdtVNekXUTc6TH6oyxz
 OSuexJQ==
X-Gm-Gg: ASbGncvCtEYc5LfPscLy5dkJy3vJJNxtOz97rd9ocyHEXJICu31ZZXsM/5iWF3SS1fA
 h4dHRGdcgpGxCZgYzEWym4b63zAPS42VYoKzNkOpN1mfLNC41fQ+XDV1A0yVbSYbP/inugwVeEI
 YOei10T+MryOnRWLZFvN7WmVBZMB4wwJWdyr02glKlAisoa65p7iFCzZAt5ZvgkhFZ2zIosA8ve
 3DbBsh0fx6n2qeW80u1IfocpsFgHVdmuG3MP8f186ICJ0D9gz1vIfCoLwVdqowugTlny0rn/X/d
 Pv41XSWNoguAI+9g40RxzYFq/HgvKYqy0C3o6wVxMN30bYSM237oUWBbMg0jfaciM5cSYPfFegk
 KXm7RZUqOkqeE0aPFMB7c142AoYg9AazRZ58kkKNqqou6zTgxZG8E2Vr1C/S0CKuPQa6HX9i+QJ
 q3cHcLRDMt+eNc04LY/70DCursWqEO4GddtmI=
X-Google-Smtp-Source: AGHT+IGTYKXy7X7lRUAqrGi59fxvgKaVIQTYZZBxnnfS5q/v7ws1arekhZvmDwr164kVkK5jaulfYw==
X-Received: by 2002:ac8:5d47:0:b0:4ec:f88c:c48 with SMTP id
 d75a77b69052e-4edcab0fb2bmr29888901cf.21.1762845242068; 
 Mon, 10 Nov 2025 23:14:02 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4eda7116927sm58893401cf.13.2025.11.10.23.14.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 23:14:01 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 3/4] bootstrap: Condense and simplify LINGUAS generation
Date: Tue, 11 Nov 2025 01:13:28 -0600
Message-Id: <b9bbe64cd8b85d52fa94b740026991b0528289d6.1762844371.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762844371.git.development@efficientek.com>
References: <cover.1762844371.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVtb3ZlIHVubmVjZXNzYXJ5IHN1YnNoZWxscy4gTG9vcCBvdmVyIGF1dG9nZW5lcmF0ZWQgcG8g
ZmlsZXMgb25seSBvbmNlLgpVc2UgZXhpc3RpbmcgTElOR1VBUyBjcmVhdGVkIGJ5IGJvb3RzdHJh
cCBpbnN0ZWFkIG9mIGZpbmRpbmcgcG8gZmlsZXMKYWdhaW4uCgpTaWduZWQtb2ZmLWJ5OiBHbGVu
biBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGJvb3RzdHJhcC5j
b25mIHwgMTkgKysrKysrKy0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9u
cygrKSwgMTIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvYm9vdHN0cmFwLmNvbmYgYi9ib290
c3RyYXAuY29uZgppbmRleCA3OWQ0MjQ4Yzg0YWEuLjcxMDQ2OTJkNDNlYSAxMDA2NDQKLS0tIGEv
Ym9vdHN0cmFwLmNvbmYKKysrIGIvYm9vdHN0cmFwLmNvbmYKQEAgLTExMywxNyArMTEzLDEyIEBA
IGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7CiAgICAgIyBsYW5ndWFnZXMuCiAgICAgYXV0b2dlbmVy
YXRlZD0iZW5AcXVvdCBlbkBoZWJyZXcgZGVAaGVicmV3IGVuQGN5cmlsbGljIGVuQGdyZWVrIGVu
QGFyYWJpYyBlbkBwaWdsYXRpbiBkZV9DSCIKIAotICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVk
OyBkbwotICAgICAgcm0gLWYgInBvLyR4LnBvIjsKLSAgICBkb25lCi0KLSAgICAoCi0gICAgICAo
Ci0gICAgICAgIGNkIHBvICYmIGxzICoucG98IGN1dCAtZC4gLWYxCi0gICAgICAgIGZvciB4IGlu
ICRhdXRvZ2VuZXJhdGVkOyBkbwotICAgICAgICAgICAgZWNobyAiJHgiOwotICAgICAgICBkb25l
Ci0gICAgICApIHwgc29ydCB8IHVuaXEgfCB4YXJncwotICAgICkgPnBvL0xJTkdVQVMKKyAgICB7
CisgICAgICBscyBwby8qLnBvIHwgeGFyZ3MgLUwgMTAwIGJhc2VuYW1lIC1zIC5wbyAtYQorICAg
ICAgZm9yIHggaW4gJGF1dG9nZW5lcmF0ZWQ7IGRvCisgICAgICAgIHJtIC1mICJwby8keC5wbyIK
KyAgICAgICAgZWNobyAiJHgiCisgICAgICBkb25lCisgICAgfSB8IHNvcnQgfCB1bmlxIHwgeGFy
Z3MgPnBvL0xJTkdVQVMKICAgZmkKIH0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
