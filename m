Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 105F6CA0FE7
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 19:32:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqcuW-0005cI-Rk; Mon, 25 Aug 2025 15:31:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqcuQ-0005aU-OC
 for grub-devel@gnu.org; Mon, 25 Aug 2025 15:31:15 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqcuG-00043V-3m
 for grub-devel@gnu.org; Mon, 25 Aug 2025 15:31:13 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-afcb7a3a085so754632466b.2
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 12:30:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756150253; x=1756755053; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LhFra3GMgGwZVzB1ilZn3DnKKrGZGDwUoYLw1ErUf5g=;
 b=CYNW45TXPwmDOJJYl7wvg/yfzTk05Qj89OHcaAtVF9nzUiInMR6Y2f+9kseNb5UsTS
 fQFFkFeGKfIrixZgJKgsrszn0WeTJmNqKQUo34c8NFrt1JysYihDa55t2/mLyMOD19wm
 U9prcBtY9CN0+11/RzGWCR4Orjdedob5Z3UmwTv1WEbeIzOHkttw9IQllL2k8Hc3mC0k
 DKsf/PgfGH+581mTdvkjT1oKiZt6470O064X5iCAONLisAB82guyX92UCstYpR8GEV1w
 iBkKplrLLx8T2Boa0hm795ZwhTdF+G2Ngy8+XMa8/DvPcMymWphCg586QuwNb6+lpiCR
 wWcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756150253; x=1756755053;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=LhFra3GMgGwZVzB1ilZn3DnKKrGZGDwUoYLw1ErUf5g=;
 b=cTiWJQJ+XZK3jJkARgZpjWl1WfhMbUVgeqx5NQy1CjDb/1XyMdtv8xz4WQHZt4cGPZ
 fnLoxkr499cXsLgZddxMp0hpWpDswjpEvvdwcP90Wij7zhYDqtliifTNiLsF3PBGl/C5
 c7xgvOVCgtd1MKkezmzO2w70vsL0G01gDuBaMDAen2wzomaaOPPQQn7yK/looU3C28op
 0MyzIZa/8XwcAEQGeHfRfWplj3WJUB3h2pI6drDxLsMf3oXn7uaf4V8XAjT9xhbxZLyP
 xJ/p5wyW2q8qx6LdK8BEoDIKKOln0QA5oaA6o6y3jdSGyKwIXdAYIo7E5yLQPHmDxH4N
 8pqw==
X-Gm-Message-State: AOJu0YyPxoXYnV9u40fSlweB4sWV5mhFpy6fxqU/UxgCdJw+I1GXp7GY
 qt1Pt50OM/lNqZQGuHJ+LWvDPtVDXg4HxYaj3XGZWtelW3VCEujuo3mcq+H/U5Auw3j3gt0n3WN
 pShCG5egzaHpr1Ay4bExUlB2XtIPcI2lm2kIv
X-Gm-Gg: ASbGnctvg97Z1xziQ6Ql4HkJCQlX1r+ZaDWSqnTaEnG3QLWTG6wfTWk6Lopdf7QsCyZ
 GN/yqv8rEoEbfCIf4vwXZPfQfosjgm0GstiMP+PXZat+k/J2VkVH6nh/dEpR0Q0fq1nH33/yXyY
 s6h7e2Kc459qx+XgoHDO/5+W+ylEHRXImsqnP2l4IEsJ7Mcv83mHY6kuJc0yeyCR0P3Ouyh/zzz
 wHoK7vUhlToLVQkgw==
X-Google-Smtp-Source: AGHT+IHndyS3Gq63QKLPq2jccYLUFY6OUQDbLYhd801BIzQeWm3DxXcABBNtJKwyMvd325uqDEXH2dntw5EAM4wyQY8=
X-Received: by 2002:a17:906:d54f:b0:afe:82f4:f96b with SMTP id
 a640c23a62f3a-afe82f500d1mr408557366b.46.1756150253021; Mon, 25 Aug 2025
 12:30:53 -0700 (PDT)
MIME-Version: 1.0
References: <CA+04=DYFyHdjOWneu+dqjJsUp6Ho8hkynq=WzORMk5OSGmRU4Q@mail.gmail.com>
 <CACF7NTiZ=r_BmWOS9VGHbsJU7B53GQLC+vBucF_ac+ympooCUw@mail.gmail.com>
