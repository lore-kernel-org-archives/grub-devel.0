Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7099C78849
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 13:40:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srdsJ-00085q-3z; Fri, 20 Sep 2024 09:40:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1srdsG-00085d-MS
 for grub-devel@gnu.org; Fri, 20 Sep 2024 09:40:40 -0400
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1srdsD-0000Bv-Qs
 for grub-devel@gnu.org; Fri, 20 Sep 2024 09:40:39 -0400
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-710daaadd9bso1172407a34.2
 for <grub-devel@gnu.org>; Fri, 20 Sep 2024 06:40:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1726839634; x=1727444434; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+02zj4kprNYd7joGp6RfszREJSw+BeHTHRfhvZ+I+eo=;
 b=DeIw03eMoWsMgxCvKv3gDJt/BR541Ny9qvwrn32xqkN/CUkeprmbmZ12U7RSBXZPuR
 5gBSuyF9VDI3Phx5wQ0eYVH/jDEF5NRcSQ1pf8OezESFSDLKZYTDtw8aja9wfvTMIVRS
 heCt7oQuWB2BZX8qCCIxE3yESlk/FfrcA/n+s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726839634; x=1727444434;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+02zj4kprNYd7joGp6RfszREJSw+BeHTHRfhvZ+I+eo=;
 b=OFxA39PgmHLaNorr/2d0+MbytXlmUKzNJt5EcQddVaCNP3PWko8vOrXOYBJqK2FTn5
 q5GebWk0yc0aAFP3UEAR6qkLR0QcULeMXNXcPFTY5zt3Tgze41Fwom54AY0eJgH142nj
 IGU41A3dgVlHDBpLRFU66ECqzokLq974+h3/YPnwm5I3kk4koJvpT5UWP+zinTlfPPvx
 AEVp0fzUaw3v3RydimTZTuqAV8Mg1bnmj97yply9ZsM/ZVRwJX7R3IrB55Evjvs6k93D
 R8MhTqCSH1YAeSlj4jgs9zrW8St2uRad1R8uKKkGxHMMOzuFdEwGl1kM317YHCKuK8jJ
 wkqg==
X-Gm-Message-State: AOJu0Yy+tz1neESTXcuft28p7n5n+VsvJxdW3v+iUdh5YBoT3O6AMQnF
 wx26CBxpz6Y2OTKDobb8TUhIg7NhLoi1DGKHX45zDTFm3MFvYZhogRJzlOUabmxKQ2VDz/ZjtnI
 FoAM7/bQpBxdE/3MlwS657oYXrI7l/S5G3THsSLSQ2faUp5BvpoA=
X-Google-Smtp-Source: AGHT+IFE04PKPuONoE5XjTCVjAdPg64D3a7v2INj0gsGW/zJOREXD/7kyS/68zsFjElfTYVOOFmi/mf6a/2mb/3iYxA=
X-Received: by 2002:a05:6830:6dc7:b0:710:f76b:350b with SMTP id
 46e09a7af769-713923abde7mr3376262a34.5.1726839634530; Fri, 20 Sep 2024
 06:40:34 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
 <d85173f56b115b19beaef0fe073d3b0da1c87a61.1726782837.git.sergii.dmytruk@3mdeb.com>
In-Reply-To: <d85173f56b115b19beaef0fe073d3b0da1c87a61.1726782837.git.sergii.dmytruk@3mdeb.com>
Date: Fri, 20 Sep 2024 14:40:22 +0100
Message-ID: <CACHz=ZgT7W4VdpgQ0teq5KtLcHymAbP7RMZZnY3DuOV7wR_wrw@mail.gmail.com>
Subject: Re: [PATCH v2 6/8] i386/memory: Define GRUB_PAGE_MASK constant and
 GRUB_PAGE_{UP, DOWN} macros
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::331;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ot1-x331.google.com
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
 trenchboot-devel@googlegroups.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBTZXAgMTksIDIwMjQgYXQgMTE6MDPigK9QTSBTZXJnaWkgRG15dHJ1awo8c2VyZ2lp
