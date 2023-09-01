Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34F7BCA0FE1
	for <grub-devel@archiver.kernel.org>; Fri,  1 Sep 2023 04:59:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbwFO-00051i-JT; Fri, 01 Sep 2023 00:59:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qbwFC-0004z2-5p
 for grub-devel@gnu.org; Fri, 01 Sep 2023 00:58:56 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qbwF9-0007ZT-JH
 for grub-devel@gnu.org; Fri, 01 Sep 2023 00:58:53 -0400
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-64c1d487e72so9173256d6.0
 for <grub-devel@gnu.org>; Thu, 31 Aug 2023 21:58:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1693544330;
 x=1694149130; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=3qLqyiHJgUQF27wt6NrTXck2sCh9ndNvQMHRTNV+FT4=;
 b=dA5IqsJ5gwEaZZX8m6yi0HM325fCbXQUVO2wjWBPAT7a8rULxPgOAGIfB3ay8Ulvjx
 fN5lC49AlszJrO5bokY1T2AhaDsI5LixIUwvADZU/hB7a3cGV+mQnwX5C2OW2ZHZock7
 A9Zva9awHr8M6ufJkWefETUiaoU/pQIgkRWJtSJrOuE8RUVVpA1MXMMCCEqZtaxNt3pT
 /ucMoqfxLtZ/i1J4mQc4i2LEn3jEOSz8a5II4ODEztBDpjLw8uzSp8BMtt9JK60OguAZ
 nravvYd1R00YPzvl2hSP8MOyu/anQe+BoHWPYHnAA0FqZRB0jZGzG6Jgqw9JSsLbCPeC
 qZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693544330; x=1694149130;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=3qLqyiHJgUQF27wt6NrTXck2sCh9ndNvQMHRTNV+FT4=;
 b=S5a2qPzvh6+NaxI+7381njXvoNk/CoNViTCqyREQ2g5VHOcYw/dK+esfldUPMtVDz5
 hmDt0OZHVwxyVoPisf3Sh3PHAmCN/J9/ljUtBxnKXkPebjtQRI36ANsKPL/oCd4EFwUg
 3+6BWbyjeQWTJRb+t+tU2Ac5/YdcYeY8YZzZIFlfXQEJnFIb+MaeAUd3pIKC+YMLT2kG
 0Zz+Qlvz3bGJ/svsUclvp+f7xQG9M/RdTrEWBAbvsLkfGSDN2+px1p/AyIwYT/I5KWKO
 jnol61upvQF0tTve1a2yHwvku47THFe766RDoTS3KnT10VDsoSFKHtb5pie7XSe5Gdm4
 nLqw==
X-Gm-Message-State: AOJu0YzYvv28Z9OHn9sH6Y9kSaWoU79/tdCMKh22HeDTPQvT9/pYIVhy
 v2Fch0vDEoW0VQIYsp7lr1CMTA==
X-Google-Smtp-Source: AGHT+IFq1l4t1lptMcvAxudEEzBwY+3UVs9KHVIB5HpKR+w0hMSvPaAfLaa03PkyACPhbiAKFoRjQg==
X-Received: by 2002:a0c:df90:0:b0:653:589b:9d09 with SMTP id
 w16-20020a0cdf90000000b00653589b9d09mr847700qvl.49.1693544329691; 
 Thu, 31 Aug 2023 21:58:49 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 i29-20020a0cab5d000000b0064713c8fab7sm1168096qvb.59.2023.08.31.21.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Aug 2023 21:58:49 -0700 (PDT)
Date: Thu, 31 Aug 2023 23:58:42 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH] efi: Change grub_efi_boolean_t from char to enum
Message-ID: <20230831235842.056c464c@crass-HP-ZBook-15-G2>
In-Reply-To: <20230831180537.f6y5hywifzcxcdhq@tomti.i.net-space.pl>
References: <20230814213840.1943084-1-development@efficientek.com>
 <20230831180537.f6y5hywifzcxcdhq@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVGh1LCAzMSBBdWcgMjAyMyAyMDowNTozNyArMDIwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBNb24sIEF1ZyAxNCwgMjAyMyBhdCAwNDozODo0MFBN
