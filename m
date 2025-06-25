Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ACE63C7EE2A
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:43:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQP9-0004lW-U0; Wed, 25 Jun 2025 09:43:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP3-0004ir-CZ
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:06 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQOz-0001Fw-1B
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:03 -0400
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-607cf70b00aso3069371a12.2
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:43:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858979; x=1751463779; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=J/7eNBpVmDn4AkFE/voUvavwZJhQS1C3076jycPSTdc=;
 b=JDVzk6q4fjI6rkJLnBPCzQYY4SmmKec87Q3Lm3wvE6K/kt0Q/KTcP4nfoh8yiQj5PP
 pV86Ahp2IIqs1xabSh+evZBEKscH/geDXOK4sUCq/4fr05HP+nNFkrM+NXTtDD0kSHo2
 uXUKQhmosbu6lUP287eutb+/KnNn/PpZ1g2Gc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858979; x=1751463779;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=J/7eNBpVmDn4AkFE/voUvavwZJhQS1C3076jycPSTdc=;
 b=mgl9pwktraYHeBi9vG+YnuMJamIzMNKQXTJVJ+UELuYEobdZZ/Pg6pBDAuFoGq9sBh
 YrZSAxe9iyKjfBG9qhAWc611JWdO//jpPo7QxUCHPY1FZVtyFT1V5WnTqfLC2MhJ6SrM
 Srnz66QjCq68TjLVq7iCLTGWyNmSz+QIB0M1cmKjz3sdtK0RWx9qBB95x2kZ5UOC2SD5
 5KW5N7gLCuLjffpfhxttbuuzrUiJ/5x6REEl2VKhxnA3Uxse9PjpNplpfggGwd8MnC4w
 7Y0THbdJdGBrt+9fzTkHSPKT1EmXCdSU0tn9IZUnGXlBM6V4zTMlzAhFkmennY15tK2u
 7y1w==
X-Gm-Message-State: AOJu0Yzvv90dkexX1zlKVCq6fNzkk7jeKYYEq0s9Ko6u58h0yaTQxSPp
 ZFGktlMchVnJtY4tKYh1hc3fs2kWWgJNAYpvORZPU06N7GDx0P5Fd0r9lpSNRGUV8nYoUBc+N7m
 wecDCOmM=
X-Gm-Gg: ASbGncsGWv4eJDKHnYAq5PE1NDD090yXL/On6q6wp3vRGhfSYJrXVrnGJkVpjAn84j+
 Kfag9xixHaR9EAJLhWxgM/AY3CmIk8m6r2g6vrulcPyKJzsxIjl4h+4crlMAXuDUECdFrdAvlYz
 Efa806b8P8JjHN0oFT10jD0KNBqxiQgHbyxqFmpqMJtecdY3WNEWUHZOWLIY3hE8jx1acRe1RKv
 x8T+2nuvb2G9PE45WqY87Gu9WuzilX8r2md24QsT64ACnb4L/mOBz1gT63n1/a5cCLw6h9LhCTs
 gFHQHb5OhNULhzkLZVxVBelOtc2RTRc3oe+OV88FVxY9wjI+QZlESxcHSRGyqdvVnjDG93ZHo6O
 kY5Q5041/z7+cUDapfTE6VIDIZg==
X-Google-Smtp-Source: AGHT+IEZ0IEn7nPom7DzQwCDynfJTE+AcEzVppDtO06HqmfknmWO/txTRivFNnlF7UCAstPAYG1Q3Q==
X-Received: by 2002:a05:6402:2350:b0:607:20d0:4e99 with SMTP id
 4fb4d7f45d1cf-60c4dce1882mr2240572a12.21.1750858978684; 
 Wed, 25 Jun 2025 06:42:58 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-60c2f4682e0sm2595047a12.46.2025.06.25.06.42.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jun 2025 06:42:58 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4 2/6] include/grub/charset.h: Update documentation
Date: Wed, 25 Jun 2025 14:42:39 +0100
Message-ID: <20250625134245.36800-3-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625134245.36800-1-frediano.ziglio@cloud.com>
References: <20250625134245.36800-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x52a.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

KGdydWJfc2l6ZV90KSAtMSBpcyBuZXZlciByZXR1cm5lZCwgdGhlIGZ1bmN0aW9uIGFsd2F5cyBy
ZXR1cm4KYSBub3QgbmVnYXRpdmUgdmFsdWVzLiBUaGlzIGlzIGltcG9ydGFudCBmb3Igb3ZlcmZs
b3dzIGNvbnNpZGVyYXRpb25zLgoKU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVk
aWFuby56aWdsaW9AY2xvdWQuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxka2lwZXJA
bmV0LXNwYWNlLnBsPgotLS0KIGluY2x1ZGUvZ3J1Yi9jaGFyc2V0LmggfCAzICsrLQogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9jaGFyc2V0LmggYi9pbmNsdWRlL2dydWIvY2hhcnNldC5oCmluZGV4IDMxYTNi
NTJkZC4uZGY3OWFhZTUzIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvY2hhcnNldC5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9jaGFyc2V0LmgKQEAgLTExNyw3ICsxMTcsOCBAQCBncnViX3V0ZjhfcHJv
Y2VzcyAoZ3J1Yl91aW50OF90IGMsIGdydWJfdWludDMyX3QgKmNvZGUsIGludCAqY291bnQpCiAv
KiBDb252ZXJ0IGEgKHBvc3NpYmx5IG51bGwtdGVybWluYXRlZCkgVVRGLTggc3RyaW5nIG9mIGF0
IG1vc3QgU1JDU0laRQogICAgYnl0ZXMgKGlmIFNSQ1NJWkUgaXMgLTEsIGl0IGlzIGlnbm9yZWQp
IGluIGxlbmd0aCB0byBhIFVURi0xNiBzdHJpbmcuCiAgICBSZXR1cm4gdGhlIG51bWJlciBvZiBj
aGFyYWN0ZXJzIGNvbnZlcnRlZC4gREVTVCBtdXN0IGJlIGFibGUgdG8gaG9sZAotICAgYXQgbGVh
c3QgREVTVFNJWkUgY2hhcmFjdGVycy4gSWYgYW4gaW52YWxpZCBzZXF1ZW5jZSBpcyBmb3VuZCwg
cmV0dXJuIC0xLgorICAgYXQgbGVhc3QgREVTVFNJWkUgY2hhcmFjdGVycy4gSWYgYW4gaW52YWxp
ZCBzZXF1ZW5jZSBpcyBmb3VuZCwgaXQgaXMKKyAgIHJlcGxhY2VkIGJ5IGEgcXVlc3Rpb24gbWFy
ayAoJz8nKS4KICAgIElmIFNSQ0VORCBpcyBub3QgTlVMTCwgdGhlbiAqU1JDRU5EIGlzIHNldCB0
byB0aGUgbmV4dCBieXRlIGFmdGVyIHRoZQogICAgbGFzdCBieXRlIHVzZWQgaW4gU1JDLiAgKi8K
IHN0YXRpYyBpbmxpbmUgZ3J1Yl9zaXplX3QKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
