Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD75DCA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 03:44:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upfAG-0002oa-TB; Fri, 22 Aug 2025 23:43:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upfAD-0002oF-OQ
 for grub-devel@gnu.org; Fri, 22 Aug 2025 23:43:34 -0400
Received: from mail-il1-x12f.google.com ([2607:f8b0:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upfAB-0003J5-KJ
 for grub-devel@gnu.org; Fri, 22 Aug 2025 23:43:33 -0400
Received: by mail-il1-x12f.google.com with SMTP id
 e9e14a558f8ab-3ea8b3a6426so4606355ab.2
 for <grub-devel@gnu.org>; Fri, 22 Aug 2025 20:43:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755920609; x=1756525409; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1J2pgEJLMkjhMSOdLEgnEgEtP2CLvIpaByq1UcF++jE=;
 b=SkOYomsX7gp/ZdnCwK2Bs2NF+1ilWggloMW6MNNxZ+9csNk/eTl5hpzbAc+k4aV31P
 PHN6Mlkou88+vIb4sDV8vnh0r3JmdMN3ERDkxMtcWAkWNT6w8ymN6F2tXxNBHgCtKEpV
 JQmi+SsTmtDB+oM9DD86ZFq9+BRLvty8cDx5jHEiLqscKJQnpIPg9/VACXHO1Z/G+oBg
 syJeuXbzSwvpxtvrSO4RSMS6quIisIDqK49ormU2W3RbfmtTSY1P9C44++hDJA5VryTT
 vRNKyFe3Mh/aZRWUslowTrhtryBg9ukk9u7wVnkPA/L7styx2XvFlRm0WZqnBeJDjoxX
 MtVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755920609; x=1756525409;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1J2pgEJLMkjhMSOdLEgnEgEtP2CLvIpaByq1UcF++jE=;
 b=BBAzHUprTBzKM9TmZcEgfWD3u977boDFuoLUDvpgEc5EdVwtWoYRYWLeXFIc4MIuYU
 UKi9+/o6Vzfqb26KU+/vzcXlO9X/b1bmLNTZglX9vAwfwFzEblnxitrOA+w2rijEskAt
 t4tzaqEzocMfpMF6FjaGVEH8yU+NQboqJlu1R/0cs3ob25EvhPNpjvM4QWafaM0HKDdL
 17U/WNINEPp6kre6NMk3ZHNz1GLzSoNWSt2cGSBDyFS0HBG5X1poBjLuxdyvIyacZABC
 pY9kbB+v5obue4yOfQbe9rvZ7/pU8RVDX+W0VJOh18Bp7ZP8+tLQZIL+92L0plTrNsNz
 e10w==
X-Gm-Message-State: AOJu0YxEn9HKoDNTmn9xys1bkP3QgDEQeo9KUlUuM7PcDZQS+98FxE6g
 xkHigjPQtgF24p1WyGGzi/lkZfRZcUUwJ0h9GasOIzfqqAUvUjXcMSc8T/WvEVtL
X-Gm-Gg: ASbGncuUUC48bXvqxoh03XY2ovbU5Hv6BEa/Y1lCZtYIUCWg0oVtCGvLXnTlzZdSIVo
 2Fr7WIZot1x6qxOa9DLsoKO0cWCgeUo1zvhpUCOqkUYJq0xiJlXqFuL5z5ES4+hqOkWbIyAu2v+
 JgymDhM6nitg1jokgvm1oxlD483gY5Pql7VycuRpVz2MuXwfT66Xkl5w5GkDDvN0gTjqX3Vpvxl
 8E7tWTqPlLRIQenLwRggz4D3HS4Zpfkdstvv+8g9LAFyniGXXSBpl1I9EBKwujoyGG4AknyazFr
 H7dwxIw6p6RGdM09FufBg5TDjC4LT5157RzeMKY0MKJFYR+Q+y4B3n+x4bIJUIOV/2bkJ9fwCCq
 4km2hENy7W2rMWuWwMP4TE3KEvJLKpu1iJX/XbLjlt+JC10puvNp/gjjP2T3wDscgIyxKbJekI+
 Z1g39tjagZ/KGZ8A9mXCsW
X-Google-Smtp-Source: AGHT+IH4WWL7ZpARJ1Ae1CGFmQHbVgnZJfRrAv9QliMRRa+vcEig6Dt2AFa5ioohSS9kDQyxFLEzXw==
X-Received: by 2002:a05:6e02:1fce:b0:3e5:4da2:93ad with SMTP id
 e9e14a558f8ab-3e92158139dmr84208095ab.11.1755920609326; 
 Fri, 22 Aug 2025 20:43:29 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4effde5csm10509005ab.49.2025.08.22.20.43.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Aug 2025 20:43:28 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, savannah@wuthoehle.de,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/1] po: Update Translations to Build with Gettext 0.26
Date: Fri, 22 Aug 2025 22:43:17 -0500
Message-Id: <20250823034317.1509-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250823034317.1509-1-adhamilt@gmail.com>
References: <20250823034317.1509-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12f;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R2V0dGV4dCAwLjI2IHZhbGlkYXRlcyBmb3JtYXQgc3RyaW5ncy4gSW4gc29tZSBjYXNlcyBiZWZv
cmUKdGhlIEdSVUIgYnVpbGQgcHJvY2VzcyB3YXMgY29udmVydGluZyBuZXdsaW5lcyBzZXF1ZW5j
ZXMgKFxuKQp0byAoXDx0cmFuc2xhdGVkIGNoYXJhY3Rlcj4pIHdoaWNoIGlzIGludmFsaWQuIFVw
ZGF0ZSB0aGUgaW1wYWN0ZWQKbGFuZ3VhZ2UgU0VEIHNjcmlwdCBmaWxlcyB0byBlbnN1cmUgbmV3
bGluZXMgdXNlIHRoZSBjb3JyZWN0IGVzY2FwZQpzZXF1ZW5jZS4KClRoaXMgYXZvaWRzIGJ1aWxk
IGVycm9ycyBzdWNoIGFzOgpkZUBoZWJyZXcucG86ODE5MjogJ21zZ3N0cicgaXMgbm90IGEgdmFs
aWQgU2hlbGwgcHJpbnRmIGZvcm1hdCBzdHJpbmcsCnVubGlrZSAnbXNnaWQnLiBSZWFzb246IFRo
aXMgZXNjYXBlIHNlcXVlbmNlIGlzIGludmFsaWQuCgpGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5n
bnUub3JnL2J1Z3MvPzY3MzUzCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4KLS0tCiBwby9hcmFiaWMuc2VkICAgfCAyICsrCiBwby9jeXJpbGxpYy5z
ZWQgfCAyICsrCiBwby9ncmVlay5zZWQgICAgfCAyICsrCiBwby9oZWJyZXcuc2VkICAgfCAyICsr
CiA0IGZpbGVzIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3BvL2FyYWJp
Yy5zZWQgYi9wby9hcmFiaWMuc2VkCmluZGV4IDNmYmVlNzI0OC4uNTBiZWRlMGY4IDEwMDY0NAot
LS0gYS9wby9hcmFiaWMuc2VkCisrKyBiL3BvL2FyYWJpYy5zZWQKQEAgLTgxLDMgKzgxLDUgQEAg
cywlXChbMC05XSpcKdiy2YgsJVwxenUsZwogcywlXChbMC05XSpcKdmD2LMsJVwxeCxnCiBzLCVc
KFswLTldKlwp2YTZg9izLCVcMWx4LGcKIHMsJVwoWzAtOV0qXCnZhNmE2YPYsywlXDFsbHgsZwor
CitzLFxc2YYsXFxuLGcKZGlmZiAtLWdpdCBhL3BvL2N5cmlsbGljLnNlZCBiL3BvL2N5cmlsbGlj
LnNlZAppbmRleCA0NzJmMDk1MjkuLmQzZGIzODgzOCAxMDA2NDQKLS0tIGEvcG8vY3lyaWxsaWMu
c2VkCisrKyBiL3BvL2N5cmlsbGljLnNlZApAQCAtMTA0LDMgKzEwNCw1IEBAIHMsJVwoWzAtOV0q
XCnQt9GDLCVcMXp1LGcKIHMsJVwoWzAtOV0qXCnRrywlXDF4LGcKIHMsJVwoWzAtOV0qXCnQu9Gv
LCVcMWx4LGcKIHMsJVwoWzAtOV0qXCnQu9C70a8sJVwxbGx4LGcKKworcyxcXNC9LFxcbixnCmRp
ZmYgLS1naXQgYS9wby9ncmVlay5zZWQgYi9wby9ncmVlay5zZWQKaW5kZXggMGU4MTYyNWZiLi4x
YWNlNWZjZDIgMTAwNjQ0Ci0tLSBhL3BvL2dyZWVrLnNlZAorKysgYi9wby9ncmVlay5zZWQKQEAg
LTEwNiwzICsxMDYsNSBAQCBzLCVcKFswLTldKlwpzrbPhSwlXDF6dSxnCiBzLCVcKFswLTldKlwp
zr4sJVwxeCxnCiBzLCVcKFswLTldKlwpzrvOviwlXDFseCxnCiBzLCVcKFswLTldKlwpzrvOu86+
LCVcMWxseCxnCisKK3MsXFzOvSxcXG4sZwpkaWZmIC0tZ2l0IGEvcG8vaGVicmV3LnNlZCBiL3Bv
L2hlYnJldy5zZWQKaW5kZXggMzMxNzRiYmRjLi5jZTU5ZTU3NmUgMTAwNjQ0Ci0tLSBhL3BvL2hl
YnJldy5zZWQKKysrIGIvcG8vaGVicmV3LnNlZApAQCAtODksMyArODksNSBAQCBzLCVcKFswLTld
Klwp15bXlda8LCVcMXp1LGcKIHMsJVwoWzAtOV0qXCnXm9a816EsJVwxeCxnCiBzLCVcKFswLTld
Klwp15zXm9a816EsJVwxbHgsZwogcywlXChbMC05XSpcKdec15zXm9a816EsJVwxbGx4LGcKKwor
cyxcXNegLFxcbixnCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
