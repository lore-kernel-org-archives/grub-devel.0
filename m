Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63BC2E77184
	for <grub-devel@archiver.kernel.org>; Tue, 17 Dec 2024 12:46:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNWxR-0006hW-2s; Tue, 17 Dec 2024 07:45:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tNWxD-0006gL-Am
 for grub-devel@gnu.org; Tue, 17 Dec 2024 07:45:36 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tNWxA-000486-3i
 for grub-devel@gnu.org; Tue, 17 Dec 2024 07:45:34 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4361fe642ddso55582515e9.2
 for <grub-devel@gnu.org>; Tue, 17 Dec 2024 04:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734439526; x=1735044326; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Rm+syrQbdkhIZAIUOI5wx5WW6oa9fvTpJmS5iQkufGY=;
 b=ec0nUHphKh2oWCSv+ESmEn85SuAGulu8AedEVBTUUPed6/fal0bM2041CHEtb1yy8V
 twJN7gescCzJBJv4CQWZdCgxxvGUjALeOdxjWdMKCziVOKP6i7TqeZTTKfsNeQwcmiAy
 L2UhaqNoL+VfgBPyLLFCRZuo2MQYt1DJTW2je+y7Q/9rOxLdi3NydFeJLJcfMXAjskq2
 cNO71fXtdFD3YE7M1TW0rAF2cNVfDXSzwFyNBj/SO5+dTVX91evO7SrpaTlBvTtvraEe
 EEF57wyC/iFPr6odKEeDPqhDlHQL3H0VlDPfwkUdEh8knsS163AbiOwOKHsVxPls1kna
 dAVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734439526; x=1735044326;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Rm+syrQbdkhIZAIUOI5wx5WW6oa9fvTpJmS5iQkufGY=;
 b=YwxIjmRfufO/oXNqsD+zAJX0mKhIkPa8JlF7/XTF4PinP1IB+FYJgrkcGxacCP9NAS
 PBnYbKxz+2ogOgdwZVCoxU/bO+iQp/zc415hQDnO+G5E+otK7fl8a6RjhJzoqyQwWGIx
 tNn2/NROnFxJj5VsoiQVzomKkxLyewtXBpSojUsI+DDWFzj+jDWaFmIxwTORiS3oSPH8
 4q3+dlZTJOOeK8v/a46uPs524fdKeloloeBXbOdVJXB00jF6aAe0rKcVKfjPgx8jHH+E
 yC2YpN1PZTV9kWTVt47uqmEdwlb5rOhBo37j+jw7YJytJK/EzcsQXnJTMwjoVUIelwFT
 E72A==
X-Forwarded-Encrypted: i=1;
 AJvYcCVj+htaE2WwRsCt60sTe2GP2yJeJaUVzAfx8NpAkR1gEL/yDaFOy9x1YZTLIO1AiaqNQhVgFVaoEvvU@gnu.org
X-Gm-Message-State: AOJu0Yz01/bYMlmDfkqvlUWzlS31bfkJb+2YKbOBGUOQlE3AXswWgV6K
 2F5ZCfJOKvjWKLGxOl7yzDKPOJe3ggdrCE2XwVgDmjh5iKOuQEKczuhvJjaj2Yc=
X-Gm-Gg: ASbGncvrvbVOPsaxDcOYPtC05MQ/+RBfnC70d/jBX8z7UXR1cDSOwWChzSdqruDdcqm
 IqAt/0cWYwJ7edZl6a+1spcUq0UXoezsG4owu8Jd7kAvSUQUTEPEGiDWO5yutz8ZGzaJEJrBjfs
 QXGgBBB5uTTgLgGlKcVu9v8MXLgvk9QVK2DbejaICIg+WgWKDSqaFdWTGgiCPUiPWHevTA0jx0q
 z2tNpeO2FRIz9IPxinXqcp7NhSUArKU6lM5V7wN5ZS8Pl4L7jZZ1cLK+aBodP2EqbciKeHr08BG
 wHEEHwz/A2qIYGdS4MTfPQ7xQj0iuC2vFESmeFfZP+r5BdIx
