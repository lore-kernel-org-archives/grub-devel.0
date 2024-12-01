Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 892E5D4976D
	for <grub-devel@archiver.kernel.org>; Sun,  1 Dec 2024 12:58:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tHjWj-0006gx-8J; Sun, 01 Dec 2024 07:58:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1tHjWg-0006fZ-Tn
 for grub-devel@gnu.org; Sun, 01 Dec 2024 07:58:14 -0500
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1tHjWe-0002ro-WF
 for grub-devel@gnu.org; Sun, 01 Dec 2024 07:58:14 -0500
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by dfw.source.kernel.org (Postfix) with ESMTP id 1858A5C5FB6
 for <grub-devel@gnu.org>; Sun,  1 Dec 2024 12:57:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC10BC4CECF
 for <grub-devel@gnu.org>; Sun,  1 Dec 2024 12:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1733057883;
 bh=W0m0vfuEg0GDpIhajjlN9AymeYvNJ1mUov8Th9Ijl/Q=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=noxPOinHXzh4RXNvQt36/+OktLKX2mpZjkpw6X3X6xWYLYo0dlLk4+YPnXlfk13DZ
 /TRNFSMEs76U3SUI+JcTQ8xoXpKt0aUutSqBduPBhCk7MmJsYUes25+1CcXoFNk4km
 FbxumrMGQFXbVEo60wytfIyAZRVmdJvi5j2iIK8mGbZz9G1GBhAZLP/3HJ1NyKEkyD
 2PE2fBm4L24geTD2ZFDWMGrmb138Xbn/LBITRjj6hr5R/xqEdbccQnI9Rs8Nmpa94X
 plRlKMu0J2tD+iDxZu84G9O70mmv23pRz9zsMNqrJzo0aK2aLMLugtP7oot2UmksiY
 XvPgkkKbT2BvQ==
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-2ffc1f72a5bso34256031fa.1
 for <grub-devel@gnu.org>; Sun, 01 Dec 2024 04:58:03 -0800 (PST)
X-Gm-Message-State: AOJu0Yy4ly8Jn3T5OIPNNVgNEAgvQQKQIw6WgE8ydpGxYqJ5AcgLoidH
 K9DpWKEPelxKsETk7LD/BtSKmpRJFr9L2NM+loHEtlF7LfFPg/nQVuCZ7642FpL79VUfbByltfO
 qt+zStrTqylblyEjjAEioWejVHko=
X-Google-Smtp-Source: AGHT+IG0EnQsozfnNIqBdP9CwHQI/nubkgBIk5thudRlc4RDntYXNKs0u1juBsS2OMdUKs/GLn3QaxzMAflReAow7lQ=
X-Received: by 2002:a05:651c:1986:b0:2ff:e128:8fd4 with SMTP id
 38308e7fff4ca-2ffe12890e5mr46416381fa.2.1733057882241; Sun, 01 Dec 2024
 04:58:02 -0800 (PST)
