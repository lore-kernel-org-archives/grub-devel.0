Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2029C982FE
	for <grub-devel@archiver.kernel.org>; Fri, 16 Jan 2026 21:04:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgqzF-0001kJ-ME; Fri, 16 Jan 2026 16:04:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vgqyz-0001YO-Bb
 for grub-devel@gnu.org; Fri, 16 Jan 2026 16:03:51 -0500
Received: from smtp.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vgqyx-0006AX-Hr
 for grub-devel@gnu.org; Fri, 16 Jan 2026 16:03:49 -0500
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 2E63D340EC1
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 21:03:43 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-64d0d41404cso4276692a12.0
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 13:03:43 -0800 (PST)
X-Gm-Message-State: AOJu0YxB5SWu9GNuN69ozxMiRZZGmSyUzIJ1zBl1LRC/IUFWp0j5RcGj
 pfbuqwxAs/grk3KCXoETSqIIkik8QZNBTJh2I+qpp/qe/0NyJFdeE8cDH+QqmTjdYvxT/xpXIa1
 VSxKP1JUa/kgPxbXp9jnNxht2V6juCWE=
X-Received: by 2002:a17:907:3e04:b0:b79:d24b:474d with SMTP id
 a640c23a62f3a-b8792d590e0mr327873766b.16.1768597420391; Fri, 16 Jan 2026
 13:03:40 -0800 (PST)
MIME-Version: 1.0
References: <aWf/kBwduwWenN+7@tomti.i.net-space.pl>
 <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
 <deed97a974e6b96b10cea64edbe593b78f23d198.camel@physik.fu-berlin.de>
In-Reply-To: <deed97a974e6b96b10cea64edbe593b78f23d198.camel@physik.fu-berlin.de>
From: Mike Gilbert <floppym@gentoo.org>
Date: Fri, 16 Jan 2026 16:03:28 -0500
X-Gmail-Original-Message-ID: <CAJ0EP43_EX_FAXSY3m4GnKq1MNoDvuqNLLDe1stuBeMaKRuJWA@mail.gmail.com>
X-Gm-Features: AZwV_QhAH9iqRLjYKkt_JLfQAf23Nl57NOU3kUxOktrQDuh60N0Bqijs-4oml98
Message-ID: <CAJ0EP43_EX_FAXSY3m4GnKq1MNoDvuqNLLDe1stuBeMaKRuJWA@mail.gmail.com>
Subject: Re: GRUB 2.14 released
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alexander.burmashev@oracle.com, 
 phcoder@gmail.com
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

