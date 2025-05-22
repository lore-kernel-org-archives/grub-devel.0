Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C14FAC54E65
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 03:21:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHwUT-0001KH-Dd; Wed, 21 May 2025 23:21:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwUQ-0001Bx-Pb
 for grub-devel@gnu.org; Wed, 21 May 2025 23:21:02 -0400
Received: from mail-il1-x12d.google.com ([2607:f8b0:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwUP-00016V-03
 for grub-devel@gnu.org; Wed, 21 May 2025 23:21:02 -0400
Received: by mail-il1-x12d.google.com with SMTP id
 e9e14a558f8ab-3dc73b1bd7aso22702675ab.1
 for <grub-devel@gnu.org>; Wed, 21 May 2025 20:21:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747884058; x=1748488858; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lCSWO/F2Jpt71Ljer6AV0SzVacJWqUpO5mQghMuwgg4=;
 b=KB0JPq4qexlWehMKwB+QmLkUjSPVyWdwJjctPGh8CaqfYE+L4C+nTIVUU4a79VDg4x
 xoQ9OstIWATWmd5dQ45VfD0cmhJb1HEYBsKLzeJ4pTZXwaV91dRHt7rysPoiPiBP3kBe
 fKKeF1SWlMHYtlLB7xgJiNhAiLelQZUvzNxJEk1WNK707VD79+e4RLzP+HyikH42qh0s
 l8VlbeGKzXb5ZzpH7nkXiGxJYy511v0uHMmJ8mhyZ3v0prVFWvciutn1vHeYfNnZw41G
 2QQRptfNfa456CkHeTRpQs0FcGhTHfltnWmQ3pWWGb+1oTVqbKGbEP+HX8GxZOdNz/4q
 jiag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747884058; x=1748488858;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lCSWO/F2Jpt71Ljer6AV0SzVacJWqUpO5mQghMuwgg4=;
 b=m1P7hB83Icspuz8t2pxlwNEWEFCj66giA2hWfOyzxC6K03dLHd5NNJBWQNTXetw0/b
 VjkxpybGS2fxzG3aKp/kFhisEU5KPocveJM+wM/evKcNOclrt282NqKlOKynMAtRL528
 u8+4VoON0uC0v+kZTLd0DpeDQQFOV/iJrcG/6bWWLbkxRSFX2jv4pLQLeWYYs5c5Xw/n
 2/3UDQeCCYOVeUhEc5U8jSZURY1CMscaxZ4MuqrGm+yJiR+/OZc7p6tGrPZ9c9iibyhL
 2muvfI8jUtlxairzW2BjyUewZpZnV21E0mjL8GDNTrqppIFyPpRsaETwHIh8cy2qT18P
 aP/w==
X-Gm-Message-State: AOJu0YwH3evWiC1DDlTJ0N4QxX0w4fgEcVYco3lDd5s/9VlwokrE0jAZ
 jJubeK0Cp5iPRqOZ5vMfDmE+/7BH9x0UxwLFZ++GqQoJW1xgpoeuouLvczLV1tUP
X-Gm-Gg: ASbGncupQq18bomoXQVPQzhxPdIe5d5tgM/0/ApgeYtUn9Jp8lM1w5xPFhiPBbUFYrR
 2XP6hHiXKlMUIm1AooR720GXJUBoVoNXF4dz/5g0n1/wgpmrH3SXKo46+okl9MChak9efiwwVIW
 2A+HY9BlL9VkSmzsXYkwEcwx6fQmSev8ArGulIj4YQUyuivCS4vwA3G9tYAX6crSX/FNuwp+4Z1
 jEDQKxAH/fhrtbWktXFWEjcn2n8tvbjDglzm0kFY3Xg/cAY3Zkj9679sv722Ovm+f39tBfs6u/3
 RcLrZuWruBaWCIh5Th56Tv9tbYtQRny+dEZoPkOZ07h7w4oBCCYNa/nrpqruoyWAzUaL5/RaJX1
 7lfAsJ5CiuGHoVoAEweWBdGLXnk13N5MDaWbcQ3fW/H3zH8Dui98=
X-Google-Smtp-Source: AGHT+IFLj+rkxF7VbYfNVDvGW8bnRhf2CB92MwYL1QN3B2z3qV37VLISj75SyRDYbmxnFeE9B83sxw==
X-Received: by 2002:a05:6e02:330c:b0:3d9:24d8:8d41 with SMTP id
 e9e14a558f8ab-3db85792a88mr222458705ab.16.1747884058521; 
 Wed, 21 May 2025 20:20:58 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3dc669b21b8sm22303335ab.37.2025.05.21.20.20.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 May 2025 20:20:57 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 5/5] fs/fshelp: Avoid possible NULL pointer deference
Date: Wed, 21 May 2025 22:20:41 -0500
Message-Id: <20250522032041.32043-6-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250522032041.32043-1-adhamilt@gmail.com>
References: <20250522032041.32043-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12d;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12d.google.com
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

QXZvaWQgYXR0ZW1wdGluZyB0byBkZWZlcmVyZW5jZSBhIE5VTEwgcG9pbnRlciB0byBjYWxsIHJl
YWRfc3ltbGluayB3aGVuCnRoZSBnaXZlbiBmaWxlc3lzdGVtIGRvZXMgbm90IHByb3ZpZGUgYSBy
ZWFkX3N5bWxpbmsgZnVuY3Rpb24uIFRoaXMgY291bGQKYmUgdHJpZ2dlcmVkIGlmIHRoZSBjYWxs
aW5nIGZpbGVzeXN0ZW0gaGFkIGEgZmlsZSBtYXJrZWQgYXMgYSBzeW1saW5rLgpUaGlzIGFwcGVh
cnMgcG9zc2libGUgZm9yIEhGUyBhbmQgd2FzIG9ic2VydmVkIGR1cmluZyBmdXp6aW5nIG9mIE5U
RlMuCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4K
UmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgpSZXZp
ZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnVi
LWNvcmUvZnMvZnNoZWxwLmMgfCA1ICsrKystCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25z
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2ZzaGVscC5jIGIv
Z3J1Yi1jb3JlL2ZzL2ZzaGVscC5jCmluZGV4IGNiNDE5MzRiNC4uMTUyNzhmYjgwIDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvZnMvZnNoZWxwLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2ZzaGVscC5jCkBA
IC0yMjYsNyArMjI2LDEwIEBAIGZpbmRfZmlsZSAoY2hhciAqY3VycnBhdGgsCiAJICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9TWU1MSU5LX0xPT1AsCiAJCQkgICAgICAgTl8oInRvbyBk
ZWVwIG5lc3Rpbmcgb2Ygc3ltbGlua3MiKSk7CiAKLQkgIHN5bWxpbmsgPSByZWFkX3N5bWxpbmsg
KGN0eC0+Y3Vycm5vZGUtPm5vZGUpOworCSAgaWYgKHJlYWRfc3ltbGluayAhPSBOVUxMKQorCSAg
ICBzeW1saW5rID0gcmVhZF9zeW1saW5rIChjdHgtPmN1cnJub2RlLT5ub2RlKTsKKwkgIGVsc2UK
KwkgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJlYWRfc3ltbGluayBp
cyBOVUxMIik7CiAKIAkgIGlmICghc3ltbGluaykKIAkgICAgcmV0dXJuIGdydWJfZXJybm87Ci0t
IAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