X-Google-Smtp-Source: AGHT+IG0KWBhvosH0jsy7AU63ysQ4xowxL0Nz2I0cLYn4hzJT4LMjUmq0cWPbZEzkcrfyi7VW4cc0Q==
X-Received: by 2002:a05:600c:a011:b0:434:ffb2:f9df with SMTP id
 5b1f17b1804b1-4362aa40bbcmr156154975e9.17.1734439526507; 
 Tue, 17 Dec 2024 04:45:26 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4362559ec08sm172407415e9.22.2024.12.17.04.45.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Dec 2024 04:45:25 -0800 (PST)
Date: Tue, 17 Dec 2024 20:45:18 +0800
To: Zdenek Kabelac <zdenek.kabelac@gmail.com>
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
Message-ID: <yjiu3c3e4aknayawhw7lw52kev6fvp4wm6n6wte4t27hx3fr4u@cc5bu2ij2ia3>
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
 <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32e.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Glass Su <glass.su@suse.com>,
 Heming Zhao <heming.zhao@suse.com>,
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, grub-devel@gnu.org,
 util-linux@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBEZWMgMTcsIDIwMjQgYXQgMTE6MjE6MjZBTSArMDEwMCwgWmRlbmVrIEthYmVsYWMg
d3JvdGU6Cj4gRG5lIDE3LiAxMi4gMjQgdiAxMDoxMyBHbGFzcyBTdSBuYXBzYWwoYSk6Cj4gPiAK
PiA+ID4gT24gRGVjIDE3LCAyMDI0LCBhdCAxNjozNCwgSGVtaW5nIFpoYW8gPGhlbWluZy56aGFv
QHN1c2UuY29tPiB3cm90ZToKPiA+ID4gCj4gPiA+IEhpIExWTTIgbWFpbnRhaW5lcnMsCj4gPiA+
IAo+ID4gPiBPbmUgb2YgU1VTRSdzIGN1c3RvbWVycyBlbmNvdW50ZXJlZCBhbiBpc3N1ZSB3aXRo
IExWTTIuIFRoZSB1c2VyIGNyZWF0ZWQgc2V2ZXJhbCBwYXJ0aXRpb25zLCBvbmUgb2Ygd2hpY2gg
d2FzIG1hcmtlZCBhcyAiQklPUyBib290IiAoNCkgaW5zdGVhZCBvZiAiTElOVVggTFZNIiAoOEUp
LiBTdWJzZXF1ZW50bHksIHRoZSB1c2VyIHJhbiBwdmNyZWF0ZS92Z2NyZWF0ZS9sdmNyZWF0ZSBv
biB0aGlzIHBhcnRpdGlvbi4gRHVyaW5nIGEgc3lzdGVtIHVwZGF0ZSwgZ3J1YjItaW5zdGFsbCBp
bnN0YWxsZWQgR1JVQjIgaW4gdGhlICJCSU9TIGJvb3QiIHBhcnRpdGlvbiwgcmVzdWx0aW5nIGlu
IExWTTIgbWV0YWRhdGEgY29ycnVwdGlvbi4KPiA+ID4gCj4gPiA+IFRoZSByb290IGNhdXNlIG9m
IHRoaXMgaXNzdWUgaXMgdGhhdCBncnViMi1pbnN0YWxsIHRhcmdldHMgdGhlICJCSU9TIGJvb3Qi
IHBhcnRpdGlvbiB3aGVuIHRoaXMgbHZtMiBkZXZpY2UgaXMgc3BlY2lmaWVkIGZvciBpbnN0YWxs
YXRpb24uIElmIHRoZSB1c2VyIGhhZCBpbml0aWFsbHkgbWFya2VkIHRoZSBwYXJ0aXRpb24gYXMg
IkxJTlVYIExWTSIsIGdydWIyLWluc3RhbGwgd291bGQgbm90IGhhdmUgY2hvc2VuIHRoaXMgcGFy
dGl0aW9uLgo+ID4gPiAKPiA+ID4gT24gdGhlIG90aGVyIGhhbmQsIGl0IHdvdWxkIGJlIGJlbmVm
aWNpYWwgaWYgTFZNMiBjb3VsZCBpbXBsZW1lbnQgYSBuZXcgZmlsdGVyIG9yIGEgZmlsdGVyIGZ1
bmN0aW9uIHRvIGRldGVjdCBhbmQgZXhjbHVkZSB0aGUgIkJJT1MgYm9vdCIgcGFydGl0aW9uIGZy
b20gYmVpbmcgY29uc2lkZXJlZCBhIHZhbGlkIHRhcmdldCBmb3IgTFZNMiBkZXZpY2UgY3JlYXRp
b24uIFRoaXMgY291bGQgaW52b2x2ZSBpc3N1aW5nIGEgd2FybmluZyBvciBlcnJvciBtZXNzYWdl
IHRvIGFsZXJ0IHRoZSB1c2VyIG9mIHRoZSBwb3RlbnRpYWwgY29uZmxpY3QuIFRoaXMgbWF5IGFs
c28gaGVscCB1c2VyIHRvIG5vdGljZSB0aGUgaXNzdWUgbW9yZSBlYXNpbHkuCj4gCj4gSGkKPiAK
PiBsdm0yIGlzIHVzaW5nICBibGtpZCB0byBkZXRlY3QgJ3ByZXNlbnQnIHNpZ25hdHVyZSBvbiBh
IGJsb2NrIGRldmljZSAtIGFuZAo+IG5vcm1hbGx5IHByb21wdCB0byBjb25maXJtIHdpcGluZyBz
dWNoIHNpZ25hdHVyZS4KPiAKPiBXZSBtYXkgcG9zc2libHkgYWRkIHNpbWlsYXIgbG9naWMgZm9y
ICdwYXJ0aXRpb24gc2lnbmF0dXJlcycuCj4gCj4gSG93ZXZlciB0aGVyZSBpcyBzdGlsbCB0aGUg
cGxhaW4gZmFjdCB0aGF0IGx2bTIgIHdpdGggIC0tZm9yY2UgIG9yIGV2ZW4ganVzdAo+ICctLXll
cycgb3B0aW9uIGlzIGFzc3VtZWQgdG8gc2ltcGx5IHByb2NlZWQgIGFuZCBjbGVhbiZjbGVhciBz
dWNoCj4gY29uZmxpY3Rpbmcgc2lnbmF0dXJlcyBhbmQgc2ltcGx5IG1ha2VzIHRoZSBibG9jayBk
ZXZpY2UgdG8gYmUgYSBQVi4KPiAKPiBBbGwgdGhhdCBzYWlkIElNSE8gcHJpbWFyeSBidWcgaGVy
ZSBpcyB3aXRoaW4gICdncnViMi1pbnN0YWxsJyAgd2hpY2ggc2ltcGx5Cj4gc2hvdWxkIG5vdCBi
ZSBibGluZGluZ2x5IG92ZXJ3cml0aW5nICBibG9jayBkZXZpY2Ugd2hpY2ggaXMgaW4gdXNlIC0g
dGhpcwo+IHNob3VsZCBiZSBmaXhlZCBBU0FQIGFzIHRoZXJlIGlzIHRoZSBiaWdnZXN0IHJpc2sg
b2YgZGF0YSBsb3NzLCBhbHRob3VnaCBJCj4gZ3Vlc3MgZXZlcnlvbmUgaXMgdXNpbmcgICdncnVi
Mi1pbnN0YWxsIC0tZm9yY2UnICAtIGFzIHdpdGhvdXQgdGhpcyBvcHRpb24KPiAoZXZlbiBpbiBt
eSBwZXJzb25hbCBleHBlcmllbmNlKSBpcyB0eXBpY2FsbHkgcmVmdXNpbmcgdG8gZG8gYW55IHdv
cmsuLi4uCgpJTUhPLCB0aGUgQklPUyBCb290IHBhcnRpdGlvbiBpcyBkZWRpY2F0ZWQgdG8gZ3J1
YiBib290IGNvZGUgYW5kIGNhbm5vdApiZSBzaGFyZWQgd2l0aCBvdGhlciBzb2Z0d2FyZS4gQW55
IGF0dGVtcHQgb3RoZXIgdGhhbiBncnViIHdyaXRpbmcgdG8KdGhpcyBhcmVhIHNob3VsZCBiZSBw
cm9oaWJpdGVkLCBpdCBzaG91bGQgbm90IGJlIHRoZSBvdGhlciB3YXkgYXJvdW5kLgpGdXJ0aGVy
bW9yZSwgYWRkaW5nIHN1Y2ggY2hlY2sgY291bGQgbGVhZCB0byB1bmV4cGVjdGVkIGZhaWx1cmVz
IGlmIHRoZQpkYXRhIGlzIGEgbGVmdG92ZXIuCgpHcnViIGRvZXMgbm90IHdyaXRlIGJsaW5kbHks
IGl0IGNoZWNrcyB0aGF0IHRoZSBwYXJ0aXRpb24gaXMgaW5kZWVkIGEKQklPUyBCb290IHBhcnRp
dGlvbiBiZWZvcmUgd3JpdGluZyB0byBpdCwgYXMgdGhlIHVzZXIgaXMgcmVxdWlyZWQgdG8KZXhw
bGljaXRseSBzZXQgdGhlIHBhcnRpdGlvbiB0eXBlLgoKRm9yIExWTSByb290IHdpdGggbGVnYWN5
IEJJT1MgYm9vdCwgaGF2aW5nIGEgQklPUyBCb290IHBhcnRpdGlvbiBpcwptYW5kYXRvcnksIG90
aGVyd2lzZSBncnViIHdvbid0IGhhdmUgdXNhYmxlIHNwYWNlIHRvIGVtYmVkIHRoZSBib290IGNv
ZGUKaW4gdGhlIEdQVCBwYXJ0aXRpb24gbGF5b3V0LCBhbmQgeW91IHdvbid0IGJlIGFibGUgdG8g
Ym9vdCBvciBhY2Nlc3MgYQpmdW5jdGlvbmFsIHN5c3RlbSBpbiB0aGUgZmlyc3QgcGxhY2UuIFRo
YXQgc2FpZCwgdGhlIEJJT1MgQm9vdCBwYXJ0aXRpb24KaXMgaW4gdXNlIGJ5IGdydWIgYmVmb3Jl
IGl0IGlzIG1pc3Rha2VubHkgdXNlZCB0byBjcmVhdGUgYSBQViBhbmQgZXh0ZW5kCnRoZSBMVk0g
cm9vdCBvbnRvIGl0LiBJdCBpcyB1bmxpa2VseSB0aGF0IEdSVUIgaXMgb3ZlcndyaXRpbmcgaXQu
IEluCnN1Y2ggY2FzZXMsIGl0J3MgbW9yZSBsaWtlbHkgdGhlIG90aGVyIHdheSBhcm91bmQuCgpU
aGFua3MsCk1pY2hhZWwKCj4gCj4gQW5kIHNhbWUgYXBwbGllcyB0byBtb3N0IFVJIHRvb2xzIEkn
dmUgc2VlbiB0aGF0IHVzZSBsdm0yIC0gYWxsIHNlZW0gdG8gYmUKPiBwdXNoaW5nICAnLS1mb3Jj
ZSAmIC0teWVzJyB3aXRoIGVhY2ggaXQgZW1pdHRlZCBsdm0yIGNvbW1hbmQuLi4KPiAKPiBSZWdh
cmRzCj4gCj4gWmRlbmVrCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
