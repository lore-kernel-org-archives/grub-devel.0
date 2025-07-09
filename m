Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 670C9C83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 09:55:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZRW2-0004pg-AM; Wed, 09 Jul 2025 05:55:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uZRVz-0004nK-Ib
 for grub-devel@gnu.org; Wed, 09 Jul 2025 05:54:59 -0400
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uZRVx-0000tR-A0
 for grub-devel@gnu.org; Wed, 09 Jul 2025 05:54:59 -0400
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-2ef461b9daeso3875884fac.2
 for <grub-devel@gnu.org>; Wed, 09 Jul 2025 02:54:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1752054894; x=1752659694; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7DK2JCAEtsc8jx3GlbOcqqQ2ynovayFZRYUhCNSUVok=;
 b=KdQg87F5ZRZq1c3Q3oz7qvAbNi/FCCVy7d4ux4jPQ+xi2fKQuWZrZUIwDLFiBuHtc9
 GbFHMXK+KtkV6xvAVhSpP8v/xtDmUFYt2lu+fMlXqivz/hOe1ODzkrx1maSxddIoK+co
 u9axxFQEJ+4gVGgyRoja4G5pld+IUwayaRyA8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752054894; x=1752659694;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7DK2JCAEtsc8jx3GlbOcqqQ2ynovayFZRYUhCNSUVok=;
 b=NnMrWN1vOk+Jm80OVNWUa9oIxzBHJxrKQ7FeHo6vXTjPAAY75okuGx4uG4+aNMcqdc
 cNDXAx6btzxKKxHJKo5HxI2jtFdrVlaLJJTYtKs6BZBTLu4p6ScIs3K+4cug7z90AI/K
 PkBExMP0uROiPQ5aIHOyRj0BIsNtIDtax5Z9537k/QGaMmuKGD9p635awp/wdOp+W2wI
 sTRvZMmZgw9U366eeVT0s9kNDz/XVS0nCDEHkvNPdMFQpxDodlakv6IM4pB2YZ6ajF5E
 4S2UL1Bju/u8l7RqWibeT295oWQW/j/pw1wIHv7cRXngVZQW/krwwJQAWZUAUM9eaOuY
 73Tw==
X-Gm-Message-State: AOJu0Yx2WC44l9STKLYNOXWJoXR5wz0GXvakRdM4cFJ3Q/VpZMPhOpr+
 fp1R/+WkAX1zF6A4TfOtQi3BkgTwM9PTalFla6YvOVoowz+i2OJUGHnpeLi7pohDTTbL79Et0hq
 SEb+dM/GMYh/OuFbCl89qDCZUvs9g9zjBKTONLWwT7UjcSSXaO/yo1w==
X-Gm-Gg: ASbGncvSrR26pGt4P7EHimNKySDU3JD/GWRP+b71uCenlLk1B2+QfbVXGsuk4bMNMib
 Ucb2d8mBQnVK2ocAKbe5gVek4I9RgQBc0uBYH6BvTCsfHjyBwADfmBymRoFobx5ah/iEnUwBPQ+
 FV6IV0ppIAMHAP2ovr4JaPDdBiGLqM1tlbtqvSnqCXAg==
X-Google-Smtp-Source: AGHT+IHiWndKLjv5FPSS5aDQeYlJWN+3oeIkAZ6PNTcIVGeiOeXRwPLXU4unPsTAwDE2RNlCsKt9sbVJCFL1Cw5O4yo=
X-Received: by 2002:a05:6870:6718:b0:2d5:4b92:a2fc with SMTP id
 586e51a60fabf-2fef848813bmr1208490fac.3.1752054893936; Wed, 09 Jul 2025
 02:54:53 -0700 (PDT)
MIME-Version: 1.0
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
 <20250708104340.20020-4-frediano.ziglio@cloud.com>
 <CACHz=ZgHrePMvGy=+CLVDV9YktKyiXFBLoJ_LbUO7SQZsfFLaA@mail.gmail.com>
