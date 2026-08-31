Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78F47C61DFD
	for <grub-devel@archiver.kernel.org>; Mon, 31 Aug 2026 20:19:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x18T4-0006yr-Vu; Mon, 31 Aug 2026 16:18:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1x18T3-0006yj-QU
 for grub-devel@gnu.org; Mon, 31 Aug 2026 16:18:57 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1x18T1-0006z5-MM
 for grub-devel@gnu.org; Mon, 31 Aug 2026 16:18:57 -0400
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id E57D4342151
 for <grub-devel@gnu.org>; Mon, 31 Aug 2026 20:18:51 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6a5e329c0f2so4678275a12.3
 for <grub-devel@gnu.org>; Mon, 31 Aug 2026 13:18:51 -0700 (PDT)
X-Gm-Message-State: AFuF++lNeE1tfTtK4lNN5Ump0Y/f/kWF2G75wOpRHxN8xxnU9GbJIu6Y
 7Hd0FpvxsZ9rs5TLLmual7esG9QSJZwP7nTYcOXO84jqVh40WbBupDdBVS4yTH8IMJOjhBkTKWC
 Vd0ICx9WsXAnmmSRVy3cAEgEzlmhKCQ0=
X-Received: by 2002:a05:6402:21d2:b0:6a5:d8f0:dc12 with SMTP id
 4fb4d7f45d1cf-6a663b13fabmr2158609a12.14.1788207528962; Mon, 31 Aug 2026
 13:18:48 -0700 (PDT)
MIME-Version: 1.0
References: <aWf/kBwduwWenN+7@tomti.i.net-space.pl>
 <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
 <CACF7NTgir_RRzVD7b7dRM0KXq55xCF8651YqxvZ_ASLCuPW_EQ@mail.gmail.com>
In-Reply-To: <CACF7NTgir_RRzVD7b7dRM0KXq55xCF8651YqxvZ_ASLCuPW_EQ@mail.gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 31 Aug 2026 16:18:35 -0400
X-Gmail-Original-Message-ID: <CAJ0EP40n3mneejn9mz0VbLdJauanAh9Ed2+XM6gxVrsuTbh0Ew@mail.gmail.com>
X-Gm-Features: AcwNN1U2lNunyK233I3LSrE8CvBIwg52yvQqpBxie2I6JCCnaVjNCQFNMrgC7dY
Message-ID: <CAJ0EP40n3mneejn9mz0VbLdJauanAh9Ed2+XM6gxVrsuTbh0Ew@mail.gmail.com>
Subject: Re: GRUB 2.14 released
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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

