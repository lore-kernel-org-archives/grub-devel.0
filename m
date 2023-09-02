Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02205C83F2C
	for <grub-devel@archiver.kernel.org>; Sat,  2 Sep 2023 18:46:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qcVdC-0006Cu-3X; Sat, 02 Sep 2023 14:46:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVd6-0006CS-4T
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:45:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVd3-0007VQ-3z
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:45:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49998 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2194684AbjIBSpk (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 2 Sep 2023 20:45:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 2 Sep 2023 20:45:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH] efi: Change grub_efi_boolean_t from char to enum
Message-ID: <20230902184534.bjtyuaqk2awnahvt@tomti.i.net-space.pl>
References: <20230814213840.1943084-1-development@efficientek.com>
 <20230831180537.f6y5hywifzcxcdhq@tomti.i.net-space.pl>
 <20230831235842.056c464c@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230831235842.056c464c@crass-HP-ZBook-15-G2>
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

T24gVGh1LCBBdWcgMzEsIDIwMjMgYXQgMTE6NTg6NDJQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gVGh1LCAzMSBBdWcgMjAyMyAyMDowNTozNyArMDIwMAo+IERhbmllbCBLaXBl
ciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiA+IE9uIE1vbiwgQXVnIDE0LCAyMDIz
IGF0IDA0OjM4OjQwUE0gLTA1MDAsIEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gPiBUaGlzIGFs
bG93cyB1c2luZyBHUlVCX0VGSV9UUlVFIGFuZCBHUlVCX0VGSV9GQUxTRSB3aXRoIHByb3BlciB0
eXBlIGFuZAo+ID4gPiB2YWx1ZSBjaGVja2luZy4gVGhlIFVFRkkgMi4xMCBzcGVjaWZpY2F0aW9u
LCBpbiBzZWN0aW9uIDIuMy4xLCB0YWJsZSAyLjMsCj4gPiA+IHNheXMgdGhlIHNpemUgb2YgdGhl
IGJvb2xlYW4gaXMgMSBieXRlIGFuZCBtYXkgb25seSBjb250YWluIHRoZSB2YWx1ZXMgMCBvcgo+
ID4gPiAxLiBJbiBvcmRlciB0byBoYXZlIHRoZSBlbnVtIGJlIDEtYnl0ZSBpbiBzaXplIGluc3Rl
YWQgb2YgdGhlIGRlZmF1bHQKPiA+ID4gaW50LXNpemVkLCBhZGQgdGhlIHBhY2tlZCBhdHRyaWJ1
dGUgdG8gdGhlIGVudW0uCj4gPgo+ID4gSG1tbS4uLiBDb3VsZCB5b3UgcG9pbnQgb3V0IHVzIGFu
IG9mZmljaWFsIGRvYyBzYXlpbmcgInBhY2tlZCIgYXR0cmlidXRlCj4gPiBkb2VzIHRoYXQ/Cj4K
PiBUaGlzIGhhcyBiZWVuIGFyb3VuZCBzaW5jZSBhdCBsZWFzdCBnY2MgMy4zLCBidXQgdGhpcyBp
cyBsaW5rIGZvciBhCj4gbW9yZSBjdXJyZW50IGdjY1sxXSAoc2VhcmNoIGZvciAicGFja2VkIiku
CgpEb2VzIGl0IHdvcmsgb24gY2xhbmc/IEksIGFzIFZhbGRpbWlyLCBhbSBhZnJhaWQgd2UgYXJl
IGVudGVyaW5nIGludG8Kc2hha2V5IGdyb3VuZHMuLi4KCj4gPiBBbmQgSSBob3BlIHlvdSB0ZXN0
ZWQgdGhhdCBjaGFuZ2UgYmVjYXVzZSB3ZSB1c2UgZ3J1Yl9lZmlfYm9vbGVhbl90IHR5cGUKPiA+
IHF1aXRlIG9mdGVuLi4uCj4KPiBJJ3ZlIGJlZW4gdXNpbmcgdGhpcyBjaGFuZ2UgZm9yIGEgY291
cGxlIG1vbnRocyBub3cgd2l0aCBubyBpc3N1ZXMuCj4gQWxzbywgbm8gdGVzdHMgYXJlIGZhaWxp
bmcgYmVjYXVzZSBvZiB0aGlzIGNoYW5nZSwgYWx0aG91Z2ggdGhpcyBtaWdodAo+IG5vdCBiZSBh
IGdyZWF0IHJlY29tbWVuZGF0aW9uLiBJIHdhbnQgdG8gZG8gc29tZSBtb3JlIHRlc3RpbmcsIGp1
c3QgdG8KPiBiZSBzdXJlLgo+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxk
ZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgaW5jbHVkZS9ncnVi
L2VmaS9hcGkuaCB8IDggKysrKysrKy0KPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKPiA+ID4KPiA+ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCj4gPiA+IGluZGV4IDU5MzRkYjFj
OTkyYi4uYmU3YzEyOGRmYjQyIDEwMDY0NAo+ID4gPiAtLS0gYS9pbmNsdWRlL2dydWIvZWZpL2Fw
aS5oCj4gPiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKPiA+ID4gQEAgLTU1Miw3ICs1
NTIsMTMgQEAgZW51bSBncnViX2VmaV9yZXNldF90eXBlCj4gPiA+ICB0eXBlZGVmIGVudW0gZ3J1
Yl9lZmlfcmVzZXRfdHlwZSBncnViX2VmaV9yZXNldF90eXBlX3Q7Cj4gPiA+Cj4gPiA+ICAvKiBU
eXBlcy4gICovCj4gPiA+IC10eXBlZGVmIGNoYXIgZ3J1Yl9lZmlfYm9vbGVhbl90Owo+ID4gPiAr
ZW51bSBHUlVCX1BBQ0tFRCBncnViX2VmaV9ib29sZWFuCj4gPiA+ICsgIHsKPiA+ID4gKyAgICBH
UlVCX0VGSV9GQUxTRSwKPiA+Cj4gPiBJIHdvdWxkIGV4cGxpY2l0bHkgZG8KPiA+Cj4gPiAgIEdS
VUJfRUZJX0ZBTFNFID0gMCwKPgo+IEdvb2QgaWRlYS4KPgo+ID4KPiA+ID4gKyAgICBHUlVCX0VG
SV9UUlVFCj4gPiA+ICsgIH07Cj4gPgo+ID4gSSB3b3VsZCBtb3ZlIEdSVUJfUEFDS0VEIGhlcmUg
dG8gYmUgaW5saW5lIHdpdGggaXRzIG90aGVyIHVzZXMuCj4KPiBUaGUgZm9sbG93aW5nIGZyb20g
dGhlIEdDQyBtYW51YWwgaGFzIG1lIHF1ZXN0aW9uaW5nIHdoeSB3ZSBkbyB0aGlzOgo+ICJZb3Ug
Y2FuIGFsc28gcGxhY2UgW2F0dHJpYnV0ZXNdIGp1c3QgcGFzdCB0aGUgY2xvc2luZyBjdXJseSBi
cmFjZSBvZgo+IHRoZSBkZWZpbml0aW9uLCBidXQgdGhpcyBpcyBsZXNzIHByZWZlcnJlZCBiZWNh
dXNlIGxvZ2ljYWxseSB0aGUgdHlwZQo+IHNob3VsZCBiZSBmdWxseSBkZWZpbmVkIGF0IHRoZSBj
bG9zaW5nIGJyYWNlLiJbMl0gSSdsbCBjaGFuZ2UgdGhpcyBpbgo+IHRoZSBuZXh0IGl0ZXJhdGlv
biBmb3IgY29uc2lzdGVuY3ksIGJ1dCBwZXJoYXBzIHdlIHNob3VsZCByZWNvbnNpZGVyCj4gdGhl
IHBvbGljeT8KCkkgYW0gT0sgd2l0aCBkb2luZyB0aGlzIGNsZWFudXAgYnV0IGFmdGVyIHRoZSBy
ZWxlYXNlLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
