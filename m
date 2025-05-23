Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AEDC2C54ED0
	for <grub-devel@archiver.kernel.org>; Fri, 23 May 2025 16:53:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIVdr-0007Tv-Bj; Fri, 23 May 2025 12:53:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uIVdp-0007Tl-KP
 for grub-devel@gnu.org; Fri, 23 May 2025 12:53:05 -0400
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uIVdo-0001F6-3R
 for grub-devel@gnu.org; Fri, 23 May 2025 12:53:05 -0400
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-af908bb32fdso118266a12.1
 for <grub-devel@gnu.org>; Fri, 23 May 2025 09:53:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748019182; x=1748623982; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=XFrFm3J21bux8sRXH47OwL3PkeIWaqyJHvKkYsxTAJ4=;
 b=nJ3E27IKCwhK7MLZKGCnXbxxvU7+SelwSJB43Ot9HRAyRWSYsxFt/BEAG9gSiVgpqC
 pHV+nac4A6qjXj6jnoPp7FuPxE27n5XbyRfzw/FO5zSrsmfpTpO6uAsc2ftZfin4+JeW
 Wphmr/QXqGleETC9cZ250cFYJ9hsAbXDfa38vTGn/2KWiJHVBCdeBQ+l1cq02K4iCu18
 xHf0GJqfwIKEo6kOCdTYOMVIjCkORrys/W10qWI3AfgUnXX9kNTGvBYb+LNmVQPDnX4n
 +/HJZ44QbIUAM22kS4bTGa5FLRnI3tLFHYymH3isPWgbKifmHMUdr3CILl7/EIav3gc5
 cBfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748019182; x=1748623982;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=XFrFm3J21bux8sRXH47OwL3PkeIWaqyJHvKkYsxTAJ4=;
 b=UpHrkgSRqSahU7eXIiDF5O+uqP/7EaskZ/NySbHgCkFvePenlCfD/vnKOsFOUd5gQQ
 PRAkDp0941+esq45h9oXD+DfYki2nqBNnkTOHNrCeQnbOE8UMTVGxqbJFtyJbCO6vqWJ
 gKPEZagYAzyfJUXxjHFMycBsiZAJJKJ8Tk+nIrd+Mau01OQ026D9PHUUnLW6lvFnIxvm
 gFoJHC69L4UEWooIxdCvcaOALSKFzJlRgQnNfqadCXaptz6fA10aQQwEnR733zKg/JCP
 WZsBjZxdXAFnQalUGcrxi3Fr2oE0WvYGX+a/SFGFg0yq2XhJ+wM5nQjv1nhrowQ41sXK
 NyWw==
X-Gm-Message-State: AOJu0YzY+iA4mxGJM1ouUGyLDKebinuwUjJb8frB5ti/Mlp9xSmRfgxp
 9JvPLw71fq1Pj5tEMWMFeqHNXURW0rv87cPrWybeBvKFxaIUc08rxo2c
X-Gm-Gg: ASbGncsgh1XEjVIJNSqOJdwu49JQ88ht3Lx7ZQl5RqxtE8o7UVuH4ukVf5pu3/bstGw
 6WNrloskjYi0RSMwSj0OL5aPdw9DY8avA/FIlEPl6qnIos+Xamxu2coIn2XYJ9Q9PXnCxrCJGqc
 vgxtlWVipmD5MpI1fsGzQR9yJcoCAx5jfW8ES768MO2FS031bboHjoiRJdZW6t6QybwxtvR+7cH
 FXWLg73jEE14z8W7gdHGR4t4aVvq8FFTDcf9eSSLQdPFB4YZwry6xX/x/rnF5cQcqxxGfSGIG/p
 sDZeg4q56JB0vqFYnPTgG6S/Tdm6U9OmDDRz3lA3E4LAQl/GsDyWFEbwIr+4sku4
X-Google-Smtp-Source: AGHT+IHKiTLkfKOxW0qZXoI1y3Jwi/s5EjjIgzek5Oh/5By3KwwHJ3/kKadOg22on1TGan4ZwRMiuA==
X-Received: by 2002:a17:903:1a30:b0:232:59b:5923 with SMTP id
 d9443c01a7336-23414e0f2ffmr2547355ad.23.1748019181963; 
 Fri, 23 May 2025 09:53:01 -0700 (PDT)
