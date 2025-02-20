Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9090CC021B3
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 23:53:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlGLd-0001sV-Fw; Thu, 20 Feb 2025 18:52:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tlGLb-0001sC-Bd
 for grub-devel@gnu.org; Thu, 20 Feb 2025 18:52:51 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tlGLZ-0006ge-Gc
 for grub-devel@gnu.org; Thu, 20 Feb 2025 18:52:51 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-43994ef3872so9245775e9.2
 for <grub-devel@gnu.org>; Thu, 20 Feb 2025 15:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740095567; x=1740700367; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3HDiqmgFL3m27mQ/xl4KhXLpPCXrUkfByqs3NtWjbPI=;
 b=A9h35RaCAFBE4IKhLXxhzsBuHnfJM4JKOfa3Zz/bXSD8Md0XnmDmemU7qJM6CHM5/P
 UXpV6zfSg9Q9nl4B/H8CJv/YFWvWcEJ3slzHAmQIHyqnB1VQG0S3mbxsfj0Yni5uTPNp
 59x0zKOBTb+GAzqJbXm8E2ZfdG3JvzcmXTVs4QnNDI0qBa7Y1/sGyUXoXTJ2grEXWSzJ
 f5p2iQs3RTZxjuHEBBi7oQixN99tNv6iYfzrQE8pbu8I68zgTLA8qgCGzXOn+MBVI8Nt
 qPQf5ZHP+qi00aS32NkHlf5LdeAoClWlHRqW9JmcPkKH7QL9Y6ZqeCsu6OP3Icn4go4J
 ex+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740095567; x=1740700367;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3HDiqmgFL3m27mQ/xl4KhXLpPCXrUkfByqs3NtWjbPI=;
 b=gUJQ++RbQa6Zdcfu/LUVEKNeOKd3AcFviJyIhxYOSsJyBY/qqiPJoBZ8JtxGWKH7XT
 Q+u5uR+qVPxAhz5JTYXpM0/mhAiA7duWhLeMcnb0cjeXFf2HeV+s082++354oNgcw2r2
 uJ73hbsqkfEeFVYrJjrbuT+w6WOohteZmD026gY95YuAWW+hxoNdv8pZ7Qy1wu2AzUMJ
 VgZYv3ixRdiSgLNJ7TnomM6RPEFqi3F3qvBP2ILdAMU2BW59dh9fMCSVuUO9byeF/7ay
 X2w3Rj4PCCBPCLrvOVcH1m/tPjIDaP8rDjCXHuOzCP7N3lyjvUorXsq4LO+Bvf8mL9fw
 BQ8g==
X-Gm-Message-State: AOJu0YxuM3GPdNSFoIT29qI08GatfSnWMDdymgXFLZfnJIvJTJPotz3q
 RtUDhO4iFW/eCkarOr1MZAxFVjr0si0hNpG5JchUQ0uthWjHKNQd3R8BVhXHtUbN1DmYXAausgb
 IRSGehkLmAXafSaHICmOfmWnD2q2rKA==
X-Gm-Gg: ASbGncuFo9fEszjJK5jjCS4h7+DUmCh8NaQqvdYT9mdPjY9KzpB4BFlOS1VSrSVmle/
 w1w66dcxOsL6sjqvhuAuxXFvgz19z30bCz23VzUaHEhxmPHsow9D272C/zDXv4qI4CzGCg7oflS
 E/6SWJ6kODDAVq4gOZaU4PhNSLJZ4=
X-Google-Smtp-Source: AGHT+IE7HSGrQezkJ6kzbiogyZlJS36QmVHc5CsoatU8j0QNGRXntuWMGujc10EHZb61qpblg4qwnQNVQj8iYr3XaRI=
X-Received: by 2002:a05:600c:3b1f:b0:439:98ef:5d6 with SMTP id
 5b1f17b1804b1-439ae2128a5mr7467055e9.22.1740095567239; Thu, 20 Feb 2025
 15:52:47 -0800 (PST)
MIME-Version: 1.0
References: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
 <20250220160854.zouljznjqoshhfqz@tomti.i.net-space.pl>
In-Reply-To: <20250220160854.zouljznjqoshhfqz@tomti.i.net-space.pl>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Thu, 20 Feb 2025 18:52:36 -0500
X-Gm-Features: AWEUYZlZxPaDPCejmB3cSK8MI6bSK5jI7Ta3PGAyeesRL7tZaStK0WyFFgYb8Z0
Message-ID: <CAOCpoWcdaFnTCi8qML2=Xh8=RopDYf=7YOU3T+Ca2CzegnZ5sw@mail.gmail.com>
Subject: Re: [PATCH 0/6 v13] LVM Cachevol and Integrity volumes break entire
 LVM VG
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x332.google.com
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

