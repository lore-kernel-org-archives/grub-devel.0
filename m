Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF0DDD49789
	for <grub-devel@archiver.kernel.org>; Sun,  1 Dec 2024 20:30:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tHqa2-0005EI-PA; Sun, 01 Dec 2024 15:30:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tHqZz-0005Ds-RS
 for grub-devel@gnu.org; Sun, 01 Dec 2024 15:30:07 -0500
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tHqZx-0004FS-K5
 for grub-devel@gnu.org; Sun, 01 Dec 2024 15:30:07 -0500
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-5ceb03aadb1so4099580a12.0
 for <grub-devel@gnu.org>; Sun, 01 Dec 2024 12:30:00 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AJvYcCVSh7ctSOpWkt0tmvofMCTlVEo427JBxXo10Q3zQ1De8jPpDM/jZBY+2e3sc2qDQ9DS8co99IveZKJy@gnu.org
X-Gm-Message-State: AOJu0Yzjqaln8KehfkczOOzXdaAmxf8Q/BLzSH6nf5vwQ+7ssm4RWh87
 +UpBrnrNiksYUGoKEli/g3O/BDG+1PDpnO4Cko1RwV4ClCwiWK42Ox3oFmJnVhOwBUZNfnDeXE2
 KbbflICQgceZDo7/TLFl+AEzggXE=
X-Google-Smtp-Source: AGHT+IG6YCfNSqsSiEvAYjLaGgXdS+ZanX2hT6Zfccloh003yLftNG892/gcqw9+ZzGbwCBScBEdtkeTxEjOFgpLAXc=
X-Received: by 2002:a05:6402:510a:b0:5d0:e877:764e with SMTP id
 4fb4d7f45d1cf-5d0e8777c21mr2441706a12.24.1733084997637; Sun, 01 Dec 2024
 12:29:57 -0800 (PST)
MIME-Version: 1.0
References: <20241130214556.1549529-1-floppym@gentoo.org>
 <CAMj1kXGMniOJLex3R0DDcOvUEW-KAvGmf6tAyW0aN_hth7+mqw@mail.gmail.com>
 <CAJ0EP43JgDHaT2219eqkwPFv4jSpjYfNqZ-M9vnz=+cZiHq=zw@mail.gmail.com>
In-Reply-To: <CAJ0EP43JgDHaT2219eqkwPFv4jSpjYfNqZ-M9vnz=+cZiHq=zw@mail.gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Sun, 1 Dec 2024 15:29:46 -0500
X-Gmail-Original-Message-ID: <CAJ0EP40A=7R7v1vdm9zGqudNYH8W4atqyhPtakZNHKZF4FBVSg@mail.gmail.com>
Message-ID: <CAJ0EP40A=7R7v1vdm9zGqudNYH8W4atqyhPtakZNHKZF4FBVSg@mail.gmail.com>
Subject: Re: [PATCH] efi: stub out __grub_efi_api when GRUB_UTIL is defined
To: Ard Biesheuvel <ardb@kernel.org>, grub-devel@gnu.org
Cc: Mike Gilbert <floppym@gentoo.org>
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gU3VuLCBEZWMgMSwgMjAyNCBhdCAzOjIw4oCvUE0gTWlrZSBHaWxiZXJ0IDxmbG9wcHltQGdl
bnRvby5vcmc+IHdyb3RlOgo+Cj4gT24gU3VuLCBEZWMgMSwgMjAyNCBhdCA3OjU34oCvQU0gQXJk
IEJpZXNoZXV2ZWwgPGFyZGJAa2VybmVsLm9yZz4gd3JvdGU6Cj4gPgo+ID4gT24gU2F0LCAzMCBO
b3YgMjAyNCBhdCAyMjo0NiwgTWlrZSBHaWxiZXJ0IDxmbG9wcHltQGdlbnRvby5vcmc+IHdyb3Rl
Ogo+ID4gPgo+ID4gPiBtc19hYmkgaXMgbm90IGEgdmFsaWQgYXR0cmlidXRlIG9uIHgzMiAoX194
ODZfNjRfXyAmJiBfX0lMUDMyX18pLgo+ID4gPiBUaGlzIEFCSSBzaG91bGQgYmUgdW5uZWNlc3Nh
cnkgZm9yIHV0aWxzIGFueXdheS4KPiA+ID4KPiA+Cj4gPiBUaGVzZSB1dGlscyBhcmUgaG9zdCB0
b29scywgcmlnaHQ/IEUuZy4sIGdydWItaW5zdGFsbCwgdXBkYXRlLWdydWIsCj4gPiBldGMgcnVu
bmluZyB1bmRlciB0aGUgT1M/Cj4KPiBZZXMsIHRoZXNlIGFyZSB0aGUgaG9zdCB0b29scy4KPgo+
ID4gV2h5IGFyZSB0aG9zZSB1c2luZyBoZWFkZXJzIHRoYXQgZGVmaW5lIEVGSSBBUElzPwo+Cj4g
VGhlICJncnViLWZpbGUiIHByb2dyYW0gaGFzIGdydWItY29yZS9jb21tYW5kcy9maWxlLmMgbGlz
dGVkIGFzIG9uZSBvZgo+IGl0cyBzb3VyY2VzIGluIE1ha2VmaWxlLnV0aWwuZGVmLgo+Cj4gZ3J1
Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYyBpbmNsdWRlcyBncnViL2VmaS9lZmkuaCwgd2hpY2ggcHVs
bHMgaW4KPiBncnViL2VmaS9hcGkuaC4KCklmIEkgcmVtb3ZlICNpbmNsdWRlIDxncnViL2VmaS9l
ZmkuaD4gZnJvbSBncnViLWNvcmUvY29tbWFuZHMvZmlsZS5jLAppdCBjYXVzZXMgYSBjb3VwbGUg
b2YgZXJyb3JzOgoKZ3J1Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYzogSW4gZnVuY3Rpb24g4oCYZ3J1
Yl9jbWRfZmlsZeKAmToKZ3J1Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYzozOTI6NDE6IGVycm9yOiBz
dG9yYWdlIHNpemUgb2Yg4oCYbGjigJkgaXNu4oCZdCBrbm93bgogMzkyIHwgICAgICAgICBzdHJ1
Y3QgbGludXhfYXJjaF9rZXJuZWxfaGVhZGVyIGxoOwogICAgIHwgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIF5+CkluIGZpbGUgaW5jbHVkZWQgZnJvbSAuL2luY2x1ZGUv
Z3J1Yi9kbC5oOjI2LAogICAgICAgICAgICAgICAgZnJvbSBncnViLWNvcmUvY29tbWFuZHMvZmls
ZS5jOjE5OgpncnViLWNvcmUvY29tbWFuZHMvZmlsZS5jOjQwNDo0NDogZXJyb3I6CuKAmEdSVUJf
TElOVVhfQVJNX01BR0lDX1NJR05BVFVSReKAmSB1bmRlY2xhcmVkIChmaXJzdCB1c2UgaW4gdGhp
cwpmdW5jdGlvbik7IGRpZCB5b3UgbWVhbiDigJhHUlVCX0xJTlVYX0kzODZfTUFHSUNfU0lHTkFU
VVJF4oCZPwogNDA0IHwgICAgICAgICAgICAgZ3J1Yl9jcHVfdG9fbGUzMl9jb21waWxlX3RpbWUK
KEdSVUJfTElOVVhfQVJNX01BR0lDX1NJR05BVFVSRSkpCiAgICAgfCAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgXn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
