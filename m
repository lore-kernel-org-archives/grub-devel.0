Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DCF29C98300
	for <grub-devel@archiver.kernel.org>; Fri, 16 Jan 2026 19:52:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgprJ-0001cr-6D; Fri, 16 Jan 2026 14:51:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vgpql-0000is-Rz
 for grub-devel@gnu.org; Fri, 16 Jan 2026 14:51:23 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vgpqj-0001OT-6p
 for grub-devel@gnu.org; Fri, 16 Jan 2026 14:51:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=WerQieeDNrkXTLA76AEBqjHeZuW5GkHaKQVRacEclOM=; t=1768593073;
 x=1769197873; b=Qswin/39d1awBociGc8tlq3X6jxqDz0PCJOpQSHhS1GaXaF28S/8+fCDXP0l6
 SeFEM9i7Hi9gPQoZ4boXyo6GWwdJ3YI/a5D8E4GEFaz5ssg3tz0hYm8t22dL5NFW/eGB9Z6VCmblG
 dMdv9YBtGpuhh2RknR3taPXbZfR5WoJV3wq++JO09HXxLWOuIZWMYNNUr5EVmW2664uqLb4l2pMTn
 0RNrN9KZKlcHqt/TbjZk7EFGxTtmya4drDtQjY5HlbNfb4OwFEGWTKx+0MYttuHIO48iH9QkfdSia
 084HiCxZbvxTG0N1+37njdHthGs88FHUQ3qW4piyM0j1fMuf5Q==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vgpqc-0000000033C-2n6A; Fri, 16 Jan 2026 20:51:06 +0100
Received: from p5dc55f29.dip0.t-ipconnect.de ([93.197.95.41]
 helo=[192.168.178.61]) by inpost2.zedat.fu-berlin.de (Exim 4.99)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1vgpqc-00000000yxi-1txw; Fri, 16 Jan 2026 20:51:06 +0100
Message-ID: <deed97a974e6b96b10cea64edbe593b78f23d198.camel@physik.fu-berlin.de>
Subject: Re: GRUB 2.14 released
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alexander.burmashev@oracle.com, 
 phcoder@gmail.com
Date: Fri, 16 Jan 2026 20:51:04 +0100
In-Reply-To: <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
References: <aWf/kBwduwWenN+7@tomti.i.net-space.pl>
 <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
