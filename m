Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29447C04FFE
	for <grub-devel@archiver.kernel.org>; Wed,  8 May 2024 16:08:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s4jpa-0006Dg-WB; Wed, 08 May 2024 12:07:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s4jpX-0006DI-TA
 for grub-devel@gnu.org; Wed, 08 May 2024 12:07:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s4jpQ-0001f7-5N
 for grub-devel@gnu.org; Wed, 08 May 2024 12:07:43 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40076 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78540AbkEHQHb (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 May 2024 18:07:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 May 2024 18:07:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v5] efi: Fix stack protector issues
Message-ID: <20240508160730.3b7ycmx2my53g3j7@tomti.i.net-space.pl>
References: <20240427130758.538556-1-development@efficientek.com>
 <CAMj1kXHpr4FPFEU1rAHgkut4FUBYpPqpGab2-XAiqHEHdaqocQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAMj1kXHpr4FPFEU1rAHgkut4FUBYpPqpGab2-XAiqHEHdaqocQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gTW9uLCBBcHIgMjksIDIwMjQgYXQgMDM6MDM6NTBQTSArMDIwMCwgQXJkIEJpZXNoZXV2ZWwg
d3JvdGU6Cj4gT24gU2F0LCAyNyBBcHIgMjAyNCBhdCAxNTowOCwgR2xlbm4gV2FzaGJ1cm4KPiA8
ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKPiA+Cj4gPiBGcm9tOiBBcmQgQmll
c2hldXZlbCA8YXJkYkBrZXJuZWwub3JnPgo+ID4KPiA+IFRoZSAnZ3JvdW5kIHRydXRoJyBzdGFj
ayBwcm90ZWN0b3IgY29va2llIHZhbHVlIGlzIGtlcHQgaW4gYSBnbG9iYWwKPiA+IHZhcmlhYmxl
LCBhbmQgbG9hZGVkIGluIGV2ZXJ5IGZ1bmN0aW9uIHByb2xvZ3VlIGFuZCBlcGlsb2d1ZSB0byBz
dG9yZQo+ID4gaXQgaW50byByZXNwLiBjb21wYXJlIGl0IHdpdGggdGhlIHN0YWNrIHNsb3QgaG9s
ZGluZyB0aGUgY29va2llLgo+ID4KPiA+IElmIHRoZSBjb21wYXJpc29uIGZhaWxzLCB0aGUgcHJv
Z3JhbSBhYm9ydHMsIGFuZCB0aGlzIG1pZ2h0IG9jY3VyCj4gPiBzcHVyaW91c2x5IHdoZW4gdGhl
IGdsb2JhbCB2YXJpYWJsZSBjaGFuZ2VzIHZhbHVlcyBiZXR3ZWVuIHRoZSBlbnRyeSBhbmQKPiA+
IGV4aXQgb2YgYSBmdW5jdGlvbi4gVGhpcyBpbXBsaWVzIHRoYXQgYXNzaWduaW5nIHRoZSBnbG9i
YWwgdmFyaWFibGUgYXQKPiA+IGJvb3Qgc2hvdWxkIG5vdCBpbnZvbHZlIGFueSBpbnN0cnVtZW50
ZWQgZnVuY3Rpb24gY2FsbHMsIHVubGVzcyBzcGVjaWFsCj4gPiBjYXJlIGlzIHRha2VuIHRvIGVu
c3VyZSB0aGF0IHRoZSBsaXZlIGNhbGwgc3RhY2sgaXMgc3luY2hyb25pemVkLCB3aGljaAo+ID4g
aXMgbm9uLXRyaXZpYWwuCj4gPgo+ID4gU28gYXZvaWQgYW55IGZ1bmN0aW9uIGNhbGxzLCBpbmNs
dWRpbmcgZ3J1Yl9tZW1jcHkoKSwgd2hpY2ggaXMKPiA+IHVubmVjZXNzYXJ5IGdpdmVuIHRoYXQg
dGhlIHN0YWNrIGNvb2tpZSBpcyBhbHdheXMgYSBzdWl0YWJseSBhbGlnbmVkCj4gPiB2YXJpYWJs
ZSBvZiB0aGUgbmF0aXZlIHdvcmQgc2l6ZS4KPiA+Cj4gPiBXaGlsZSBhdCBpdCwgbGVhdmUgdGhl
IGxhc3QgYnl0ZSAweDAgdG8gYXZvaWQgaW5hZHZlcnRlbnQgdW5ib3VuZGVkCj4gPiBzdHJpbmdz
IG9uIHRoZSBzdGFjay4KPiA+Cj4gPiBOb3RlIHRoYXQgdGhlIHVzZSBvZiBfX2F0dHJpYnV0ZV9f
KChvcHRpbWl6ZSkpIGlzIGRlc2NyaWJlZCBhcwo+ID4gdW5zdWl0YWJsZSBmb3IgcHJvZHVjdGlv
biB1c2UgaW4gdGhlIEdDQyBkb2N1bWVudGF0aW9uLCBzbyBsZXQncyBkcm9wCj4gPiB0aGlzIGFz
IHdlbGwgbm93IHRoYXQgaXQgaXMgbm8gbG9uZ2VyIG5lZWRlZC4KPiA+Cj4gPiBTaWduZWQtb2Zm
LWJ5OiBBcmQgQmllc2hldXZlbCA8YXJkYkBrZXJuZWwub3JnPgo+ID4gUmV2aWV3ZWQtYnk6IEds
ZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+CgpJIHRoaW5rIHRoaXMg
UkIgZG9lcyBub3QgbWFrZSBhIGxvdCBvZiBzZW5zIGlmIHdlIGhhdmUgeW91ciBTT0IgYmVsb3cu
Ckkgd2lsbCBkcm9wIHRoZSBSQi4KCj4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8
ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+Cj4gVGhhbmtzIGZvciB0YWtpbmcgY2FyZSBv
ZiB0aGlzLgoKWWVhaCwgdGhhbmtzIGEgbG90IEdsZW5uIQoKPiBJJ2QgYWNrIGl0IGJ1dCB0aGF0
IHdvdWxkIG1ha2UgdGhlIHNpZ25vZmYgY2hhaW4gbG9vayBldmVuIHdlaXJkZXIgOi0pCgo6LSkK
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