IC0wNTAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IFRoaXMgYWxsb3dzIHVzaW5nIEdSVUJf
RUZJX1RSVUUgYW5kIEdSVUJfRUZJX0ZBTFNFIHdpdGggcHJvcGVyIHR5cGUgYW5kCj4gPiB2YWx1
ZSBjaGVja2luZy4gVGhlIFVFRkkgMi4xMCBzcGVjaWZpY2F0aW9uLCBpbiBzZWN0aW9uIDIuMy4x
LCB0YWJsZSAyLjMsCj4gPiBzYXlzIHRoZSBzaXplIG9mIHRoZSBib29sZWFuIGlzIDEgYnl0ZSBh
bmQgbWF5IG9ubHkgY29udGFpbiB0aGUgdmFsdWVzIDAgb3IKPiA+IDEuIEluIG9yZGVyIHRvIGhh
dmUgdGhlIGVudW0gYmUgMS1ieXRlIGluIHNpemUgaW5zdGVhZCBvZiB0aGUgZGVmYXVsdAo+ID4g
aW50LXNpemVkLCBhZGQgdGhlIHBhY2tlZCBhdHRyaWJ1dGUgdG8gdGhlIGVudW0uCj4gCj4gSG1t
bS4uLiBDb3VsZCB5b3UgcG9pbnQgb3V0IHVzIGFuIG9mZmljaWFsIGRvYyBzYXlpbmcgInBhY2tl
ZCIgYXR0cmlidXRlCj4gZG9lcyB0aGF0PwoKVGhpcyBoYXMgYmVlbiBhcm91bmQgc2luY2UgYXQg
bGVhc3QgZ2NjIDMuMywgYnV0IHRoaXMgaXMgbGluayBmb3IgYQptb3JlIGN1cnJlbnQgZ2NjWzFd
IChzZWFyY2ggZm9yICJwYWNrZWQiKS4KCj4gQW5kIEkgaG9wZSB5b3UgdGVzdGVkIHRoYXQgY2hh
bmdlIGJlY2F1c2Ugd2UgdXNlIGdydWJfZWZpX2Jvb2xlYW5fdCB0eXBlCj4gcXVpdGUgb2Z0ZW4u
Li4KCkkndmUgYmVlbiB1c2luZyB0aGlzIGNoYW5nZSBmb3IgYSBjb3VwbGUgbW9udGhzIG5vdyB3
aXRoIG5vIGlzc3Vlcy4KQWxzbywgbm8gdGVzdHMgYXJlIGZhaWxpbmcgYmVjYXVzZSBvZiB0aGlz
IGNoYW5nZSwgYWx0aG91Z2ggdGhpcyBtaWdodApub3QgYmUgYSBncmVhdCByZWNvbW1lbmRhdGlv
bi4gSSB3YW50IHRvIGRvIHNvbWUgbW9yZSB0ZXN0aW5nLCBqdXN0IHRvCmJlIHN1cmUuCgo+IAo+
ID4gU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVr
LmNvbT4KPiA+IC0tLQo+ID4gIGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggfCA4ICsrKysrKystCj4g
PiAgMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ID4KPiA+
IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZWZpL2FwaS5oIGIvaW5jbHVkZS9ncnViL2VmaS9h
cGkuaAo+ID4gaW5kZXggNTkzNGRiMWM5OTJiLi5iZTdjMTI4ZGZiNDIgMTAwNjQ0Cj4gPiAtLS0g
YS9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCj4gPiArKysgYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5o
Cj4gPiBAQCAtNTUyLDcgKzU1MiwxMyBAQCBlbnVtIGdydWJfZWZpX3Jlc2V0X3R5cGUKPiA+ICB0
eXBlZGVmIGVudW0gZ3J1Yl9lZmlfcmVzZXRfdHlwZSBncnViX2VmaV9yZXNldF90eXBlX3Q7Cj4g
Pgo+ID4gIC8qIFR5cGVzLiAgKi8KPiA+IC10eXBlZGVmIGNoYXIgZ3J1Yl9lZmlfYm9vbGVhbl90
Owo+ID4gK2VudW0gR1JVQl9QQUNLRUQgZ3J1Yl9lZmlfYm9vbGVhbgo+ID4gKyAgewo+ID4gKyAg
ICBHUlVCX0VGSV9GQUxTRSwKPiAKPiBJIHdvdWxkIGV4cGxpY2l0bHkgZG8KPiAKPiAgIEdSVUJf
RUZJX0ZBTFNFID0gMCwKCkdvb2QgaWRlYS4KCj4gCj4gPiArICAgIEdSVUJfRUZJX1RSVUUKPiA+
ICsgIH07Cj4gCj4gSSB3b3VsZCBtb3ZlIEdSVUJfUEFDS0VEIGhlcmUgdG8gYmUgaW5saW5lIHdp
dGggaXRzIG90aGVyIHVzZXMuCgpUaGUgZm9sbG93aW5nIGZyb20gdGhlIEdDQyBtYW51YWwgaGFz
IG1lIHF1ZXN0aW9uaW5nIHdoeSB3ZSBkbyB0aGlzOgoiWW91IGNhbiBhbHNvIHBsYWNlIFthdHRy
aWJ1dGVzXSBqdXN0IHBhc3QgdGhlIGNsb3NpbmcgY3VybHkgYnJhY2Ugb2YKdGhlIGRlZmluaXRp
b24sIGJ1dCB0aGlzIGlzIGxlc3MgcHJlZmVycmVkIGJlY2F1c2UgbG9naWNhbGx5IHRoZSB0eXBl
CnNob3VsZCBiZSBmdWxseSBkZWZpbmVkIGF0IHRoZSBjbG9zaW5nIGJyYWNlLiJbMl0gSSdsbCBj
aGFuZ2UgdGhpcyBpbgp0aGUgbmV4dCBpdGVyYXRpb24gZm9yIGNvbnNpc3RlbmN5LCBidXQgcGVy
aGFwcyB3ZSBzaG91bGQgcmVjb25zaWRlcgp0aGUgcG9saWN5PwoKR2xlbm4KClsxXSBodHRwczov
L2djYy5nbnUub3JnL29ubGluZWRvY3MvZ2NjL0NvbW1vbi1UeXBlLUF0dHJpYnV0ZXMuaHRtbApb
Ml0gaHR0cHM6Ly9nY2MuZ251Lm9yZy9vbmxpbmVkb2NzL2djYy9UeXBlLUF0dHJpYnV0ZXMuaHRt
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
