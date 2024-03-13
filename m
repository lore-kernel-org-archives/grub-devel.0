Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71ED0C54791
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:07:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQC3-0000Vp-6T; Wed, 13 Mar 2024 11:06:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBz-0000Ur-EM
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:55 -0400
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBt-0005Hj-DZ
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:51 -0400
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-690ae5ce241so30593956d6.2
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 08:06:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710342407; x=1710947207; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kpYcDsI+M6briD4qjQYG+D2zD6DLXgwh1H3IqVNt/RM=;
 b=gV+Hdxjbl/iXVLM8ip2LWPIkoQGEnC6TNVumnT0VyHLDDomnAaE9LW+USvxB7DTzef
 /Zk7dFfdbmhXbY7O1KnddAfXLnxhxVQWWUBlEWrvO6Gzy13dc0nZtng+//qZFEuq+Kru
 igkD7gPwm9YuLjLX0NfhDxJTDOhvD7gnNt/ag=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710342407; x=1710947207;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kpYcDsI+M6briD4qjQYG+D2zD6DLXgwh1H3IqVNt/RM=;
 b=h9Ii8s3vqkTdpk5JIMFpER+ISWKI1/2Mf0TJc+0V8tlcHggkOR8ppYsxrdr1kjPaQ6
 krd/WvbzTI/v9qhNLhy+1sKOG9Yzl7J9slekSmzpp5hdgalXbiDOefL2ffw/NQQAmqYz
 bm/EjjliahSD3gIdII0+N37YOaX6qNJR+NVA3cgQJn6b3A/qdOoG5SP/yJ6D7njRG4Da
 Ms34Oh61b2Lzelj5VItflR4fA/XP8f7zv47HcxP7h1zJDa4K8ovysz0cpp1UNcyI/uRF
 O/l2PXIqT6zpzps64s1vSNdYbvfQwu0AbmGUObNuO+O32+xLC+dvyA2YsKq2xOcLO0h9
 uSzA==
X-Gm-Message-State: AOJu0YwNWv4t3gm0467yE27vhEXNQN4XrSQs3ey1SvMoahQZhBdh1CYQ
 UprnuHFIoy9wMkG4qkSYfOy21zinWYSeG82YH7EvjGZhmiUdm/zhVkWEp10HmZXmHsTqro5IzKm
 zgg==
X-Google-Smtp-Source: AGHT+IFKcbExg32xHCfDC0TqWfQFSuyDOMhILY/iB+QL677shqOJeZILRaYMT4dW0UohQCma6B2uYQ==
X-Received: by 2002:ad4:4bad:0:b0:690:cb91:80d9 with SMTP id
 i13-20020ad44bad000000b00690cb9180d9mr90900qvw.48.1710342407050; 
 Wed, 13 Mar 2024 08:06:47 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 p10-20020a0ccb8a000000b0068fba49ae81sm4786811qvk.57.2024.03.13.08.06.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Mar 2024 08:06:46 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH 5/7] multiboot2: Add support for 64-bit entry addresses