In-Reply-To: <CACF7NTiZ=r_BmWOS9VGHbsJU7B53GQLC+vBucF_ac+ympooCUw@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 25 Aug 2025 14:30:41 -0500
X-Gm-Features: Ac12FXwzBlT-xlZ02wqM-UlJPYfxdADy9wte2QgS9U4Wgf3CsSS7ot0uZPWhB5g
Message-ID: <CA+04=DZba452y3oO2WbS1kHYVv4Di3iXA+dxm4RF=GFCenb4LQ@mail.gmail.com>
Subject: Re: Doc Improvements - GRUB Stack Protector and NX Support?
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

VGhhbmsgeW91IGZvciB0aGUgZmVlZGJhY2ssIHRoYXQgaGVscHMgYSBsb3QuICBJJ2xsIHRyeSB0
byBjYXB0dXJlCnRoYXQgaW4gYSBkb2MgdXBkYXRlIHBhdGNoIHNvb24taXNoLgoKU2luY2VyZWx5
LApBbmRyZXcKCk9uIE1vbiwgQXVnIDI1LCAyMDI1IGF0IDk6NTPigK9BTSBMZW8gU2FuZG92YWwg
dmlhIEdydWItZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4KPgo+Cj4gT24gU2F0
LCBBdWcgMjMsIDIwMjUgYXQgOTozNuKAr0FNIEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21h
aWwuY29tPiB3cm90ZToKPj4KPj4gSGVsbG8sCj4+Cj4+IEknbSB0YWtpbmcgYSBwYXNzIHRocm91
Z2ggdXBkYXRpbmcgdGhlIEdSVUIgZG9jcyBwcmlvciB0byB0aGUgMi4xNCBhbmQgd2FudGVkIHRv
IG1ha2Ugc3VyZSB0aGUgU2VjdXJpdHkgc2VjdGlvbiB3YXMgYXMgY29tcGxldGUgYXMgcG9zc2li
bGUuCj4+Cj4+IEkgaGFkIHNvbWUgcXVlc3Rpb25zIEkgd2FzIHdvbmRlcmluZyBpZiBhbnlvbmUg
a25ldyAtCj4+IDEuIEkgc2VlIGFuIG9wdGlvbiBmb3Igc3RhY2sgcHJvdGVjdG9yIGR1cmluZyB0
aGUgY29uZmlndXJlIHN0YWdlLCBpcyB0aGlzIG9mZmljaWFsbHkgc3VwcG9ydGVkIC8ga25vd24g
dG8gd29yaz8KPgo+Cj4gbXkgMiBjZW50czogSSByZWNlbnRseSB3b3JrZWQgb24gMSBhbmQgb24g
c3Ryb25nIHByb3RlY3Rpb24gYW5kIGl0IHNlZW1zIHRvIGJlIHdvcmtpbmcgZmluZSBmb3IgVUVG
SSBzeXN0ZW1zLiBCeSB3b3JraW5nIEkgbWVhbiB0aGUgLWZzdGFjay1wcm90ZWN0b3Itc3Ryb25n
IGdjYyBmbGFnIGlzIHRoZXJlIHdoZW4gLS1lbmFibGUtc3RhY2stcHJvdGVjdG9yPXN0cm9uZyBp
cyBpbmRpY2F0ZWQgb24gdGhlIGNvbmZpZ3VyYXRpb24gc3RlcAo+Cj4+Cj4+IDIuIFRoZXJlIHdl
cmUgc29tZSBhZGRpdGlvbnMgdG8gc3VwcG9ydCBOWCBvdmVyIHRoZSBsYXN0IGNvdXBsZSB5ZWFy
cywgaXMgdGhhdCBvZmZpY2lhbGx5IHdvcmtpbmcgLyBzdXBwb3J0ZWQgLSBhbmQgYW55IHNwZWNp
YWwgdGhpbmdzIG5lZWRlZCB0byBlbmFibGUgaXQgb24gYSBzdXBwb3J0ZWQgcGxhdGZvcm0/Cj4+
IDMuIEFueSBvdGhlciBuZXcgc2VjdXJpdHkgdG9waWNzIEkgc2hvdWxkIHRyeSB0byBjb3ZlciAo
cmVjZW50IFRQTSByZWxhdGVkIGltcHJvdmVtZW50cyBhbHJlYWR5IGFwcGVhciB0byBiZSBjYXB0
dXJlZCk/Cj4+Cj4+Cj4+IFRoYW5rcyEKPj4gQW5kcmV3Cj4+IF9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4+
IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCj4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