LmRteXRydWtAM21kZWIuY29tPiB3cm90ZToKPgo+IEZyb206IEtyeXN0aWFuIEhlYmVsIDxrcnlz
dGlhbi5oZWJlbEAzbWRlYi5jb20+Cj4KPiBTdWJzZXF1ZW50IHBhdGNoZXMgd2lsbCB1c2UgdGhv
c2UgbWFjcm9zIGFuZCBjb25zdGFudC4KPgoKTWlub3IsIGJ1dCAiRGVmaW5lIEdSVUJfUEFHRV9N
QVNLIGNvbnN0YW50IGFuZCBHUlVCX1BBR0Vfe1VQLCBET1dOfQptYWNyb3MiIHN1YmplY3Qgc291
bmRzIGEgYml0IGNvbmZ1c2luZyB0byBtZS4gSSBtZWFuLCBhdCB0aGUgZW5kIHRoZXkKYXJlIGFs
bCBkZWZpbmVkIGFzIG1hY3JvcyBzbyB3aHkgbWl4aW5nIGNvbnN0YW50IGFuZCBtYWNyb3M/Cgo+
IFNpZ25lZC1vZmYtYnk6IEtyeXN0aWFuIEhlYmVsIDxrcnlzdGlhbi5oZWJlbEAzbWRlYi5jb20+
Cj4gU2lnbmVkLW9mZi1ieTogU2VyZ2lpIERteXRydWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNv
bT4KPiAtLS0KPiAgaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmggfCA1ICsrKysrCj4gIDEgZmls
ZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
aTM4Ni9tZW1vcnkuaCBiL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oCj4gaW5kZXggYzY0NTI5
NjMwLi41NmY2NDg1NWIgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmgK
PiArKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaAo+IEBAIC0yMiw2ICsyMiw3IEBACj4K
PiAgI2RlZmluZSBHUlVCX1BBR0VfU0hJRlQgICAgICAgICAgICAgICAgMTIKPiAgI2RlZmluZSBH
UlVCX1BBR0VfU0laRSAgICAgICAgICgxVUwgPDwgR1JVQl9QQUdFX1NISUZUKQo+ICsjZGVmaW5l
IEdSVUJfUEFHRV9NQVNLICAgICAgICAgKH4oR1JVQl9QQUdFX1NJWkUgLSAxKSkKPgoKV2h5IG5v
dCB1c2Ugc2lnbmVkIG51bWJlcnMgc28gaXQgY291bGQgZXh0ZW5kIGFzIG5lZWRlZD8KCj4gIC8q
IFRoZSBmbGFnIGZvciBwcm90ZWN0ZWQgbW9kZS4gICovCj4gICNkZWZpbmUgR1JVQl9NRU1PUllf
Q1BVX0NSMF9QRV9PTiAgICAgICAgICAgICAgMHgxCj4gQEAgLTQzLDggKzQ0LDEyIEBACj4KPiAg
I2RlZmluZSBHUlVCX01NQVBfTUFMTE9DX0xPVyAxCj4KPiArI2luY2x1ZGUgPGdydWIvbWlzYy5o
Pgo+ICAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgo+Cj4gKyNkZWZpbmUgR1JVQl9QQUdFX1VQKHAp
ICAgICAgICAgICAgICAgIEFMSUdOX1VQIChwLCBHUlVCX1BBR0VfU0laRSkKPiArI2RlZmluZSBH
UlVCX1BBR0VfRE9XTihwKSAgICAgIEFMSUdOX0RPV04gKHAsIEdSVUJfUEFHRV9TSVpFKQo+ICsK
PiAgc3RydWN0IGdydWJfZTgyMF9tbWFwX2VudHJ5Cj4gIHsKPiAgICBncnViX3VpbnQ2NF90IGFk
ZHI7CgpGcmVkaWFubwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
