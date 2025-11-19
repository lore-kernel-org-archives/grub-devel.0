Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFD85CF58F1
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 20:44:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLp2F-00069q-0D; Wed, 19 Nov 2025 15:44:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLp2D-00068e-18
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:44:13 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLp2A-00008s-Ps
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:44:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38572 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2229399AblKSUoI (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Nov 2025 21:44:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Nov 2025 21:44:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Leo Sandoval <lsandova@redhat.com>
Subject: Re: [PATCH 0/2] Revert imprudent test changes
Message-ID: <20251119204407.ny5yyy4x4osmnu4s@tomti.i.net-space.pl>
References: <cover.1763574369.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1763574369.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 TVD_PH_BODY_ACCOUNTS_PRE=0.001 autolearn=ham autolearn_force=no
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

T24gV2VkLCBOb3YgMTksIDIwMjUgYXQgMDE6MTE6MzNQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIHR3byBjb21taXQgcmV2ZXJ0ZWQgaW4gdGhpcyBzZXJpZXMgZGVncmFkZSB0
aGUgR1JVQiB0ZXN0cyBhbmQgbXVzdCBiZQo+IHJldmVydGVkLiBUaGUgZ29hbCBvZiBhbnkgdGVz
dGluZyBzeXN0ZW0gZm9yIGEgcHJvamVjdCBzaG91bGQgYmUgdG8gZmluZAo+IGJ1Z3MuIFRoYXQg
Z29hbCBpcyBub3Qgc2VydmVkIGJ5IHJlZHVjaW5nIHRlc3QgY292ZXJhZ2UsIHdoaWNoIGlzIHdo
YXQKPiBib3RoIG9mIHRob3NlIGNvbW1pdHMgZGlkLiBKdXN0IGJlY2F1c2Ugc29tZSAoaW5mbHVl
bnRpYWwpIHVzZXJzIGhhdmUgYQo+IGRpZmZlcmVudCBvYmplY3RpdmUsIHN1Y2ggYXMgbWFraW5n
IHRoZSB0ZXN0IGhhcm5lc3Mgbm90IGVycm9yIHNvIHRoZXkKPiBjYW4gY2hlY2sgdGhlICJHUlVC
IHRlc3RzIHBhc3MiIGJveCBhZnRlciBidWlsZGluZywgZG9lcyBub3QgbWVhbiB0aGF0Cj4gR1JV
QiBzaG91bGQgb3ZlcnJpZGUgdGhlIHRlc3RpbmcgZ29hbCBvZiB0aGUgcHJvamVjdC4gSXQgc2hv
dWxkIGJlIGZhaXJseQo+IG9idmlvdXMgd2hlbiByZWFkaW5nIHRoZSByZXN1bHRzIG9mIHRoZSB0
ZXN0cyB0aGF0IHRoZXJlIHdlcmUgaXNzdWVzIGluCj4gcnVubmluZyBzb21lIHRlc3RzIGFuZCB3
aHkgdGhlIGlzc3VlIG9jY3VycmVkLiBUaGUgc29sdXRpb24gdG8gdGhpcyBpcwo+IG5vdCB0byBw
cmV0ZW5kIHRoZXJlIHdhcyBubyBpc3N1ZSwgYW5kIHRoZSB0ZXN0aW5nIHN5c3RlbSBzaG91bGQg
bm90IGhlbHAKPiB0aGUgdXNlciBpbiBwcmV0ZW5kaW5nIHRoZXJlIHdhcyBubyBpc3N1ZSAobm8g
bWF0dGVyIGhvdyBtdWNoIHRoZSB1c2VyCj4gd291bGQgbGlrZSBpdCkuIFRoZXNlIHR3byByZXZl
cnRlZCBjb21taXRzIGRvIGp1c3QgdGhhdCwgYW1vbmcgb3RoZXIgaXNzdWVzLgo+IE9mIGNvdXJz
ZSwgaWYgdGhlIHRlc3QgcmVxdWlyZW1lbnRzIGFyZSBzbyBvbmVyb3VzIHRoYXQgbm8gb25lIHJ1
bnMgdGhlCj4gdGVzdHMsIHRoYXQncyBhbHNvIGFuIGlzc3VlLCBhbmQgcGF0Y2hlcyBhcmUgd2Vs
Y29tZSB0byBpbXByb3ZlIHRoaXMuCj4gSG93ZXZlciwgZHVlIHRvIHRoZSBuYXR1cmUgb2YgdGhl
IEdSVUIgcHJvamVjdCBhbmQgdGh1cyB0aGUga2luZCBvZiB0ZXN0aW5nCj4gaXQgbmVlZHMsIEdS
VUIgd2lsbCBhbHdheXMgcmVxdWlyZSBhIGNvbXBsZXggdGVzdGluZyBlbnZpcm9ubWVudC4gQW5k
Cj4gdGVzdCBjb3ZlcmFnZSBzaG91bGQgbm90IGJlIHNhY3JpZmljZWQgdG8gc2ltcGxpZnkgdGhp
cyBlbnZpcm9ubWVudC4KPgo+IEkgd291bGQgYWxzbyBsaWtlIHRvIGFkZCB0aGF0IHRoZXJlIGlz
IGEgaGlzdG9yeSBvZiBjZXJ0YWluIGxhcmdlIGRpc3Ryb3MKPiBzdWJtaXR0aW5nIHBhdGNoZXMg
dGhhdCBhcmUgaW4gdGhlIChwZXJjaWV2ZWQpIGludGVyZXN0cyBvZiB0aG9zZSBkaXN0cm9zCj4g
YW5kIG5vdCBpbiB0aGUgaW50ZXJlc3RzIG9mIHRoZSBHUlVCIHByb2plY3Qgb3IgY29tbXVuaXR5
IGFzIGEgd2hvbGUuCj4gSW4gbXkgZXN0aW1hdGlvbiwgbW9zdGx5IHRoaXMgaGFzIGJlZW4gZHVl
IHRvIGlnbm9yYW5jZSBhcyBvcHBvc2VkIHRvIGludGVudC4KPiBSZWdhcmRsZXNzLCBJIGhvcGUg
aW4gdGhlIGZ1dHVyZSwgcGVvcGxlIHdvcmtpbmcgZm9yIHRoZXNlIGRpc3Ryb3MgY2FuIHRha2UK
PiBvZmYgdGhlaXIgZGlzdHJvIGhhdCBhbmQgcHV0IG9uIGEgR1JVQiBoYXQgYmVmb3JlIHNlbmRp
bmcgcGF0Y2hlcy4gRGlzdHJvcwo+IGNvbnRyaWJ1dGUgYSBsb3Qgb2YgdmFsdWVhYmxlIHdvcmsg
dG8gR1JVQiBhbmQgSSB3b3VsZCBsaWtlIHRvIGNvbnRpbnVlIHRvCj4gc2VlIGhpZ2gtcXVhbGl0
eSBwYXRjaGVzIHRoYXQgYXJlIGluIHRoZSBpbnRlcmVzdCBvZiB0aGUgcHJvamVjdCBhcyBhIHdo
b2xlLgo+Cj4gR2xlbm4KPgo+IEdsZW5uIFdhc2hidXJuICgyKToKPiAgIFJldmVydCAidGVzdHM6
IFNraXAgdGVzdHMgaWYgcmVxdWlyZWQgdG9vbHMgYXJlIG5vdCBhdmFpbGFibGUiCj4gICBSZXZl
cnQgInRlc3RzOiBSZW1vdmUgLXcgcGFyYW0gZnJvbSBta2ZzLmhmc3BsdXMgY29tbWFuZCIKClRh
a2luZyBpbnRvIGFjY291bnQgdGhlIGNvdmVyIGxldHRlciBhbmQgdXBkYXRlZCBHUlVCIERldmVs
b3BlcnMgTWFudWFsCkkgdGhpbmsgdGhlc2UgdHdvIHBhdGNoZXMgaGF2ZSB0byBiZSByZXZlcnRl
ZC4KClNvLCBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