User-Agent: Evolution 3.58.2 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 93.197.95.41
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SGkgTWlrZSwKCk9uIEZyaSwgMjAyNi0wMS0xNiBhdCAxNDozNSAtMDUwMCwgTWlrZSBHaWxiZXJ0
IHdyb3RlOgo+IE9uIFdlZCwgSmFuIDE0LCAyMDI2IGF0IDM6NDHigK9QTSBEYW5pZWwgS2lwZXIg
dmlhIEdydWItZGV2ZWwKPiA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPiA+IAo+ID4gSGkg
YWxsLAo+ID4gCj4gPiBHUlVCIG1haW50YWluZXJzIGFyZSBwcm91ZCB0byBhbm5vdW5jZSBHUlVC
IDIuMTQgdGhhdCBoYXMgYmVlbiBqdXN0IHJlbGVhc2VkLgo+ID4gWW91IGNhbiBmaW5kIGxpc3Qg
b2YgbmV3IGZlYXR1cmVzIGFuZCBtYWpvciBmaXhlcyBzaW5jZSByZWxlYXNlIDIuMTIgaW4gdGhl
Cj4gPiBORVdTIGZpbGUuCj4gPiAKPiA+IFdlIHdvdWxkIGxpa2UgdG8gdGhhbmsgYWxsIHRoZSBw
ZW9wbGUgd2hvIGhhdmUgY29udHJpYnV0ZWQgdG8gdGhlIHByb2plY3QuCj4gPiAKPiA+IFRoZSB0
YXJiYWxsIGlzIGF2YWlsYWJsZSBhdCBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWIt
Mi4xNC50YXIueHoKPiA+IGFuZCBpdHMgc2lnbmF0dXJlIGF0IGh0dHBzOi8vZnRwLmdudS5vcmcv
Z251L2dydWIvZ3J1Yi0yLjE0LnRhci54ei5zaWcKPiA+IAo+ID4gUmVsZWFzZSBpcyBzaWduZWQg
d2l0aCB0aGUgZm9sbG93aW5nIGZpbmdlcnByaW50Ogo+ID4gICBCRTVDIDIzMjAgOUFDRCBEQUNF
IEIyMEQgIEIwQTIgOEM4MSA4OUYxIDk4OEMgMjE2Ngo+ID4gCj4gPiBJdCdzIGFsc28gYXZhaWxh
YmxlIGFzIGEgc2lnbmVkIGdydWItMi4xNCB0YWcgaW4gb2ZmaWNpYWwgZ2l0IHJlcG9zaXRvcnku
Cj4gPiAKPiA+IElmIHlvdSBkbyBub3QgaGF2ZSB4eiBzdXBwb3J0IGFsdGVybmF0aXZlbHkgeW91
IG1heSBjb25zaWRlciBmaWxlCj4gPiBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWIt
Mi4xNC50YXIuZ3ogYW5kIGl0cyBzaWduYXR1cmUgYXQKPiA+IGh0dHBzOi8vZnRwLmdudS5vcmcv
Z251L2dydWIvZ3J1Yi0yLjE0LnRhci5nei5zaWcKPiA+IAo+ID4gSWYgeW91IHdhbnQgYSBiaW5h
cnkgdmVyc2lvbiBmb3IgV2luZG93cyAoaTM4Ni1wYywgaTM4Ni1lZmkgYW5kIHg4Nl82NC1lZmkK
PiA+IGZsYXZvcnMpIGl0IGlzIGF2YWlsYWJsZSB1bmRlciBodHRwczovL2Z0cC5nbnUub3JnL2du
dS9ncnViL2dydWItMi4xNC1mb3Itd2luZG93cy56aXAKPiA+IGFuZCBpdHMgc2lnbmF0dXJlIGF0
IGh0dHBzOi8vZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1Yi0yLjE0LWZvci13aW5kb3dzLnppcC5z
aWcKPiA+IAo+ID4gVGhlIEdSVUIgZG9jdW1lbnRhdGlvbiBoYXMgYmVlbiBhbHNvIHVwZGF0ZWQg
YW5kIGlzIGF2YWlsYWJsZSBhdAo+ID4gaHR0cHM6Ly93d3cuZ251Lm9yZy9zb2Z0d2FyZS9ncnVi
L2dydWItZG9jdW1lbnRhdGlvbi5odG1sCj4gCj4gVW5mb3J0dW5hdGVseSwgZ3J1Yi1pbnN0YWxs
IGZhaWxzIGZvciBpMzg2LXBjIHdpdGggdGhpcyB2ZXJzaW9uLiBUaGlzCj4gaXNzdWUgd2FzIHJl
cG9ydGVkIGluIGFuIGVhcmxpZXIgdGhyZWFkIG9uIHRoaXMgbGlzdC4KPiAKPiBzdWRvIGdydWIt
aW5zdGFsbCAtLWJvb3QtZGlyZWN0b3J5PS9tbnQvZ2VudG9vIC9kZXYvbG9vcDAKPiBJbnN0YWxs
aW5nIGZvciBpMzg2LXBjIHBsYXRmb3JtLgo+IGdydWItaW5zdGFsbDogZXJyb3I6IGAvdXNyL2xp
Yi9ncnViL2kzODYtcGMva2VybmVsLmltZycgaXMKPiBtaXNjb21waWxlZDogaXRzIHN0YXJ0IGFk
ZHJlc3MgaXMgMHg5MDc0IGluc3RlYWQgb2YgMHg5MDAwOiBsZC5nb2xkCj4gYnVnPy4KCkRpZCB5
b3UgYWN0dWFsbHkgbGluayB0aGUgYmluYXJ5IHdpdGggdGhlIEdvbGQgbGlua2VyIG9yIGlzIHRo
aXMganVzdCBhIHJlZCBoZXJyaW5nPwoKQWRyaWFuCgotLSAKIC4nJ2AuICBKb2huIFBhdWwgQWRy
aWFuIEdsYXViaXR6CjogOicgOiAgRGViaWFuIERldmVsb3BlcgpgLiBgJyAgIFBoeXNpY2lzdAog
IGAtICAgIEdQRzogNjJGRiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAwMDA2IDc0MjYgM0IzNyBGNUI1
IEY5MTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