Date: Wed, 13 Mar 2024 15:07:46 +0000
Message-ID: <20240313150748.791236-6-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240313150748.791236-1-ross.lagerwall@citrix.com>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.971,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIHN1cHBvcnQgZm9yIGVudHJ5IGFkZHJlc3NlcyB0aGF0IG1heSBiZSBlaXRoZXIgMzIgYml0
cyBvciA2NCBiaXRzIGluCnNpemUuIFRoaXMgbWF5IGJlIG5lY2Vzc2FyeSBpZiB0aGUgYmluYXJ5
IGlzIGJ1aWx0IHdpdGggYW4gZW50cnkgYWRkcmVzcwphYm92ZSA0Ry4KClNpZ25lZC1vZmYtYnk6
IFJvc3MgTGFnZXJ3YWxsIDxyb3NzLmxhZ2Vyd2FsbEBjaXRyaXguY29tPgotLS0KIGdydWItY29y
ZS9sb2FkZXIvbXVsdGlib290X21iaTIuYyB8IDEwICsrKysrKysrLS0KIGluY2x1ZGUvbXVsdGli
b290Mi5oICAgICAgICAgICAgICB8ICA2ICsrKysrLQogMiBmaWxlcyBjaGFuZ2VkLCAxMyBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
bXVsdGlib290X21iaTIuYyBiL2dydWItY29yZS9sb2FkZXIvbXVsdGlib290X21iaTIuYwppbmRl
eCAzZWM5NmUyZjI5YjkuLmMyNjhhYTYxNDI4NCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRl
ci9tdWx0aWJvb3RfbWJpMi5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvbXVsdGlib290X21iaTIu
YwpAQCAtMjA1LDEzICsyMDUsMTkgQEAgZ3J1Yl9tdWx0aWJvb3QyX2xvYWQgKGdydWJfZmlsZV90
IGZpbGUsIGNvbnN0IGNoYXIgKmZpbGVuYW1lKQogCiAgICAgICBjYXNlIE1VTFRJQk9PVF9IRUFE
RVJfVEFHX0VOVFJZX0FERFJFU1M6CiAJZW50cnlfc3BlY2lmaWVkID0gMTsKLQllbnRyeSA9ICgo
c3RydWN0IG11bHRpYm9vdF9oZWFkZXJfdGFnX2VudHJ5X2FkZHJlc3MgKikgdGFnKS0+ZW50cnlf
YWRkcjsKKwlpZiAoKHRhZy0+c2l6ZSAtIHNpemVvZihzdHJ1Y3QgbXVsdGlib290X2hlYWRlcl90
YWcpKSA9PSBzaXplb2YobXVsdGlib290X3VpbnQ2NF90KSkKKwkgIGVudHJ5ID0gKChzdHJ1Y3Qg
bXVsdGlib290X2hlYWRlcl90YWdfZW50cnlfYWRkcmVzcyAqKSB0YWcpLT5lbnRyeV9hZGRyNjQ7
CisJZWxzZQorCSAgZW50cnkgPSAoKHN0cnVjdCBtdWx0aWJvb3RfaGVhZGVyX3RhZ19lbnRyeV9h
ZGRyZXNzICopIHRhZyktPmVudHJ5X2FkZHIzMjsKIAlicmVhazsKIAogICAgICAgY2FzZSBNVUxU
SUJPT1RfSEVBREVSX1RBR19FTlRSWV9BRERSRVNTX0VGSTY0OgogI2lmIGRlZmluZWQgKEdSVUJf
TUFDSElORV9FRkkpICYmIGRlZmluZWQgKF9feDg2XzY0X18pCiAJZWZpX2VudHJ5X3NwZWNpZmll
ZCA9IDE7Ci0JZWZpX2VudHJ5ID0gKChzdHJ1Y3QgbXVsdGlib290X2hlYWRlcl90YWdfZW50cnlf
YWRkcmVzcyAqKSB0YWcpLT5lbnRyeV9hZGRyOworCWlmICgodGFnLT5zaXplIC0gc2l6ZW9mKHN0
cnVjdCBtdWx0aWJvb3RfaGVhZGVyX3RhZykpID09IHNpemVvZihtdWx0aWJvb3RfdWludDY0X3Qp
KQorCSAgZWZpX2VudHJ5ID0gKChzdHJ1Y3QgbXVsdGlib290X2hlYWRlcl90YWdfZW50cnlfYWRk
cmVzcyAqKSB0YWcpLT5lbnRyeV9hZGRyNjQ7CisJZWxzZQorCSAgZWZpX2VudHJ5ID0gKChzdHJ1
Y3QgbXVsdGlib290X2hlYWRlcl90YWdfZW50cnlfYWRkcmVzcyAqKSB0YWcpLT5lbnRyeV9hZGRy
MzI7CiAjZW5kaWYKIAlicmVhazsKIApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9tdWx0aWJvb3QyLmgg
Yi9pbmNsdWRlL211bHRpYm9vdDIuaAppbmRleCBmNDM3N2JmN2IzOTQuLmU0Nzk4YmZlZjkzNyAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9tdWx0aWJvb3QyLmgKKysrIGIvaW5jbHVkZS9tdWx0aWJvb3Qy
LmgKQEAgLTE0MCw3ICsxNDAsMTEgQEAgc3RydWN0IG11bHRpYm9vdF9oZWFkZXJfdGFnX2VudHJ5
X2FkZHJlc3MKICAgbXVsdGlib290X3VpbnQxNl90IHR5cGU7CiAgIG11bHRpYm9vdF91aW50MTZf
dCBmbGFnczsKICAgbXVsdGlib290X3VpbnQzMl90IHNpemU7Ci0gIG11bHRpYm9vdF91aW50MzJf
dCBlbnRyeV9hZGRyOworICB1bmlvbgorICB7CisgICAgbXVsdGlib290X3VpbnQzMl90IGVudHJ5
X2FkZHIzMjsKKyAgICBtdWx0aWJvb3RfdWludDY0X3QgZW50cnlfYWRkcjY0OworICB9OwogfTsK
IAogc3RydWN0IG11bHRpYm9vdF9oZWFkZXJfdGFnX2NvbnNvbGVfZmxhZ3MKLS0gCjIuNDMuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
