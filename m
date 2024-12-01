Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A75AD4978C
	for <grub-devel@archiver.kernel.org>; Sun,  1 Dec 2024 20:20:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tHqQe-0004Nb-SY; Sun, 01 Dec 2024 15:20:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tHqQd-0004N6-04
 for grub-devel@gnu.org; Sun, 01 Dec 2024 15:20:27 -0500
Received: from smtp.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tHqQa-0001Ib-UU
 for grub-devel@gnu.org; Sun, 01 Dec 2024 15:20:26 -0500
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-5ceb03aadb1so4093520a12.0
 for <grub-devel@gnu.org>; Sun, 01 Dec 2024 12:20:21 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AJvYcCUIC5uW3dhHiB8oTq3S6g4kxS2lyg+Ei32AQK2uAwuftf1eb2rNi4PsfA6DeAK+F1qL3he4j683Bjmw@gnu.org
X-Gm-Message-State: AOJu0Yy/oFud0Y3iPb+a1I9cBkuBhIDCqONZ7WxLRyjRgp58TrJvfT+w
 Yv279kuKZ5Sduo1SqJLR7oLwYS/tgXj2UAgdWZcYSGn3wF2zH/YE8g9PHYLDI07StyucHN8GhjE
 JbiJ2xsGfaPZgbFN3zeLqiz/fmhs=
X-Google-Smtp-Source: AGHT+IH1nF8hOc/e3lntsXPpRx2riLImqNum1urqy9aiWT4pr6DBTxlVJD081nYJ1E0PAzePBDt+LlSrdSlcf4YJHU8=
X-Received: by 2002:a05:6402:3588:b0:5d0:214b:96b0 with SMTP id
 4fb4d7f45d1cf-5d080c0fd37mr19984966a12.1.1733084417929; Sun, 01 Dec 2024
 12:20:17 -0800 (PST)
MIME-Version: 1.0
References: <20241130214556.1549529-1-floppym@gentoo.org>
 <CAMj1kXGMniOJLex3R0DDcOvUEW-KAvGmf6tAyW0aN_hth7+mqw@mail.gmail.com>
In-Reply-To: <CAMj1kXGMniOJLex3R0DDcOvUEW-KAvGmf6tAyW0aN_hth7+mqw@mail.gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Sun, 1 Dec 2024 15:20:06 -0500
X-Gmail-Original-Message-ID: <CAJ0EP43JgDHaT2219eqkwPFv4jSpjYfNqZ-M9vnz=+cZiHq=zw@mail.gmail.com>
Message-ID: <CAJ0EP43JgDHaT2219eqkwPFv4jSpjYfNqZ-M9vnz=+cZiHq=zw@mail.gmail.com>
Subject: Re: [PATCH] efi: stub out __grub_efi_api when GRUB_UTIL is defined
To: Ard Biesheuvel <ardb@kernel.org>, grub-devel@gnu.org
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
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

T24gU3VuLCBEZWMgMSwgMjAyNCBhdCA3OjU34oCvQU0gQXJkIEJpZXNoZXV2ZWwgPGFyZGJAa2Vy
bmVsLm9yZz4gd3JvdGU6Cj4KPiBPbiBTYXQsIDMwIE5vdiAyMDI0IGF0IDIyOjQ2LCBNaWtlIEdp
bGJlcnQgPGZsb3BweW1AZ2VudG9vLm9yZz4gd3JvdGU6Cj4gPgo+ID4gbXNfYWJpIGlzIG5vdCBh
IHZhbGlkIGF0dHJpYnV0ZSBvbiB4MzIgKF9feDg2XzY0X18gJiYgX19JTFAzMl9fKS4KPiA+IFRo
aXMgQUJJIHNob3VsZCBiZSB1bm5lY2Vzc2FyeSBmb3IgdXRpbHMgYW55d2F5Lgo+ID4KPgo+IFRo
ZXNlIHV0aWxzIGFyZSBob3N0IHRvb2xzLCByaWdodD8gRS5nLiwgZ3J1Yi1pbnN0YWxsLCB1cGRh
dGUtZ3J1YiwKPiBldGMgcnVubmluZyB1bmRlciB0aGUgT1M/CgpZZXMsIHRoZXNlIGFyZSB0aGUg
aG9zdCB0b29scy4KCj4gV2h5IGFyZSB0aG9zZSB1c2luZyBoZWFkZXJzIHRoYXQgZGVmaW5lIEVG
SSBBUElzPwoKVGhlICJncnViLWZpbGUiIHByb2dyYW0gaGFzIGdydWItY29yZS9jb21tYW5kcy9m
aWxlLmMgbGlzdGVkIGFzIG9uZSBvZgppdHMgc291cmNlcyBpbiBNYWtlZmlsZS51dGlsLmRlZi4K
CmdydWItY29yZS9jb21tYW5kcy9maWxlLmMgaW5jbHVkZXMgZ3J1Yi9lZmkvZWZpLmgsIHdoaWNo
IHB1bGxzIGluCmdydWIvZWZpL2FwaS5oLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