In-Reply-To: <CACHz=ZgHrePMvGy=+CLVDV9YktKyiXFBLoJ_LbUO7SQZsfFLaA@mail.gmail.com>
Date: Wed, 9 Jul 2025 10:54:42 +0100
X-Gm-Features: Ac12FXz78xY1oFdzBVdUPm7pgAGVkP96bsUWfXtRCHCjIVGJTbpabEhcSw9hq-A
Message-ID: <CAG7k0Erym4daecELsOzATTTjezB85NNv4Y1kabTNKTGpa3cDDw@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] arm64/xen: Allows to use xen_hypervisor and
 xen_module on x86_64-efi
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2001:4860:4864:20::2b;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-oa1-x2b.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.029, RCVD_IN_DNSWL_NONE=-0.0001,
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdWwgOSwgMjAyNSBhdCAxMDozNeKAr0FNIEZyZWRpYW5vIFppZ2xpbyB2aWEgR3J1
Yi1kZXZlbAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+IE9uIFR1ZSwgSnVsIDgsIDIw
MjUgYXQgMTE6NDPigK9BTSBGcmVkaWFubyBaaWdsaW8KPiA8ZnJlZGlhbm8uemlnbGlvQGNsb3Vk
LmNvbT4gd3JvdGU6Cj4gPgo+ID4gQ29tcGlsZSBmb3IgeDg2XzY0IEVGSSBhcmNoaXRlY3R1cmUu
Cj4gPiBEbyBub3QgZmlsbCBkZXZpY2UgdHJlZSwgbm90IHByZXNlbnQgZm9yIHRoaXMgYXJjaGl0
ZWN0dXJlLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8u
emlnbGlvQGNsb3VkLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRl
ZiAgICAgICB8ICAyICsrCj4gPiAgZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIHwg
MTMgKysrKysrKysrKysrKwo+ID4gIDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKQo+
ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYKPiA+IGluZGV4IDI0ZThjODQzNy4uYmIwOTFlNTQ5IDEwMDY0
NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gPiArKysgYi9ncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYKPiA+IEBAIC0xODQ4LDcgKzE4NDgsOSBAQCBtb2R1bGUgPSB7
Cj4gPiAgbW9kdWxlID0gewo+ID4gICAgbmFtZSA9IHhlbl9ib290Owo+ID4gICAgYXJtNjQgPSBs
b2FkZXIvYXJtNjQveGVuX2Jvb3QuYzsKPiA+ICsgIHg4Nl82NF9lZmkgPSBsb2FkZXIvYXJtNjQv
eGVuX2Jvb3QuYzsKPgo+IE5vdGUgdGhhdCBpbiBjYXNlIHRoaXMgc2VyaWVzIGlzIGFjY2VwdGVk
IHRoZSBmaWxlIHdvdWxkIGJlIGJldHRlcgo+IG1vdmVkIG91dCBvZiAiYXJtNjQiIGRpcmVjdG9y
eS4KPgoKSXQgZmVlbHMgbGlrZSB0aGVyZSBpcyBub3QgdGhhdCBtdWNoIGNvZGUgc2hhcmVkIGJl
dHdlZW4gdGhlIEFSTTY0IGFuZAp4ODZfNjQgaW1wbGVtZW50YXRpb25zIG90aGVyIHRoYW4gdGhl
IGhpZ2ggbGV2ZWwgY29tbWFuZCBuYW1lcwooeGVuX2h5cGVydmlzb3IgLyB4ZW5fbW9kdWxlKS4g
SSB3b25kZXIgaWYgaXQgd291bGQgYmUgY2xlYW5lciB0bwppbnN0ZWFkIGhhdmUgYSBzZXBhcmF0
ZSBpbXBsZW1lbnRhdGlvbiBmb3IgeDg2XzY0IHdoaWxlIHN0aWxsIHVzaW5nIHRoZQpzYW1lIGNv
bW1hbmQgbmFtZXM/CgpSb3NzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
