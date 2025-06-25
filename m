Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB9DCC7EE2A
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:03:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUPmk-0008IT-GR; Wed, 25 Jun 2025 09:03:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUPmh-0008I5-2N
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:03:28 -0400
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUPme-0004BS-Kb
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:03:26 -0400
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-2eb5cbe41e1so920748fac.0
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:03:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750856602; x=1751461402; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fWLluH5Ay+hAis52Rz0HL+v59lpD2DA3HGwGSl10GBI=;
 b=kliXgE/3nifcXcU6YolscH18Vu3q5NLY1yXvShfyOoWausgVL/vx19/udLBKNK6Sx1
 a/qYuIR+3lb8ev358spPd+j8d3M80PF4w7rp8lsM7jfsiIIpXSPPSIrgQxetYwQAbVor
 al199RWd+Y0hwRNDrWR4nvDB16qyViVvtJKkE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750856602; x=1751461402;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=fWLluH5Ay+hAis52Rz0HL+v59lpD2DA3HGwGSl10GBI=;
 b=E/flA4K3a2PnDPqh1aakv3tH/DE9mL8hEcAQupa0F8iNTc7xTYns1pUwb+KlLku+yM
 RUDGrdn04R48wy4d3FoSj1Thct1HnHoL3V7GcuAaUBoMb8WKKVMjPmrJcaW49YSHRXF+
 dgM4gQFH6c6Ws+5szWWR8QRogGW7CzIybOJEsfFkR4R+2dxvG2nue6qilVs5ozuPTwOH
 4SW11hV0nSH8rwwNNunVhbfCFXSecH4N9HUa43/U5LRla4VG9iwjS2k0irs6eopusJbI
 Up3p0tLROJ08RgIhU+HOgwtWBb/VrbbWKMGCPaeccpgxU0+mgV+Mq4RW8HmWLg7VE1VH
 WnsA==
X-Gm-Message-State: AOJu0YwUrUEpPBG0bAX+Q330VgO2GOUTy/3LSg+fhTdMnYpC7s/k4y8T
 Jb1YAJnf7P59HKEj/1CFho8heDSorKmT+I6b+VX8yXDR7MVcfcTAH20d3Wx7QGUy2RjMm8aaE9E
 QsO04sEBoBUygTYZdQ1DdZOnE+2VyPOaYi5dJEowhmQ==
X-Gm-Gg: ASbGncuBQ353BOAvXhgdBKREtMRP8Wpq0NVZymnJzsZHChAR+aIvmU5fXiaKLoOn7f0
 84/cEIcFKWjkF+L1YI8NTcG4vfs22Y5NvyIrUXogTrGCPG+ToWeqxmvkZJn2BpC/rKczZTuwH2a
 i4DxJEkb2xz7NdOle0HdH6dW0lTtFGzeithl2ZoQIr
X-Google-Smtp-Source: AGHT+IF0fB61Eq/mI60Z9iH/+iTxleoFkg04NISsl4NQIG2v7xrZviJ3C7AbKXNdHdThRmyU4e/O4q7ysegWTOFW+/s=
X-Received: by 2002:a05:6870:828d:b0:2ef:3e4f:de9d with SMTP id
 586e51a60fabf-2efb26ed788mr1980638fac.17.1750856601966; Wed, 25 Jun 2025
 06:03:21 -0700 (PDT)
MIME-Version: 1.0
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
 <20250625064229.17960-3-frediano.ziglio@cloud.com>
 <20250625122729.mnsorcgil3l7homj@tomti.i.net-space.pl>
In-Reply-To: <20250625122729.mnsorcgil3l7homj@tomti.i.net-space.pl>
Date: Wed, 25 Jun 2025 14:03:05 +0100
X-Gm-Features: Ac12FXzqGpYFfg6IDvCSIzfFJXk6MKB4pfV0of2hj-vEBf3euC9yJe5kOfRCczU
Message-ID: <CACHz=Zh_ONYERxagj4BWwRWjXo6wGGCjnBkNznGkLCvnS_wb5Q@mail.gmail.com>
Subject: Re: [PATCH v3 3/6] loader/efi/linux: Do not pass excessive size for
 source string
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2001:4860:4864:20::2e;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oa1-x2e.google.com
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
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMjUsIDIwMjUgYXQgMToyN+KAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBPbiBXZWQsIEp1biAyNSwgMjAyNSBhdCAwNzo0MjoyNEFN
ICswMTAwLCBGcmVkaWFubyBaaWdsaW8gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGUgc2l6
ZSBwYXNzZWQgdG8gZ3J1Yl91dGY4X3RvX3V0ZjE2IGZvciB0aGUgc291cmNlIHN0cmluZyBpcwo+
ID4gdXNlZCBhcyBhIGxpbWl0IGZvciB0aGUgc3RyaW5nIGlmIE5VTCBjaGFyYWN0ZXIgaXMgbm90
IGVuY291bnRlcmVkCj4gPiBob3dldmVyIGxlbiwgd2hpY2ggaXMgc3RybGVuKHNyYykqMisyIGlz
IHN1cmVseSBncmVhdGVyIHRoYW4KPiA+IHN0cmxlbihzcmMpLgo+ID4gUGFzcyAoZ3J1Yl9zaXpl
X3QpIC0xIHRvIGNvbnNpZGVyIG9ubHkgTlVMIHRlcm1pbmF0b3IuCj4KPiBXZSBzaG91bGQgbm90
IGJsaW5kbHkgYXNzdW1lIHRoZSBOVUwgaXMgaW5zZXJ0ZWQgYnkgdGhlIGxvYWRlci4KCldoeSBi
bGluZGx5PwoKZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIGlzIGRlY2xhcmVkIGFzCgpn
cnViX2Vycl90CmdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRk
ciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKCmhlcmUgImFyZ3MiIGhhcyBubyBleHBs
aWNpdCBsZW5ndGgsIG1lYW5pbmcgdXN1YWxseSBOVUwtdGVybWluYXRpb24uCkxhdGVyOgoKICBn
cnViX2RwcmludGYgKCJsaW51eCIsICJsaW51eCBjb21tYW5kIGxpbmU6ICclcydcbiIsIGFyZ3Mp
OwoKbWVhbmluZyBOVUwtdGVybWluYXRpb24sIHRoZW4KCiAgbGVuID0gKGdydWJfc3RybGVuIChh
cmdzKSArIDEpICogc2l6ZW9mIChncnViX2VmaV9jaGFyMTZfdCk7CgphZ2FpbiwgbWVhbmluZyAi
YXJncyIgTlVMLXRlcm1pbmF0aW9uLgoKPiBTbywgc3RpbGwgbGVuIHNob3VsZCBiZSB1c2VkIGFz
IGEgc2FmZXR5IG5ldC4gT3Igc29tZXRoaW5nIGVsc2UKPiBpZiB5b3UgdGhpbmsgbGVuIGlzIHdy
b25nLi4uCj4KCkZvciBncnViX3V0ZjhfdG9fdXRmMTYgdGhlIGV4cGxhbmF0aW9uIGlzIG5vdCBz
byBlYXN5LCBidXQgSSB3b3VsZCB1c2UKZ3J1Yl9zdHJsZW4oYXJncykgYW5kIG5vdCAibGVuIi4K
Cj4gRGFuaWVsCgpGcmVkaWFubwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
