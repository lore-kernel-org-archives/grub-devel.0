Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 062D3C19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 05:24:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tobnx-0000sE-0L; Sun, 02 Mar 2025 00:23:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobnv-0000p3-Ed
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:23:55 -0500
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobnt-0002p4-CS
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:23:55 -0500
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-6e89ccbbaa9so22742556d6.2
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 21:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740893032;
 x=1741497832; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=nmamc32oaBEzbcMKwF84pNZIWFk0SqNLuxPP9X3MwfM=;
 b=M58eVFUmHsQkn5wY2EABbJ6ilRWCMlmljlIVEqd5syvHkoBKvc59YfD4aDjcJunY6q
 qqzqWzhSTjFABfr/mgw+tf/GZVGCoDozVlZBSjX95l4FNQhLbMpSMP5VGFWBtSjzAw6G
 LVY8fKl3xC7xXqI0X/OKeYVHZXShflZ06g87nyxr3a4GJ519TmMztFIQReik4WJBvKNy
 M9zHYSvqGvpHAqLx74KPO9M3LWPlQGCvXRSMT+K6Svod/EInyd0eVaYTZTvQ4iM7/O9g
 aFAlUpJdDmKgOT+nkFP5MpwdUYOmUawF4YjPf6yPuRkAP1H1Zx3x8bC9KRmmLrWSVjQy
 aV9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740893032; x=1741497832;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=nmamc32oaBEzbcMKwF84pNZIWFk0SqNLuxPP9X3MwfM=;
 b=rsXyN/JskZKbx8I+RTgpMGkv+cZH7QKjBQdE2EepoZilb1MJBDO81J8ToLAa3cn6GS
 4vPDBPE/2OTUMJPQBWS0d8VPtBTe5cC9sLrb96Fj1upb9n3ytqPZJ1bjyEyZf6QfIZZc
 XYEJHForcC0/35RrheuIrqKxC31BbAGKwwJEAgHPZDXLvZwKOoOtuCDzuxZ0yiAxcgyC
 +mTUlLfYB9MHHWm4sT2sIesryaMTwRkq4OyhJbA6iqJdR6YlysaKxnmOF/VCgHNOGXhg
 wdPUzPlqZDJWWApux8Kwa/iUI54HfTRckhtS2vmGY1ZkVJoitffkmCL2bOVzORstY8gD
 2rxg==
X-Gm-Message-State: AOJu0YzgCTB6+CsBAojlCY/NwOxXWOl2ewihxcDzY1V5pxpD39mye+0Q
 c3x1cRBC6qpXWhsR9oGVpmzRK1xpTS+tYt5ikhmX83srDQpR7cGOJKihjhuWULOcr//6QtKharY
 =
X-Gm-Gg: ASbGncv22EqHP2ZLTHIjs+ZOh7sFrajDhkzHoqqnA2ngx6bKEj3c2OteAUhUCGPYGtW
 bPep9yYgIwvx5fUuEjmcBSabxEpQMpmLcCwL17PSkd5nI5BbllMlj30gQS8P+mmImSLZZ+RkwIY
 FXNyXEJ73OBFKuWLCqUIIG/Fr/myQCoViDXkhcKfzGT36twmowIxZdhtnzz9usXE23HYOoIf5r2
 UeCuN61DkmQWABrypyzzPaqUuFVTJHhUSmwcXdPZhURjAFGhqX3qjFONXCmwLq51p0DTT+hm0vy
 MShsdmWSemy6qOcWCmjUxagScEjBA5PYgemQMKPJKD/bmdBElZi666oFZFQxRDaU
X-Google-Smtp-Source: AGHT+IEJsPolKo1P7W9GqJAAf1epnL4HFxPBcr6XnFM/mqoYAxnEUWVA+g/oHDCbSBNF94aciQG+0Q==
X-Received: by 2002:a05:6214:e67:b0:6e6:6b5b:e559 with SMTP id
 6a1803df08f44-6e8a0d85e9fmr124174906d6.34.1740893031806; 
 Sat, 01 Mar 2025 21:23:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c36fef5d2asm453378585a.42.2025.03.01.21.23.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 21:23:50 -0800 (PST)
