Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F9E5D711D5
	for <grub-devel@archiver.kernel.org>; Mon, 22 Dec 2025 09:36:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXcKv-0003uu-N4; Mon, 22 Dec 2025 04:36:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vXcKu-0003uW-8D
 for grub-devel@gnu.org; Mon, 22 Dec 2025 04:36:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vXcKs-0005Yc-Kk
 for grub-devel@gnu.org; Mon, 22 Dec 2025 04:36:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55444 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2283456AblLVJgI (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 22 Dec 2025 10:36:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 22 Dec 2025 10:36:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH] appendedsig: Fix grub-mkimage with an unaligned appended
 signature size
Message-ID: <20251222093607.hoexgsf5cxzesggm@tomti.i.net-space.pl>
References: <20251203143036.30898-1-sudhakar@linux.ibm.com>
 <20251220134738.hs4bzvjtri7byio7@tomti.i.net-space.pl>
 <5301F063-3223-4AA9-878B-B63F7FE1DB20@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5301F063-3223-4AA9-878B-B63F7FE1DB20@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gU2F0LCBEZWMgMjAsIDIwMjUgYXQgMTA6NDA6MzVQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMjAgRGVjIDIwMjUsIGF0IDc6MTfigK9QTSwgRGFuaWVsIEtpcGVy
IDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+IE9uIFdlZCwgRGVjIDAzLCAyMDI1IGF0
IDA4OjAwOjM2UE0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiA+PiBUaGUgZ3J1
Yi1ta2ltYWdlIGRvZXMgbm90IGFkZCB6ZXJvIHBhZGRpbmcgd2hlbiBjcmVhdGluZyBjb3JlLmVs
ZiB3aXRoIGFuCj4gPj4gYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUgdGhhdCBpcyBub3QgYWxpZ25l
ZCB0byBhIG11bHRpcGxlIG9mIDQgYnl0ZXMuCj4gPj4gRmlybXdhcmUgaXMgdW5hYmxlIHRvIHJl
YWQgdGhlIG1hZ2ljIHN0cmluZyAifk1vZHVsZSBzaWduYXR1cmUgYXBwZW5kZWR+Igo+ID4+IGZy
b20gY29yZS5lbGYuCj4gPj4KPiA+PiBUbyBmaXggdGhpcywgcm91bmQgYW4gYXBwZW5kZWQgc2ln
bmF0dXJlIHNpemUgKyBhcHBlbmRlZCBzaWduYXR1cmUgRUxGIG5vdGUKPiA+PiBzaXplIHVwIHRv
IHRoZSBuZWFyZXN0IG11bHRpcGxlIG9mIGEgNC1ieXRlIGFsaWdubWVudCBhbmQgdHJ1bmNhdGUg
aXQgdG8gdGhlCj4gPj4gYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUuCj4gPj4KPiA+PiBFeGFtcGxl
Ogo+ID4+IGdydWItbWtpbWFnZSAtTyBwb3dlcnBjLWllZWUxMjc1IC1vIGNvcmUuZWxmIC1kIGdy
dWItY29yZSAtcCAvZ3J1YjIgLXggXAo+ID4+ICBrZXJuZWwuZGVyIC0tYXBwZW5kZWQtc2lnbmF0
dXJlLXNpemUgNDkwIC4uLgo+ID4+Cj4gPj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVz
YW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4+IC0tLQo+ID4+IHV0aWwvZ3J1Yi1ta2lt
YWdleHguYyB8IDggKysrKysrKy0KPiA+PiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCj4gPj4KPiA+PiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1raW1hZ2V4
eC5jIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCj4gPj4gaW5kZXggN2ZlMmUzNWU2Li4wN2E4MGEz
NmQgMTAwNjQ0Cj4gPj4gLS0tIGEvdXRpbC9ncnViLW1raW1hZ2V4eC5jCj4gPj4gKysrIGIvdXRp
bC9ncnViLW1raW1hZ2V4eC5jCj4gPj4gQEAgLTI0OCw3ICsyNDgsMTMgQEAgU1VGRklYIChncnVi
X21raW1hZ2VfZ2VuZXJhdGVfZWxmKSAoY29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90
YXJnZXRfZGVzYwo+ID4+ICAgaWYgKGFwcHNpZ19zaXplKQo+ID4+ICAgICB7Cj4gPj4gICAgICAg
cGhudW0rKzsKPiA+PiAtICAgICAgZm9vdGVyX3NpemUgKz0gQUxJR05fVVAgKHNpemVvZiAoc3Ry
dWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUpLCA0KTsKPiA+PiArICAgICAgLyoKPiA+
PiArICAgICAgICogUm91bmRzIGEgYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUgKyBhcHBlbmRlZCBz
aWduYXR1cmUgbm90ZSBzaXplIHVwIHRvCj4gPj4gKyAgICAgICAqIHRoZSBuZWFyZXN0IG11bHRp
cGxlIG9mIGEgNC1ieXRlIGFsaWdubWVudC4KPiA+PiArICAgICAgICovCj4gPj4gKyAgICAgIGZv
b3Rlcl9zaXplICs9IEFMSUdOX1VQIChzaXplb2YgKHN0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25h
dHVyZV9ub3RlKSArIGFwcHNpZ19zaXplLCA0KTsKPiA+PiArICAgICAgLyogVHJ1bmNhdGluZyB0
byBhcHBlbmRlZCBzaWduYXR1cmUgc2l6ZS4gKi8KPiA+PiArICAgICAgZm9vdGVyX3NpemUgLT0g
YXBwc2lnX3NpemU7Cj4gPgo+ID4gU2hvdWxkIG5vdCB0aGlzIGJlCj4gPgo+ID4gIGZvb3Rlcl9z
aXplICs9IEFMSUdOX1VQIChzaXplb2YgKHN0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9u
b3RlKSwgNCk7Cj4gPiAgYXBwc2lnX3NpemUgKz0gQUxJR05fVVAgKGFwcHNpZ19zaXplLCA0KTsK
PiA+Cj4gPiA/Cj4KPiBUaGFuayB5b3UgRGFuaWVsIGZvciB0aGUgcmV2aWV3Lgo+Cj4gRGlkIHlv
dSBtZWFudCBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoYXBwc2lnX3NpemUsIDQpOyBpZiB5ZXMs
IHRoZW4gaXQgc2hvdWxkIGJlIGxpa2UKPgo+IGZvb3Rlcl9zaXplICs9IEFMSUdOX1VQIChzaXpl
b2YgKHN0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9ub3RlKSwgNCk7Cj4gZm9vdGVyX3Np
emUgKz0gQUxJR05fVVAgKGFwcHNpZ19zaXplLCA0KTsKPiBmb290ZXJfc2l6ZSAtPSBhcHBzaWdf
c2l6ZTsKClRoaXMgc3VidHJhY3Rpb24gbWFrZXMgbWUgdmVyeSBzdXNwaWNpb3VzLiBTb21ldGhp
bmcgaXMgb2ZmIG9yIG5vdApzdWZmaWNpZW50bHkgZXhwbGFpbmVkLiBFLmcuIHRoZSBjb21taXQg
bWVzc2FnZSBkb2VzIG5vdCBzYXkgYW55dGhpbmcKd2hpY2ggcGFydCBvZiBFTEYgZmlsZSBoYXMg
dG8gYmUgYWxpZ25lZC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