MIME-Version: 1.0
References: <20241130214556.1549529-1-floppym@gentoo.org>
In-Reply-To: <20241130214556.1549529-1-floppym@gentoo.org>
Date: Sun, 1 Dec 2024 13:57:50 +0100
X-Gmail-Original-Message-ID: <CAMj1kXGMniOJLex3R0DDcOvUEW-KAvGmf6tAyW0aN_hth7+mqw@mail.gmail.com>
Message-ID: <CAMj1kXGMniOJLex3R0DDcOvUEW-KAvGmf6tAyW0aN_hth7+mqw@mail.gmail.com>
Subject: Re: [PATCH] efi: stub out __grub_efi_api when GRUB_UTIL is defined
To: Mike Gilbert <floppym@gentoo.org>
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -73
X-Spam_score: -7.4
X-Spam_bar: -------
X-Spam_report: (-7.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-2.996,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
From: Ard Biesheuvel via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCAzMCBOb3YgMjAyNCBhdCAyMjo0NiwgTWlrZSBHaWxiZXJ0IDxmbG9wcHltQGdlbnRv
by5vcmc+IHdyb3RlOgo+Cj4gbXNfYWJpIGlzIG5vdCBhIHZhbGlkIGF0dHJpYnV0ZSBvbiB4MzIg
KF9feDg2XzY0X18gJiYgX19JTFAzMl9fKS4KPiBUaGlzIEFCSSBzaG91bGQgYmUgdW5uZWNlc3Nh
cnkgZm9yIHV0aWxzIGFueXdheS4KPgoKVGhlc2UgdXRpbHMgYXJlIGhvc3QgdG9vbHMsIHJpZ2h0
PyBFLmcuLCBncnViLWluc3RhbGwsIHVwZGF0ZS1ncnViLApldGMgcnVubmluZyB1bmRlciB0aGUg
T1M/CgpXaHkgYXJlIHRob3NlIHVzaW5nIGhlYWRlcnMgdGhhdCBkZWZpbmUgRUZJIEFQSXM/Cgo+
IEJ1ZzogaHR0cHM6Ly9idWdzLmdlbnRvby5vcmcvOTI3ODI2Cj4gU2lnbmVkLW9mZi1ieTogTWlr
ZSBHaWxiZXJ0IDxmbG9wcHltQGdlbnRvby5vcmc+Cj4gLS0tCj4gIGluY2x1ZGUvZ3J1Yi9lZmkv
YXBpLmggfCA0ICsrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQo+Cj4gZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5o
Cj4gaW5kZXggYjY4NmU4YWZlLi44YjcwYmU1ZTcgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnVi
L2VmaS9hcGkuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKPiBAQCAtNTkwLDYgKzU5
MCw3IEBAIHR5cGVkZWYgZ3J1Yl9lZmlfdWludG5fdCBncnViX2VmaV9zdGF0dXNfdDsKPiAgICog
YW5ub3RhdGlvbi4gKFRoaXMgaW5jbHVkZXMgcHJvdG9jb2xzIGltcGxlbWVudGVkIGJ5IEdSVUIg
dGhhdCBhcmUgaW5zdGFsbGVkCj4gICAqIGludG8gdGhlIEVGSSBwcm90b2NvbCBkYXRhYmFzZS4p
Cj4gICAqLwo+ICsjaWYgIWRlZmluZWQoR1JVQl9VVElMKQo+ICAjaWYgZGVmaW5lZChfX2kzODZf
XykKPiAgI2RlZmluZSBfX2dydWJfZWZpX2FwaSAgICAgICAgICAgICAgICAgX19hdHRyaWJ1dGVf
XygocmVncGFybSgwKSkpCj4gICNlbGlmIGRlZmluZWQoX194ODZfNjRfXykKPiBAQCAtNTk3LDYg
KzU5OCw5IEBAIHR5cGVkZWYgZ3J1Yl9lZmlfdWludG5fdCBncnViX2VmaV9zdGF0dXNfdDsKPiAg
I2Vsc2UKPiAgI2RlZmluZSBfX2dydWJfZWZpX2FwaQo+ICAjZW5kaWYKPiArI2Vsc2UgLyogZGVm
aW5lZChHUlVCX1VUSUwpICovCj4gKyNkZWZpbmUgX19ncnViX2VmaV9hcGkKPiArI2VuZGlmCj4K
PiAgI2RlZmluZSBHUlVCX0VGSV9FUlJPUl9DT0RFKHZhbHVlKSAgICAgXAo+ICAgICgoKChncnVi
X2VmaV9zdGF0dXNfdCkgMSkgPDwgKHNpemVvZiAoZ3J1Yl9lZmlfc3RhdHVzX3QpICogOCAtIDEp
KSB8ICh2YWx1ZSkpCj4gLS0KPiAyLjQ3LjEKPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