T24gTW9uLCBBdWcgMzEsIDIwMjYgYXQgMjozOOKAr1BNIExlbyBTYW5kb3ZhbCB2aWEgR3J1Yi1k
ZXZlbAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+Cj4KPiBPbiBGcmksIEphbiAxNiwg
MjAyNiBhdCAxOjM24oCvUE0gTWlrZSBHaWxiZXJ0IDxmbG9wcHltQGdlbnRvby5vcmc+IHdyb3Rl
Ogo+Pgo+PiBPbiBXZWQsIEphbiAxNCwgMjAyNiBhdCAzOjQx4oCvUE0gRGFuaWVsIEtpcGVyIHZp
YSBHcnViLWRldmVsCj4+IDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+PiA+Cj4+ID4gSGkg
YWxsLAo+PiA+Cj4+ID4gR1JVQiBtYWludGFpbmVycyBhcmUgcHJvdWQgdG8gYW5ub3VuY2UgR1JV
QiAyLjE0IHRoYXQgaGFzIGJlZW4ganVzdCByZWxlYXNlZC4KPj4gPiBZb3UgY2FuIGZpbmQgbGlz
dCBvZiBuZXcgZmVhdHVyZXMgYW5kIG1ham9yIGZpeGVzIHNpbmNlIHJlbGVhc2UgMi4xMiBpbiB0
aGUKPj4gPiBORVdTIGZpbGUuCj4+ID4KPj4gPiBXZSB3b3VsZCBsaWtlIHRvIHRoYW5rIGFsbCB0
aGUgcGVvcGxlIHdobyBoYXZlIGNvbnRyaWJ1dGVkIHRvIHRoZSBwcm9qZWN0Lgo+PiA+Cj4+ID4g
VGhlIHRhcmJhbGwgaXMgYXZhaWxhYmxlIGF0IGh0dHBzOi8vZnRwLmdudS5vcmcvZ251L2dydWIv
Z3J1Yi0yLjE0LnRhci54ego+PiA+IGFuZCBpdHMgc2lnbmF0dXJlIGF0IGh0dHBzOi8vZnRwLmdu
dS5vcmcvZ251L2dydWIvZ3J1Yi0yLjE0LnRhci54ei5zaWcKPj4gPgo+PiA+IFJlbGVhc2UgaXMg
c2lnbmVkIHdpdGggdGhlIGZvbGxvd2luZyBmaW5nZXJwcmludDoKPj4gPiAgIEJFNUMgMjMyMCA5
QUNEIERBQ0UgQjIwRCAgQjBBMiA4QzgxIDg5RjEgOTg4QyAyMTY2Cj4+ID4KPj4gPiBJdCdzIGFs
c28gYXZhaWxhYmxlIGFzIGEgc2lnbmVkIGdydWItMi4xNCB0YWcgaW4gb2ZmaWNpYWwgZ2l0IHJl
cG9zaXRvcnkuCj4+ID4KPj4gPiBJZiB5b3UgZG8gbm90IGhhdmUgeHogc3VwcG9ydCBhbHRlcm5h
dGl2ZWx5IHlvdSBtYXkgY29uc2lkZXIgZmlsZQo+PiA+IGh0dHBzOi8vZnRwLmdudS5vcmcvZ251
L2dydWIvZ3J1Yi0yLjE0LnRhci5neiBhbmQgaXRzIHNpZ25hdHVyZSBhdAo+PiA+IGh0dHBzOi8v
ZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1Yi0yLjE0LnRhci5nei5zaWcKPj4gPgo+PiA+IElmIHlv
dSB3YW50IGEgYmluYXJ5IHZlcnNpb24gZm9yIFdpbmRvd3MgKGkzODYtcGMsIGkzODYtZWZpIGFu
ZCB4ODZfNjQtZWZpCj4+ID4gZmxhdm9ycykgaXQgaXMgYXZhaWxhYmxlIHVuZGVyIGh0dHBzOi8v
ZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1Yi0yLjE0LWZvci13aW5kb3dzLnppcAo+PiA+IGFuZCBp
dHMgc2lnbmF0dXJlIGF0IGh0dHBzOi8vZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1Yi0yLjE0LWZv
ci13aW5kb3dzLnppcC5zaWcKPj4gPgo+PiA+IFRoZSBHUlVCIGRvY3VtZW50YXRpb24gaGFzIGJl
ZW4gYWxzbyB1cGRhdGVkIGFuZCBpcyBhdmFpbGFibGUgYXQKPj4gPiBodHRwczovL3d3dy5nbnUu
b3JnL3NvZnR3YXJlL2dydWIvZ3J1Yi1kb2N1bWVudGF0aW9uLmh0bWwKPj4KPj4gVW5mb3J0dW5h
dGVseSwgZ3J1Yi1pbnN0YWxsIGZhaWxzIGZvciBpMzg2LXBjIHdpdGggdGhpcyB2ZXJzaW9uLiBU
aGlzCj4+IGlzc3VlIHdhcyByZXBvcnRlZCBpbiBhbiBlYXJsaWVyIHRocmVhZCBvbiB0aGlzIGxp
c3QuCj4KPgo+IE1pa2UsIGlzIHRoaXMgaXNzdWUgYWN0dWFsbHkgZml4ZWQ/Cj4KPiBJZiBwb3Nz
aWJsZSwgY2FuIHlvdSB0ZXN0IGxhdGVzdCBSQyBodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5v
cmcvZ251LWdydWIvZ3J1Yi8tL3JlbGVhc2VzL2dydWItMi4xNi1yYzIKPgo+IFJlcG9ydCBhbnkg
aXNzdWUgb24gdGhlIG5ldyBtYWlsaW5nIGxpc3QgKGdydWItZGV2ZWxAbGlzdHMuZnJlZWRlc2t0
b3Aub3JnKSBvciB0aGUgaXNzdWUgdHJhY2tlciBvbiB0aGUgcmVwb3NpdG9yeSBpdHNlbGYgKGh0
dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9nbnUtZ3J1Yi9ncnViLy0vd29ya19pdGVtcyku
Cj4KClllcyB0aGUgaXNzdWUgd2FzIHJlc29sdmVkIG9uIG1hc3RlciBzZXZlcmFsIHdlZWtzIGFm
dGVyIHRoZSByZWxlYXNlLgpTZWUgdGhlIHBhdGNoIHNlcmllcyBieSBOaWNob2xhcyBWaW5zb24g
PG52aW5zb24yMzRAZ21haWwuY29tPi4KCkkgZGlkbid0IG5vdGljZSBhbiBhbm5vdW5jZW1lbnQg
Zm9yIHRoZSAyLjE2LXJjMiByZWxlYXNlLiBJIGhhdmUKdXBkYXRlZCBteSBub3RpZmljYXRpb24g
c2V0dGluZ3Mgb24gdGhlIEdSVUIgZ2l0bGFiIHNvIGhvcGVmdWxseSBJCndpbGwgZ2V0IG5vdGlm
aWVkIGluIHRoZSBmdXR1cmUuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