Date: Sat, 1 Mar 2025 23:23:41 -0600
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Cc: Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH v2 0/4] EFI envblk
Message-ID: <20250301232341.1b9f258b@crass-HP-ZBook-15-G2>
In-Reply-To: <cover.1727071157.git.development@efficientek.com>
References: <cover.1727071157.git.development@efficientek.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf33.google.com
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

RGFuaWVsLAoKSXMgdGhpcyBzdGlsbCBpbiB0aGUgdG8gYmUgcmV2aWV3ZWQgcXVldWU/IERlc3Bp
dGUgaG93IGxvbmcgaXRzIGJlZW4sIEkKYmVsaWV2ZSB0aGlzIHBhdGNoIHNlcmllcyBzdGlsbCBh
cHBsaWVzIGNsZWFubHkgdG8gbWFzdGVyLgoKR2xlbm4KCk9uIE1vbiwgMjMgU2VwIDIwMjQgMDE6
MDQ6NTQgLTA1MDAKR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4g
d3JvdGU6Cgo+IFVwZGF0ZSB2MjoKPiAgKiBSZWJhc2Ugb250byBjdXJyZW50IG1hc3Rlci4gVGhp
cyByZWFsbHkgZGlkIG5vdCBjaGFuZ2UgdGhlIGNvbnRlbnRzIG9mCj4gICAgdGhlIHBhdGNoIHRo
b3VnaAo+IAo+IFRoaXMgcGF0Y2ggc2VyaWVzIChmb3IgbWUpIHdhcyBtb3RpdmF0ZWQgYnkgdGhl
ICJnZGI6IEFkZCBtb3JlIHN1cHBvcnQgZm9yCj4gZGVidWdnaW5nIG9uIEVGSSBwbGF0Zm9ybXMi
IHBhdGNoIHNlcmllcywgd2hpY2ggYWxsb3dlZCBwcmludGluZyBpbiBlYXJseQo+IEVGSSBpbml0
IG9mIHRoZSBHREIgY29tbWFuZCBmb3IgcHJvcGVybHkgbG9hZGluZyBzeW1ib2xzLiBUaGF0IGFw
cHJvYWNoIG9mCj4gaGF2aW5nIHRoZSBmdW5jdGlvbmFsaXR5IGJlIGluY2x1ZGVkIGF0IGNvbXBp
bGUgdGltZSB3YXMgdWx0aW1hdGVseQo+IHJlamVjdGVkLiBEdXJpbmcgdGhlIGRpc2N1c3Npb24g
b2YgdGhhdCBzZXJpZXMsIFJvYmJpZSBzdWdnZXN0ZWRbMV0gdXNpbmcKPiBwYXRjaGVzIGJ5IFBl
dGVyIGFuZCBpbiB0aGUgUmVkaGF0IGRvd25zdHJlYW0gcmVwbyB3aGljaCB1c2VzIGFuIEVGSQo+
IHZhcmlhYmxlIHRvIHN0b3JlIGEgR1JVQiBlbnYgYmxvY2suIFVzaW5nIHRoaXMsIGEgdXNlciBj
b3VsZCBzdG9yZSBhCj4gdmFyaWFibGUgaW4gdGhlIGVudiBibG9jayBzdG9yZWQgaW4gdGhlIEVG
SSB2YXJpYWJsZSBhbmQgdGhlbiBoYXZlIEdSVUIKPiBsb2FkIHRoYXQgZW52IGJsb2NrIGluIGVh
cmx5IGluaXQgYXMgYSB3YXkgdG8gZW5hYmxlIHRoZSBwcmludGluZyBvZiB0aGUKPiBHREIgY29t
bWFuZC4KPiAKPiBJJ3ZlIHRha2VuIHRoZSBvcmlnaW5hbCBwYXRjaGVzIGJ5IFBldGVyLCBtYWRl
IG1vcmUgc3VpdGFibGUgZm9yIGluY2x1ZGluZwo+IGluIEdSVUIsIGZpeGVkIHNvbWUgYnVncywg
YW5kIGFkZGVkIGEgbWlub3IgZmVhdHVyZS4gVGhlIGZpcnN0IHBhdGNoLCBhZGRzCj4gZW52IGJs
b2NrIGxvYWRpbmcgaW4gZWFybHkgRUZJIGluaXQgZnJvbSB0aGUgR1JVQl9FTlYgRUZJIHZhcmlh
YmxlLiBUaGUKPiBzZWNvbmQgcGF0Y2ggaXMgaW5jbHVkZWQgdG8gcHJvdmlkZSB0b29scyBmb3Ig
R1JVQiB0byBzZXQgdGhpcyBFRkkgZW52Cj4gYmxvY2sgaXRzZWxmLCBhcyBvcHBvc2VkIHRvIG5l
ZWRpbmcgdG8gdXNlIHRoZSBtZXRob2Qgc3VnZ2VzdGVkIGJ5Cj4gUm9iYmllWzFdLCB3aGljaCBy
ZXF1aXJlcyBHTlUvTGludXggYW5kIHRoZSB1c2VyLXNwYWNlIGdydWIyLWVkaXRlbnYKPiB1dGls
aXR5LiBPZiBjb3Vyc2UsIGlmIEdSVUIgaXMgY3Jhc2hpbmcgYmVmb3JlIG9uZSBjYW4gcnVuIHRo
ZQo+IGVmaS1leHBvcnQtZW52IGNvbW1hbmQsIHRoZW4gb3RoZXIgd2F5cyBvZiBjcmVhdGluZyBh
bmQgc2V0dGluZyB0aGUgRUZJCj4gZW52YmxrIHZhcmlhYmxlIGFyZSBuZWNlc3NhcnkuIFRoZSB0
aGlyZCBwYXRjaCBhZGRzIGEgdGVzdCB3aGljaCBjaGVja3MgdGhlCj4gdXNhYmlsaXR5IG9mIHRo
ZSBjb21tYW5kcyBhbmQgdGhlIGVhcmx5IGluaXQgbG9hZGluZy4gQW5kIHRoZSBsYXN0IHBhdGNo
LAo+IHdoaWNodm1vdGl2YXRlZCB0aGlzIHNlcmllcywgcHJpbnRzIHRoZSBHREIgY29tbWFuZCBz
dHJpbmcgaWYgdGhlIEdSVUIKPiB2YXJpYWJsZSBuYW1lZCAiZW5hYmxlX2Vhcmx5aW5pdF9nZGJp
bmZvIiBpcyBwcmVzZW50IGFuZCBpcyBzZXQgdG8gIjEiLCBhZnRlcgo+IHRoZSBlbnYgYmxvY2sg
aXMgbG9hZGVkIGZyb20gdGhlIEdSVUJfRU5WIEVGSSB2YXJpYWJsZS4gV2UgbWlnaHQgd2FudCBh
Cj4gZGlmZmVyZW50IG5hbWUgZm9yIHRoZSBHUlVCIHZhcmlhYmxlLCBJIGRvbid0IHJlYWxseSBo
YXZlIGEgcHJlZmVyZW5jZS4KPiAKPiBHbGVubgo+IAo+IFsxXSBodHRwczovL21haWwuZ251Lm9y
Zy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIzLTAzL21zZzAwMDcyLmh0bWwKPiAKPiBHbGVu
biBXYXNoYnVybiAoMik6Cj4gICB0ZXN0czogQWRkIGVmaWVudl90ZXN0IGZvciB0ZXN0aW5nIGVm
aS1leHBvcnQtZW52IGFuZCBlZmktbG9hZC1lbnYKPiAgIGVmaTogUHJpbnQgR0RCIGNvbW1hbmQg
Zm9yIGxvYWRpbmcgc3ltYm9scyBpZiB2YXJpYWJsZSBleGlzdHMKPiAKPiBQZXRlciBKb25lcyAo
Mik6Cj4gICBlZmk6IExvYWQgZW52IGJsb2NrIGZyb20gR1JVQl9FTlYgRUZJIHZhcmlhYmxlIGlu
IGVhcmx5IGluaXQKPiAgIGVmaTogQWRkIGVmaS1leHBvcnQtZW52IGFuZCBlZmktbG9hZC1lbnYg
Y29tbWFuZHMKPiAKPiAgTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICB8ICAgNiArKwo+ICBk
b2NzL2dydWIudGV4aSAgICAgICAgICAgICAgIHwgIDI0ICsrKysrCj4gIGdydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZiAgfCAgIDcgKysKPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9lbnYuYyB8
IDE4MiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICBncnViLWNvcmUva2Vy
bi9lZmkvZWZpLmMgICAgIHwgICAzICsKPiAgZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyAgICB8
ICAzNyArKysrKysrCj4gIGdydWItY29yZS9saWIvZW52YmxrLmMgICAgICAgfCAgNDMgKysrKysr
KysrCj4gIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggICAgICAgfCAgIDUgKwo+ICBpbmNsdWRlL2dy
dWIvbGliL2VudmJsay5oICAgIHwgICAzICsKPiAgdGVzdHMvZWZpZW52X3Rlc3QuaW4gICAgICAg
ICB8ICA1NyArKysrKysrKysrKwo+ICAxMCBmaWxlcyBjaGFuZ2VkLCAzNjcgaW5zZXJ0aW9ucygr
KQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9lbnYuYwo+ICBj
cmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvZWZpZW52X3Rlc3QuaW4KPiAKPiBSYW5nZS1kaWZmIGFn
YWluc3QgdjE6Cj4gMTogIDE1YTljNzExMmVhZSAhIDE6ICBkMmFkMDkwZDc0ODYgZWZpOiBMb2Fk
IGVudiBibG9jayBmcm9tIEdSVUJfRU5WIEVGSSB2YXJpYWJsZSBpbiBlYXJseSBpbml0Cj4gICAg
IEBAIGdydWItY29yZS9rZXJuL2VmaS9pbml0LmMKPiAgICAgICAjaWZkZWYgR1JVQl9TVEFDS19Q
Uk9URUNUT1IKPiAgICAgICAKPiAgICAgICBzdGF0aWMgZ3J1Yl9lZmlfY2hhcjE2X3Qgc3RhY2tf
Y2hrX2ZhaWxfbXNnW10gPQo+ICAgICAtQEAgZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYzogc3Rh
Y2tfcHJvdGVjdG9yX2luaXQgKHZvaWQpCj4gICAgICtAQCBncnViLWNvcmUva2Vybi9lZmkvaW5p
dC5jOiBncnViX3N0YWNrX3Byb3RlY3Rvcl9pbml0ICh2b2lkKQo+ICAgICAgIAo+ICAgICAgIGdy
dWJfYWRkcl90IGdydWJfbW9kYmFzZTsKPiAgICAgICAKPiAyOiAgZDAwMGNkYmQwNDY4ID0gMjog
IDQ1NmY0MjQ1ZWY3NiBlZmk6IEFkZCBlZmktZXhwb3J0LWVudiBhbmQgZWZpLWxvYWQtZW52IGNv
bW1hbmRzCj4gMzogIDM5NjZlYmE0YTMyYiA9IDM6ICAwNDA3MmJjY2MyYzcgdGVzdHM6IEFkZCBl
ZmllbnZfdGVzdCBmb3IgdGVzdGluZyBlZmktZXhwb3J0LWVudiBhbmQgZWZpLWxvYWQtZW52Cj4g
NDogIGI2NWU3YThiYWM0MCA9IDQ6ICBhMjM2NjdkMjVmNDAgZWZpOiBQcmludCBHREIgY29tbWFu
ZCBmb3IgbG9hZGluZyBzeW1ib2xzIGlmIHZhcmlhYmxlIGV4aXN0cwoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