Received: from [192.168.1.5] ([223.185.128.119])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-231d4ac959esm126668655ad.33.2025.05.23.09.52.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 23 May 2025 09:53:01 -0700 (PDT)
Message-ID: <81a3f16e-1750-4443-ab21-f49429ff9864@gmail.com>
Date: Fri, 23 May 2025 22:22:57 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] cmdline: fix command line parsing in grub
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alexey.makhalov@broadcom.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
References: <20250519181955.94588-1-yesshedi@gmail.com>
 <20250519181955.94588-3-yesshedi@gmail.com>
 <aCyHlZJrEx7AmpEP@tomti.i.net-space.pl>
Content-Language: en-US
From: Shreenidhi Shedi <yesshedi@gmail.com>
In-Reply-To: <aCyHlZJrEx7AmpEP@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=yesshedi@gmail.com; helo=mail-pg1-x52f.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAvMDUvMjUgMTk6MTUsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBNb24sIE1heSAxOSwg
MjAyNSBhdCAxMTo0OTo1NVBNICswNTMwLCBTaHJlZW5pZGhpIFNoZWRpIHdyb3RlOgo+PiBGcm9t
OiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2FkY29tLmNvbT4KPj4KPj4g
UHJldmlvdXNseSwgdGhlIGNvbW1hbmQgbGluZSBjb25zdHJ1Y3Rpb24gZnVuY3Rpb24KPj4gKGdy
dWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lKSBlc2NhcGVkIHNpbmdsZSBhbmQgZG91YmxlIHF1b3Rl
cywgd2hpY2ggaXMKPj4gdW5uZWNlc3NhcnkgYW5kIHBvdGVudGlhbGx5IHByb2JsZW1hdGljIHNp
bmNlIHRoZSBrZXJuZWwgY29tbWFuZCBsaW5lCj4+IGhhbmRsZXIgZG9lcyBub3Qgc3VwcG9ydCBl
c2NhcGVkIHF1b3Rlcy4gVGhpcyBwYXRjaCByZW1vdmVzIHRoZSBlc2NhcGluZwo+PiBvZiB0aGVz
ZSBjaGFyYWN0ZXJzLCBlbnN1cmluZyB0aGF0IHRoZSBjb25zdHJ1Y3RlZCBjb21tYW5kIGxpbmUg
aXMKPj4gcGFzc2VkIHRvIHRoZSBrZXJuZWwgYXMgaW50ZW5kZWQuCj4+Cj4+IEZvciBleGFtcGxl
Ogo+Pgo+PiBJbiAvYm9vdC9ncnViL2dydWIuY2ZnCj4+IC4uLgo+PiBzZXQgdXNlcl9jbWRsaW5l
PSJkeW5kYmc9JytwOyBmdW5jIHNtcF9jYWxsaW4gLXAnIgo+PiAuLi4KPj4gbWVudWVudHJ5ICJQ
aG90b24iIHsKPj4gICAgbGludXggL2Jvb3QvJHBob3Rvbl9saW51eCByb290PSRyb290cGFydGl0
aW9uICRwaG90b25fY21kbGluZSAkc3lzdGVtZF9jbWRsaW5lICR1c2VyX2NtZGxpbmUKPj4gICAg
aWYgWyAtZiAvYm9vdC8kcGhvdG9uX2luaXRyZCBdOyB0aGVuCj4+ICAgICAgaW5pdHJkIC9ib290
LyRwaG90b25faW5pdHJkCj4+ICAgIGZpCj4+IH0KPj4gLi4uCj4+Cj4+IFBvc3QgcmVib290LAo+
Pgo+PiAkIGNhdCAvcHJvYy9jbWRsaW5lCj4+IC4uLiBkeW5kYmc9XCcrcDsgZnVuYyBzbXBfY2Fs
bGluIC1wXCcKPiAKPiBBRklBQ1QgVmxhZGltaXIgaGFzIG1vcmUgY29tcGxldGUgZml4IGZvciB0
aGlzIGlzc3VlLiBJIGFza2VkIGhpbSB0bwo+IHBvc3QgaXQgb25jZSBhZ2Fpbi4uLgo+IAo+IERh
bmllbAoKSGkgRGFuaWVsLAoKQ2FuIHlvdSBwbGVhc2UgYWRkIFZsYWRpbWlyIHRvIHRoaXMgdGhy
ZWFkPyBUaGlzIGlzIGEgcmVncmVzc2lvbiBhbmQgaWYgCndlIGNhbiBnZXQgYSBiZXR0ZXIgZml4
LCBJIGNhbiB0ZXN0IGl0IGFuZCBwcm92aWRlIGFuIHVwZGF0ZS4KCi0tIApTaGVkaQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