T24gRnJpLCBKYW4gMTYsIDIwMjYgYXQgMjo1MeKAr1BNIEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJp
dHoKPGdsYXViaXR6QHBoeXNpay5mdS1iZXJsaW4uZGU+IHdyb3RlOgo+Cj4gSGkgTWlrZSwKPgo+
IE9uIEZyaSwgMjAyNi0wMS0xNiBhdCAxNDozNSAtMDUwMCwgTWlrZSBHaWxiZXJ0IHdyb3RlOgo+
ID4gT24gV2VkLCBKYW4gMTQsIDIwMjYgYXQgMzo0MeKAr1BNIERhbmllbCBLaXBlciB2aWEgR3J1
Yi1kZXZlbAo+ID4gPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gPiA+Cj4gPiA+IEhpIGFs
bCwKPiA+ID4KPiA+ID4gR1JVQiBtYWludGFpbmVycyBhcmUgcHJvdWQgdG8gYW5ub3VuY2UgR1JV
QiAyLjE0IHRoYXQgaGFzIGJlZW4ganVzdCByZWxlYXNlZC4KPiA+ID4gWW91IGNhbiBmaW5kIGxp
c3Qgb2YgbmV3IGZlYXR1cmVzIGFuZCBtYWpvciBmaXhlcyBzaW5jZSByZWxlYXNlIDIuMTIgaW4g
dGhlCj4gPiA+IE5FV1MgZmlsZS4KPiA+ID4KPiA+ID4gV2Ugd291bGQgbGlrZSB0byB0aGFuayBh
bGwgdGhlIHBlb3BsZSB3aG8gaGF2ZSBjb250cmlidXRlZCB0byB0aGUgcHJvamVjdC4KPiA+ID4K
PiA+ID4gVGhlIHRhcmJhbGwgaXMgYXZhaWxhYmxlIGF0IGh0dHBzOi8vZnRwLmdudS5vcmcvZ251
L2dydWIvZ3J1Yi0yLjE0LnRhci54ego+ID4gPiBhbmQgaXRzIHNpZ25hdHVyZSBhdCBodHRwczov
L2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWItMi4xNC50YXIueHouc2lnCj4gPiA+Cj4gPiA+IFJl
bGVhc2UgaXMgc2lnbmVkIHdpdGggdGhlIGZvbGxvd2luZyBmaW5nZXJwcmludDoKPiA+ID4gICBC
RTVDIDIzMjAgOUFDRCBEQUNFIEIyMEQgIEIwQTIgOEM4MSA4OUYxIDk4OEMgMjE2Ngo+ID4gPgo+
ID4gPiBJdCdzIGFsc28gYXZhaWxhYmxlIGFzIGEgc2lnbmVkIGdydWItMi4xNCB0YWcgaW4gb2Zm
aWNpYWwgZ2l0IHJlcG9zaXRvcnkuCj4gPiA+Cj4gPiA+IElmIHlvdSBkbyBub3QgaGF2ZSB4eiBz
dXBwb3J0IGFsdGVybmF0aXZlbHkgeW91IG1heSBjb25zaWRlciBmaWxlCj4gPiA+IGh0dHBzOi8v
ZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1Yi0yLjE0LnRhci5neiBhbmQgaXRzIHNpZ25hdHVyZSBh
dAo+ID4gPiBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWItMi4xNC50YXIuZ3ouc2ln
Cj4gPiA+Cj4gPiA+IElmIHlvdSB3YW50IGEgYmluYXJ5IHZlcnNpb24gZm9yIFdpbmRvd3MgKGkz
ODYtcGMsIGkzODYtZWZpIGFuZCB4ODZfNjQtZWZpCj4gPiA+IGZsYXZvcnMpIGl0IGlzIGF2YWls
YWJsZSB1bmRlciBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWItMi4xNC1mb3Itd2lu
ZG93cy56aXAKPiA+ID4gYW5kIGl0cyBzaWduYXR1cmUgYXQgaHR0cHM6Ly9mdHAuZ251Lm9yZy9n
bnUvZ3J1Yi9ncnViLTIuMTQtZm9yLXdpbmRvd3MuemlwLnNpZwo+ID4gPgo+ID4gPiBUaGUgR1JV
QiBkb2N1bWVudGF0aW9uIGhhcyBiZWVuIGFsc28gdXBkYXRlZCBhbmQgaXMgYXZhaWxhYmxlIGF0
Cj4gPiA+IGh0dHBzOi8vd3d3LmdudS5vcmcvc29mdHdhcmUvZ3J1Yi9ncnViLWRvY3VtZW50YXRp
b24uaHRtbAo+ID4KPiA+IFVuZm9ydHVuYXRlbHksIGdydWItaW5zdGFsbCBmYWlscyBmb3IgaTM4
Ni1wYyB3aXRoIHRoaXMgdmVyc2lvbi4gVGhpcwo+ID4gaXNzdWUgd2FzIHJlcG9ydGVkIGluIGFu
IGVhcmxpZXIgdGhyZWFkIG9uIHRoaXMgbGlzdC4KPiA+Cj4gPiBzdWRvIGdydWItaW5zdGFsbCAt
LWJvb3QtZGlyZWN0b3J5PS9tbnQvZ2VudG9vIC9kZXYvbG9vcDAKPiA+IEluc3RhbGxpbmcgZm9y
IGkzODYtcGMgcGxhdGZvcm0uCj4gPiBncnViLWluc3RhbGw6IGVycm9yOiBgL3Vzci9saWIvZ3J1
Yi9pMzg2LXBjL2tlcm5lbC5pbWcnIGlzCj4gPiBtaXNjb21waWxlZDogaXRzIHN0YXJ0IGFkZHJl
c3MgaXMgMHg5MDc0IGluc3RlYWQgb2YgMHg5MDAwOiBsZC5nb2xkCj4gPiBidWc/Lgo+Cj4gRGlk
IHlvdSBhY3R1YWxseSBsaW5rIHRoZSBiaW5hcnkgd2l0aCB0aGUgR29sZCBsaW5rZXIgb3IgaXMg
dGhpcyBqdXN0IGEgcmVkIGhlcnJpbmc/CgpObywgdGhlIGJpbmFyeSB3YXMgbGlua2VkIHVzaW5n
IGxkLmJmZCBmcm9tIGJpbnV0aWxzLTIuNDUuMS4gSSBhbSBub3QKdXNpbmcgbGQuZ29sZC4KClRo
aXMgZXJyb3IgaXMgYSByZWdyZXNzaW9uIGludHJvZHVjZWQgd2l0aCBjb21taXQKMWE1NDE3ZjM5
YTBjY2VmY2RkNTQ0MGYyYTY3Zjg0ZDJkMmUyNjk2MCAoY29uZmlndXJlOiBDaGVjayBsaW5rZXIg
Zm9yCi0taW1hZ2UtYmFzZSBzdXBwb3J0KS4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
