Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2C7F4C52D7B
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 14:26:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sdsTT-0007z1-DM; Tue, 13 Aug 2024 10:26:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sdsTQ-0007yZ-JF
 for grub-devel@gnu.org; Tue, 13 Aug 2024 10:26:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sdsTO-0005QU-IT
 for grub-devel@gnu.org; Tue, 13 Aug 2024 10:26:08 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57384 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2209913AbkHMO0C (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Aug 2024 16:26:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Aug 2024 16:26:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Arjun <arjunbarrett@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix integer overflow in badram_iter
Message-ID: <20240813142601.ecbej3mfqaihrizb@tomti.i.net-space.pl>
References: <CAHTbo8Fx9vKogE72bxGUEsO5=fOLSn49GiH+dAzteiCjQojuzQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAHTbo8Fx9vKogE72bxGUEsO5=fOLSn49GiH+dAzteiCjQojuzQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCBKdWwgMjksIDIwMjQgYXQgMDk6MDc6NDhQTSAtMDcwMCwgQXJqdW4gd3JvdGU6Cj4g
Rml4ZXMgc3VwcG9ydCBmb3IgNjQtYml0IGJhZHJhbSBlbnRyaWVzLiBQcmV2aW91c2x5LCB3aGVu
ZXZlciB0aGUgc3RhcnQgYWRkcmVzcwo+IG9mIGFuIG1tYXAgcmVnaW9uIGV4Y2VlZGVkIHRoZSBt
YXhpbXVtIGFkZHJlc3MgYXR0YWluYWJsZSB2aWEgYW4gYWRkcixtYXNrIHBhaXIsCj4gR1JVQiB3
b3VsZCBlcnJvbmVvdXNseSBhdHRlbXB0IHRvIGJpbmFyeS1zZWFyY2ggdXAgdG8gdGhlIGludGVn
ZXIgbGltaXQgZm9yIGFuCj4gdW5zaWduZWQgNjQtYml0IGludGVnZXIgaW4gc2VhcmNoIG9mIHRo
ZSAic3RhcnQiIG9mIGl0cyBpdGVyYXRvciBvdmVyIGJhZHJhbQo+IGxvY2F0aW9ucyBpbiB0aGUg
Y3VycmVudCByYW5nZS4KPgo+IE9uIGl0cyBvd24gdGhpcyB3b3VsZG4ndCBiZSBhbiBpc3N1ZSwg
YXMgdGhlIGl0ZXJhdG9yIHNob3VsZCBiZSBlbXB0eSBhbnl3YXkgaW4KPiB0aGlzIGNhc2UuIEhv
d2V2ZXIsIHRoZSBiaW5hcnkgc2VhcmNoIGNvZGUgZGlyZWN0bHkgYWRkcyB0d28gNjQtYml0IHVu
c2lnbmVkCj4gaW50ZWdlcnMgYXMgYW4gaW50ZXJtZWRpYXRlIHN0ZXAsIGNhdXNpbmcgYW4gaW50
ZWdlciBvdmVyZmxvdyBhbmQgYSBzdWJzZXF1ZW50Cj4gaW5maW5pdGUgbG9vcC4KPgo+IFRoaXMg
cGF0Y2ggZml4ZXMgdGhpcyBiZWhhdmlvciB3aXRoIHR3byBjaGFuZ2VzOgo+ICAgMS4gV2Ugc2V0
IHRoZSBpbml0aWFsIHVwcGVyIGJvdW5kIG9mIHRoZSBiaW5hcnkgc2VhcmNoIHRvIHRoZSBhY3R1
YWwgbWF4aW11bQo+ICAgICAgcG9zc2libGUgaW5kZXggZm9yIHRoZSBpdGVyYXRvciB0byBzdGFy
dCBhdCAoaS5lLiAoMSA8PCB2YXIpIC0gMSksIHJhdGhlcgo+ICAgICAgdGhhbiB0aGUgNjQtYml0
IHVuc2lnbmVkIGludGVnZXIgbGltaXQuCj4gICAyLiBXZSBhdm9pZCBhbnkgaW50ZWdlciBvdmVy
Zmxvd3MgaW4gdGhlIGJpbmFyeSBzZWFyY2ggYnkgYWRkaW5nIHRoZSBoaWdoIGFuZAo+ICAgICAg
bG93IG9wZXJhbmRzIG1vcmUgY2FyZWZ1bGx5Lgo+Cj4gVGhlIHVzZXItZmFjaW5nIGVmZmVjdCBv
ZiB0aGlzIGlzIHRoYXQgNjQtYml0IGJhZHJhbSBlbnRyaWVzIG5vIGxvbmdlciBjYXVzZQo+IEdS
VUIgdG8gaGFuZyBpbmRlZmluaXRlbHkuIFRoaXMgY2hhbmdlIGhhcyBiZWVuIHRlc3RlZCBhbmQg
dmVyaWZpZWQgd29ya2luZyBvbgo+IHg4Nl82NCBFRkkuCgpNaXNzaW5nIFNpZ25lZC1vZmYtYnk6
IC4uLgoKPiAtLS0KPiBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCA1ICsrKy0tCj4gMSBmaWxlIGNo
YW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbW1hcC9tbWFwLmMgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiBpbmRleCBjOGM4
MzEyYzUuLmNlMDJkOGU2NiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiAr
KysgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiBAQCAtMzk2LDEzICszOTYsMTQgQEAgYmFkcmFt
X2l0ZXIgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBzaXplLAo+ICAgZWxzZQo+
ICAgICB7Cj4gICAgICAgbG93ID0gMDsKPiAtICAgICAgaGlnaCA9IH4wVUxMOwo+ICsgICAgICBo
aWdoID0gdmFyIDwgNjQgPyAoMVVMTCA8PCB2YXIpIC0gMVVMTCA6IH4wVUxMOwoKSW5zdGVhZCBv
ZiBVTEwgeW91IHNob3VsZCB1c2UgZ3J1Yl91aW50NjRfdCBjYXN0LgoKPiAgICAgICAvKiBGaW5k
IHN0YXJ0aW5nIHZhbHVlLiBLZWVwIGxvdyBhbmQgaGlnaCBzdWNoIHRoYXQKPiAgICAgICAgIGZp
bGxfbWFzayAobG93KSA8IGFkZHIgYW5kIGZpbGxfbWFzayAoaGlnaCkgPj0gYWRkcjsKPiAgICAg
ICAqLwo+ICAgICAgIHdoaWxlIChoaWdoIC0gbG93ID4gMSkKPiAgICAgICAgewo+IC0gICAgICAg
ICBjdXIgPSAobG93ICsgaGlnaCkgLyAyOwo+ICsgICAgICAgICBjdXIgPSBsb3cgLyAyICsgaGln
aCAvIDIgKyAobG93ICYgaGlnaCAmIDFVTEwpOwoKRGl0dG8uLi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