QXdlc29tZSEgV2hhdCBkbyBJIGRvIG5vdz8KUGF0cmljawoKT24gVGh1LCBGZWIgMjAsIDIwMjUg
YXQgMTE6MDjigK9BTSBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+
Cj4gT24gU2F0LCBKYW4gMDQsIDIwMjUgYXQgMDM6MTY6NTlQTSAtMDUwMCwgUGF0cmljayBQbGVu
ZWZpc2NoIHdyb3RlOgo+ID4gSW4gYW4gZWZmb3J0IHRvIHNvbHZlCj4gPiBodHRwczovL2J1Z3Mu
ZGViaWFuLm9yZy9jZ2ktYmluL2J1Z3JlcG9ydC5jZ2k/YnVnPTEwNjExNjggZm9yIG15c2VsZiwK
PiA+IEkgaW1wbGVtZW50ZWQgYmFzaWMgc3VwcG9ydCBmb3IgY2FjaGV2b2wgYW5kIGludGVncml0
eSB2b2x1bWVzIGluIExWTS4KPiA+Cj4gPiBUaGlzIGlzIGp1c3QgYW4gZXh0ZW5zaW9uIG9mIHRo
ZSBjYWNoZXBvb2wgc3VwcG9ydCB0aGF0IGFscmVhZHkKPiA+IGV4aXN0ZWQsIGFuZCBqdXN0IGxp
a2UgdGhhdCBzdXBwb3J0LCBJIGlnbm9yZSBhbGwgb2YgdGhlIG1ldGFkYXRhIGFuZAo+ID4ganVz
dCBnbyBmb3IgdGhlIGRhdGEuIFRoaXMgb2J2aW91c2x5IG1lYW5zIHRoYXQgd3JpdGluZyB0byAi
d3JpdGViYWNrIgo+ID4gY2FjaGVwb29scywgYW5kIGFueSByYWlkaW50ZWdyaXR5IHZvbHVtZXMg
d2lsbCBjYXVzZSBjb3JydXB0aW9uIGFzCj4gPiBiZWZvcmUsIGJ1dCBhcyBncnViIG9ubHkgcmVh
ZHMgZmlsZXMsIEkgdGhpbmsgdGhhdCBzaG91bGQgYmUgZmluZS4KPiA+Cj4gPiBXaXRob3V0IHRo
ZXNlIHBhdGNoZXMsIGEgc3lzdGVtIHdpdGggL2Jvb3Qgb24gYSBMViBpbiBhIFZHIHRoYXQgYWxz
bwo+ID4gaGFzIGNhY2hldm9sIG9yIGludGVncml0eSB2b2x1bWVzIHdpbGwgZmFpbCB0byBib290
Lgo+ID4KPiA+IFRoZXNlIHBhdGNoZXMgYXJlIGFsc28gYXZhaWxhYmxlIGF0dGFjaGVkIGFuZCBh
dAo+ID4gaHR0cHM6Ly9naXRodWIuY29tL2J5dGVpdDEwMS9ncnViMi9jb21taXRzL2dydWItbHZt
aW50ZWdyaXR5Lwo+ID4KPiA+IFRoaXMgaXMgaWRlbnRpY2FsIHRvIHRoZSBwcmV2aW91cyB2ZXJz
aW9ucywgZXhjZXB0IGZvciBjaGFuZ2VkIGNvbW1pdAo+ID4gbWVzc2FnZXMgb24gcGF0Y2ggNS4K
PiA+Cj4gPiBQYXRyaWNrIFBsZW5lZmlzY2ggKDYpOgo+ID4gICBkaXNrL2x2bTogTWFrZSBjYWNo
ZV9sdiBtb3JlIGdlbmVyaWMgYXMgaWdub3JlZF9mZWF0dXJlX2x2Cj4gPiAgIGRpc2svbHZtOiBS
ZW1vdmUgdW51c2VkIGNhY2hlX3Bvb2wKPiA+ICAgbHZtOiBNYXRjaCBhbGwgbHZtIHNlZ21lbnRz
IGJlZm9yZSB2YWxpZGF0aW9uCj4gPiAgIGx2bTogQWRkIHN1cHBvcnQgZm9yIGludGVncml0eSBs
dgo+ID4gICBsdm06IGFkZCBpbmZvcm1hdGlvbmFsIG1lc3NhZ2VzIGluIGVycm9yIGNhc2VzIG9m
IGlnbm9yZWQgZmVhdHVyZXMKPiA+ICAgbHZtOiBBZGQgc3VwcG9ydCBmb3IgY2FjaGV2b2wgbHYK
Pgo+IEZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4uLi4KPgo+IFNvcnJ5IGl0IHRvb2sgc28gbG9uZyBidXQgYXMgeW91IG1h
eSBrbm93IEkgd2FzIGJ1c3kgd2l0aCBzZWN1cml0eSBpc3N1ZXMuLi4KPgo+IERhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
