Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F25FC83F33
	for <grub-devel@archiver.kernel.org>; Mon,  4 Sep 2023 19:35:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qdFLh-0001FB-3R; Mon, 04 Sep 2023 15:35:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qdFLc-0001Eb-9o
 for grub-devel@gnu.org; Mon, 04 Sep 2023 15:34:57 -0400
Received: from mail-vs1-xe2d.google.com ([2607:f8b0:4864:20::e2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qdFLT-0006qi-Tq
 for grub-devel@gnu.org; Mon, 04 Sep 2023 15:34:56 -0400
Received: by mail-vs1-xe2d.google.com with SMTP id
 ada2fe7eead31-44eb98a2da3so666395137.1
 for <grub-devel@gnu.org>; Mon, 04 Sep 2023 12:34:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1693856086;
 x=1694460886; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=/9MIL/dKe6uxuoq5fLqgyEL7rQJE5WVdF2p5Y6iFq6M=;
 b=gMo5r70cWNpBndjRCUyMCfvZYHFQx3v4ewBdeYo+tvyU5hLMdJCc/Ir/WjyWhIT9ay
 37DzuMa4V2+FayOeJbKyM1L0r5bgEhzEDPukS/X223dJSaVOni+TSM0X8t6fvX0cxZqC
 3syeRwTjoIlT1f02m1nK9KuCbXkslcUpuDJgvoo0p8PJ1Vsiytlkvt0k1D06ybzpXOSk
 AtuytfethvepHZQQ8RlAeoamojArk+y44nEC+a9N35d/re3ldMJcmgRO9xrY8eo8ND+y
 lcLEOsDdhk2Otpl4eSrcemW5+zmG2WrmpGvNnMHpYC9arXBP1mNhOU8D+w9a1aeMdKz1
 s2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693856086; x=1694460886;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/9MIL/dKe6uxuoq5fLqgyEL7rQJE5WVdF2p5Y6iFq6M=;
 b=jyNcH1/TvmEGhRXPnN4Xb0FYxwEXEPtlPgSQpioiCgXum7e8mNlnpvo+x4monXgJf8
 WQztHTw4DJRy/vd6N7v1904h/tgKSUAMCCs50cm5gkYBqVwynmTP0rhG4J1llo5RzQJu
 77TiWYpa07Rx7vieKPtJJFBHsllBg+zFyB4NKVB4pGt2M8UteUZse/ZtSqp/d7S+zZNK
 HeIglVu0uTAhAEabeHJuOiDSUnW/3XRuNtcqVFXctKnPs3XfBxGCcYJco6Ma1QjIqjBg
 kkqHWjk3TFnYWbnnYuA/zwBOAUIQ3YsCeuHvEKZH8wBQP439uG5HEo8KUjA+pcEpCvAg
 grag==
X-Gm-Message-State: AOJu0YwE8jr86VmMkiuvEYVHqqi3Tuvk6ISUdEuvxaNRlwnfF8Y2eTMl
 65i4ws+87l4lDc6uuRMNpf3jiplcaVDX6myF4vg=
X-Google-Smtp-Source: AGHT+IFRf6dRmnmsc8dFPJwKj6NbOxqScc7aVj+jk+EJZ7YHbhmDNvF/OwAfoYybCiOEuzTHOh0K1w==
X-Received: by 2002:a67:ebcc:0:b0:44e:dd14:24a4 with SMTP id
 y12-20020a67ebcc000000b0044edd1424a4mr10002797vso.29.1693856085774; 
 Mon, 04 Sep 2023 12:34:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o14-20020a67e14e000000b0044e97414232sm2000507vsl.33.2023.09.04.12.34.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 04 Sep 2023 12:34:45 -0700 (PDT)
Date: Mon, 4 Sep 2023 14:34:39 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH] efi: Change grub_efi_boolean_t from char to enum
Message-ID: <20230904143439.2c6c0944@crass-HP-ZBook-15-G2>
In-Reply-To: <20230902184534.bjtyuaqk2awnahvt@tomti.i.net-space.pl>
References: <20230814213840.1943084-1-development@efficientek.com>
 <20230831180537.f6y5hywifzcxcdhq@tomti.i.net-space.pl>
 <20230831235842.056c464c@crass-HP-ZBook-15-G2>
 <20230902184534.bjtyuaqk2awnahvt@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2d;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gU2F0LCAyIFNlcCAyMDIzIDIwOjQ1OjM0ICswMjAwCkRhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cgo+IE9uIFRodSwgQXVnIDMxLCAyMDIzIGF0IDExOjU4OjQyUE0g
LTA1MDAsIEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gT24gVGh1LCAzMSBBdWcgMjAyMyAyMDow
NTozNyArMDIwMAo+ID4gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToK
PiA+Cj4gPiA+IE9uIE1vbiwgQXVnIDE0LCAyMDIzIGF0IDA0OjM4OjQwUE0gLTA1MDAsIEdsZW5u
IFdhc2hidXJuIHdyb3RlOgo+ID4gPiA+IFRoaXMgYWxsb3dzIHVzaW5nIEdSVUJfRUZJX1RSVUUg
YW5kIEdSVUJfRUZJX0ZBTFNFIHdpdGggcHJvcGVyIHR5cGUgYW5kCj4gPiA+ID4gdmFsdWUgY2hl
Y2tpbmcuIFRoZSBVRUZJIDIuMTAgc3BlY2lmaWNhdGlvbiwgaW4gc2VjdGlvbiAyLjMuMSwgdGFi
bGUgMi4zLAo+ID4gPiA+IHNheXMgdGhlIHNpemUgb2YgdGhlIGJvb2xlYW4gaXMgMSBieXRlIGFu
ZCBtYXkgb25seSBjb250YWluIHRoZSB2YWx1ZXMgMCBvcgo+ID4gPiA+IDEuIEluIG9yZGVyIHRv
IGhhdmUgdGhlIGVudW0gYmUgMS1ieXRlIGluIHNpemUgaW5zdGVhZCBvZiB0aGUgZGVmYXVsdAo+
ID4gPiA+IGludC1zaXplZCwgYWRkIHRoZSBwYWNrZWQgYXR0cmlidXRlIHRvIHRoZSBlbnVtLgo+
ID4gPgo+ID4gPiBIbW1tLi4uIENvdWxkIHlvdSBwb2ludCBvdXQgdXMgYW4gb2ZmaWNpYWwgZG9j
IHNheWluZyAicGFja2VkIiBhdHRyaWJ1dGUKPiA+ID4gZG9lcyB0aGF0Pwo+ID4KPiA+IFRoaXMg
aGFzIGJlZW4gYXJvdW5kIHNpbmNlIGF0IGxlYXN0IGdjYyAzLjMsIGJ1dCB0aGlzIGlzIGxpbmsg
Zm9yIGEKPiA+IG1vcmUgY3VycmVudCBnY2NbMV0gKHNlYXJjaCBmb3IgInBhY2tlZCIpLgo+IAo+
IERvZXMgaXQgd29yayBvbiBjbGFuZz8gSSwgYXMgVmFsZGltaXIsIGFtIGFmcmFpZCB3ZSBhcmUg
ZW50ZXJpbmcgaW50bwo+IHNoYWtleSBncm91bmRzLi4uCgpJIGRpZG4ndCByZWFsaXplIHRoYXQg
Y2xhbmcgd2FzIHRoZSBjb25jZXJuLiBObyBJJ3ZlIG5vdCB0ZXN0ZWQgd2l0aApjbGFuZyBhbmQg
bm90IHNldHVwIHRvIHRlc3QgaXQgcmlnaHQgbm93LiBTbyBJJ2xsIHRhYmxlIHRoaXMgZm9yIG5v
dy4KCj4gPiA+IEFuZCBJIGhvcGUgeW91IHRlc3RlZCB0aGF0IGNoYW5nZSBiZWNhdXNlIHdlIHVz
ZSBncnViX2VmaV9ib29sZWFuX3QgdHlwZQo+ID4gPiBxdWl0ZSBvZnRlbi4uLgo+ID4KPiA+IEkn
dmUgYmVlbiB1c2luZyB0aGlzIGNoYW5nZSBmb3IgYSBjb3VwbGUgbW9udGhzIG5vdyB3aXRoIG5v
IGlzc3Vlcy4KPiA+IEFsc28sIG5vIHRlc3RzIGFyZSBmYWlsaW5nIGJlY2F1c2Ugb2YgdGhpcyBj
aGFuZ2UsIGFsdGhvdWdoIHRoaXMgbWlnaHQKPiA+IG5vdCBiZSBhIGdyZWF0IHJlY29tbWVuZGF0
aW9uLiBJIHdhbnQgdG8gZG8gc29tZSBtb3JlIHRlc3RpbmcsIGp1c3QgdG8KPiA+IGJlIHN1cmUu
Cj4gPgo+ID4gPiA+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBl
ZmZpY2llbnRlay5jb20+Cj4gPiA+ID4gLS0tCj4gPiA+ID4gIGluY2x1ZGUvZ3J1Yi9lZmkvYXBp
LmggfCA4ICsrKysrKystCj4gPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkKPiA+ID4gPgo+ID4gPiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
ZWZpL2FwaS5oIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAo+ID4gPiA+IGluZGV4IDU5MzRkYjFj
OTkyYi4uYmU3YzEyOGRmYjQyIDEwMDY0NAo+ID4gPiA+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkv
YXBpLmgKPiA+ID4gPiArKysgYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCj4gPiA+ID4gQEAgLTU1
Miw3ICs1NTIsMTMgQEAgZW51bSBncnViX2VmaV9yZXNldF90eXBlCj4gPiA+ID4gIHR5cGVkZWYg
ZW51bSBncnViX2VmaV9yZXNldF90eXBlIGdydWJfZWZpX3Jlc2V0X3R5cGVfdDsKPiA+ID4gPgo+
ID4gPiA+ICAvKiBUeXBlcy4gICovCj4gPiA+ID4gLXR5cGVkZWYgY2hhciBncnViX2VmaV9ib29s
ZWFuX3Q7Cj4gPiA+ID4gK2VudW0gR1JVQl9QQUNLRUQgZ3J1Yl9lZmlfYm9vbGVhbgo+ID4gPiA+
ICsgIHsKPiA+ID4gPiArICAgIEdSVUJfRUZJX0ZBTFNFLAo+ID4gPgo+ID4gPiBJIHdvdWxkIGV4
cGxpY2l0bHkgZG8KPiA+ID4KPiA+ID4gICBHUlVCX0VGSV9GQUxTRSA9IDAsCj4gPgo+ID4gR29v
ZCBpZGVhLgo+ID4KPiA+ID4KPiA+ID4gPiArICAgIEdSVUJfRUZJX1RSVUUKPiA+ID4gPiArICB9
Owo+ID4gPgo+ID4gPiBJIHdvdWxkIG1vdmUgR1JVQl9QQUNLRUQgaGVyZSB0byBiZSBpbmxpbmUg
d2l0aCBpdHMgb3RoZXIgdXNlcy4KPiA+Cj4gPiBUaGUgZm9sbG93aW5nIGZyb20gdGhlIEdDQyBt
YW51YWwgaGFzIG1lIHF1ZXN0aW9uaW5nIHdoeSB3ZSBkbyB0aGlzOgo+ID4gIllvdSBjYW4gYWxz
byBwbGFjZSBbYXR0cmlidXRlc10ganVzdCBwYXN0IHRoZSBjbG9zaW5nIGN1cmx5IGJyYWNlIG9m
Cj4gPiB0aGUgZGVmaW5pdGlvbiwgYnV0IHRoaXMgaXMgbGVzcyBwcmVmZXJyZWQgYmVjYXVzZSBs
b2dpY2FsbHkgdGhlIHR5cGUKPiA+IHNob3VsZCBiZSBmdWxseSBkZWZpbmVkIGF0IHRoZSBjbG9z
aW5nIGJyYWNlLiJbMl0gSSdsbCBjaGFuZ2UgdGhpcyBpbgo+ID4gdGhlIG5leHQgaXRlcmF0aW9u
IGZvciBjb25zaXN0ZW5jeSwgYnV0IHBlcmhhcHMgd2Ugc2hvdWxkIHJlY29uc2lkZXIKPiA+IHRo
ZSBwb2xpY3k/Cj4gCj4gSSBhbSBPSyB3aXRoIGRvaW5nIHRoaXMgY2xlYW51cCBidXQgYWZ0ZXIg
dGhlIHJlbGVhc2UuLi4KClNvdW5kcyBnb29kLiBJIHRoaW5rIGl0cyBwcmV0dHkgbG93IHByaW9y
aXR5LgoKR2xlbm4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
