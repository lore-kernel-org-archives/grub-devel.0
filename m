Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE659CD343E
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 15:16:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slVGV-0008EV-Fv; Tue, 03 Sep 2024 11:16:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slVGJ-000809-Hx
 for grub-devel@gnu.org; Tue, 03 Sep 2024 11:16:08 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slVGD-0002F1-My
 for grub-devel@gnu.org; Tue, 03 Sep 2024 11:16:06 -0400
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-5c2561e8041so2736568a12.2
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 08:16:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1725376560; x=1725981360; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=EIXvhQiOV+mdxcTgvfgqQVUlgM+lMeu3OiddmEnrhDY=;
 b=Apkado1QF+SQ8Dz5zTuMuFS2y/FFDVyu1c0N8LSRWmv3IVHZRmuNLgNzVXXQe+AGd+
 hAaFSk9WMHmSF3aDqpGpj4CQaS1V9/mIP6k7U7AHxMW17diPVjxWHU4nswbwQfLrFjg2
 lxjl7ZJHT/Hpph/3SqXkAlV9ZpMkIdhihG4ek=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725376560; x=1725981360;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=EIXvhQiOV+mdxcTgvfgqQVUlgM+lMeu3OiddmEnrhDY=;
 b=djNLuvNj5e9543T+fqxzqBDg1kZfMFPsuitnD4RAQ4Z+/79zn9nWWKkzKfG4HkIdkz
 Sca4sQMx+UUyIP6hUKDoJAMALzqpvQ32/NVKGHQJVVoPulBHSid91F8C2zR/dR4yGi0q
 /O7oSjbKkmqGz909Schox5tGs3mbqaYC/K2wcjvZuGSFJnBmalhA7uoHMvnXmLdklcLs
 SUcy6hE45un2hOqMK1XSgajgdE3CaBYGScR0Sj//C/2u9Po17WVjbXV1JDNroZ0AOPWW
 /mdf0CEuyEZWG40mGHmK8HVH5Xvyq/WI3NJDc1PVw94o666QA+oBP5uhu+dhYxYX2xDX
 hxOg==
X-Gm-Message-State: AOJu0Yy6nMtdG+WzK/Aotw/iInwKiOiOY1AfefRVBc/gsm0XPId4wuZp
 XoziL2Xecsgop/Jnh0nWNT6SpDWsSuHkSfKy+Bvho9RSIMv9b71Gwfl/3fZ63+Wjf14egHnlHtb
 F4e0=
X-Google-Smtp-Source: AGHT+IG31hqYJK6mTfqRbos924SsanuoXvIPTJ31QDGGF8JUJuuHsN0GfmCBo3g1caKTvZu9oCm+4A==
X-Received: by 2002:a05:6402:210e:b0:5c2:7002:7d00 with SMTP id
 4fb4d7f45d1cf-5c270027dd7mr1462028a12.5.1725376559523; 
 Tue, 03 Sep 2024 08:15:59 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-5c226c7c076sm6620065a12.46.2024.09.03.08.15.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 08:15:59 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2 1/2] loader/efi: Reuse len variable
Date: Tue,  3 Sep 2024 16:15:46 +0100
Message-ID: <20240903151548.2142257-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29t
PgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFu
Z2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCi0tLQpDaGFuZ2VzIHNpbmNlIHYx
OgotIHNwbGl0IHBvaW50ZXIgcmVzZXQuCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9l
ZmkvbGludXguYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKaW5kZXggODAzZDI1NDFk
Li5jYmI0ODBiMzQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKKysr
IGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwpAQCAtMjI2LDcgKzIyNiw3IEBAIGdydWJf
YXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qg
c2l6ZSwgY2hhciAqYXJncykKICAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9IGxl
biA9CiAgICAgKGdydWJfc3RybGVuIChhcmdzKSArIDEpICogc2l6ZW9mIChncnViX2VmaV9jaGFy
MTZfdCk7CiAgIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zID0KLSAgICBncnViX2VmaV9hbGxv
Y2F0ZV9hbnlfcGFnZXMgKEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsb2FkZWRfaW1hZ2UtPmxv
YWRfb3B0aW9uc19zaXplKSk7CisgICAgZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChHUlVC
X0VGSV9CWVRFU19UT19QQUdFUyAobGVuKSk7CiAgIGlmICghbG9hZGVkX2ltYWdlLT5sb2FkX29w
dGlvbnMpCiAgICAgcmV0dXJuIGdydWJfZXJybm87CiAKQEAgLTI0MCw3ICsyNDAsNyBAQCBncnVi
X2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90
IHNpemUsIGNoYXIgKmFyZ3MpCiAgIC8qIFdoZW4gc3VjY2Vzc2Z1bCwgbm90IHJlYWNoZWQgKi8K
ICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAic3RhcnRfaW1hZ2UoKSByZXR1cm5lZCAw
eCUiIFBSSXhHUlVCX0VGSV9VSU5UTl9ULCBzdGF0dXMpOwogICBncnViX2VmaV9mcmVlX3BhZ2Vz
ICgoZ3J1Yl9hZGRyX3QpIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zLAotCQkgICAgICAgR1JV
Ql9FRklfQllURVNfVE9fUEFHRVMgKGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zX3NpemUpKTsK
KwkJICAgICAgIEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsZW4pKTsKIHVubG9hZDoKICAgYi0+
dW5sb2FkX2ltYWdlIChpbWFnZV9oYW5kbGUpOwogCi0tIAoyLjQ2LjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
