Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00E8DE677EB
	for <grub-devel@archiver.kernel.org>; Mon, 22 Dec 2025 15:49:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXi9O-0000TC-ET; Mon, 22 Dec 2025 10:48:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vXi9M-0000Su-CG
 for grub-devel@gnu.org; Mon, 22 Dec 2025 10:48:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vXi9K-00051t-El
 for grub-devel@gnu.org; Mon, 22 Dec 2025 10:48:44 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58496 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281437AblLVPsi (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 22 Dec 2025 16:48:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 22 Dec 2025 16:48:36 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH] appendedsig: Fix grub-mkimage with an unaligned appended
 signature size
Message-ID: <20251222154836.fi26ut3eigvytq5y@tomti.i.net-space.pl>
References: <20251203143036.30898-1-sudhakar@linux.ibm.com>
 <20251220134738.hs4bzvjtri7byio7@tomti.i.net-space.pl>
 <5301F063-3223-4AA9-878B-B63F7FE1DB20@linux.ibm.com>
 <20251222093607.hoexgsf5cxzesggm@tomti.i.net-space.pl>
 <7A1775D2-C3B6-43F5-AD98-E30AF7FB93C2@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7A1775D2-C3B6-43F5-AD98-E30AF7FB93C2@linux.ibm.com>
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

T24gTW9uLCBEZWMgMjIsIDIwMjUgYXQgMDY6MzU6MjlQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMjIgRGVjIDIwMjUsIGF0IDM6MDbigK9QTSwgRGFuaWVsIEtpcGVy
IDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+IE9uIFNhdCwgRGVjIDIwLCAyMDI1IGF0
IDEwOjQwOjM1UE0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiA+Pj4gT24gMjAg
RGVjIDIwMjUsIGF0IDc6MTfigK9QTSwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBs
PiB3cm90ZToKPiA+Pj4gT24gV2VkLCBEZWMgMDMsIDIwMjUgYXQgMDg6MDA6MzZQTSArMDUzMCwg
U3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+ID4+Pj4gVGhlIGdydWItbWtpbWFnZSBkb2VzIG5v
dCBhZGQgemVybyBwYWRkaW5nIHdoZW4gY3JlYXRpbmcgY29yZS5lbGYgd2l0aCBhbgo+ID4+Pj4g
YXBwZW5kZWQgc2lnbmF0dXJlIHNpemUgdGhhdCBpcyBub3QgYWxpZ25lZCB0byBhIG11bHRpcGxl
IG9mIDQgYnl0ZXMuCj4gPj4+PiBGaXJtd2FyZSBpcyB1bmFibGUgdG8gcmVhZCB0aGUgbWFnaWMg
c3RyaW5nICJ+TW9kdWxlIHNpZ25hdHVyZSBhcHBlbmRlZH4iCj4gPj4+PiBmcm9tIGNvcmUuZWxm
Lgo+ID4+Pj4KPiA+Pj4+IFRvIGZpeCB0aGlzLCByb3VuZCBhbiBhcHBlbmRlZCBzaWduYXR1cmUg
c2l6ZSArIGFwcGVuZGVkIHNpZ25hdHVyZSBFTEYgbm90ZQo+ID4+Pj4gc2l6ZSB1cCB0byB0aGUg
bmVhcmVzdCBtdWx0aXBsZSBvZiBhIDQtYnl0ZSBhbGlnbm1lbnQgYW5kIHRydW5jYXRlIGl0IHRv
IHRoZQo+ID4+Pj4gYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUuCj4gPj4+Pgo+ID4+Pj4gRXhhbXBs
ZToKPiA+Pj4+IGdydWItbWtpbWFnZSAtTyBwb3dlcnBjLWllZWUxMjc1IC1vIGNvcmUuZWxmIC1k
IGdydWItY29yZSAtcCAvZ3J1YjIgLXggXAo+ID4+Pj4ga2VybmVsLmRlciAtLWFwcGVuZGVkLXNp
Z25hdHVyZS1zaXplIDQ5MCAuLi4KPiA+Pj4+Cj4gPj4+PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWth
ciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gPj4+PiAtLS0KPiA+Pj4+IHV0
aWwvZ3J1Yi1ta2ltYWdleHguYyB8IDggKysrKysrKy0KPiA+Pj4+IDEgZmlsZSBjaGFuZ2VkLCA3
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+Pj4+Cj4gPj4+PiBkaWZmIC0tZ2l0IGEv
dXRpbC9ncnViLW1raW1hZ2V4eC5jIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCj4gPj4+PiBpbmRl
eCA3ZmUyZTM1ZTYuLjA3YTgwYTM2ZCAxMDA2NDQKPiA+Pj4+IC0tLSBhL3V0aWwvZ3J1Yi1ta2lt
YWdleHguYwo+ID4+Pj4gKysrIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCj4gPj4+PiBAQCAtMjQ4
LDcgKzI0OCwxMyBAQCBTVUZGSVggKGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBz
dHJ1Y3QgZ3J1Yl9pbnN0YWxsX2ltYWdlX3RhcmdldF9kZXNjCj4gPj4+PiAgaWYgKGFwcHNpZ19z
aXplKQo+ID4+Pj4gICAgewo+ID4+Pj4gICAgICBwaG51bSsrOwo+ID4+Pj4gLSAgICAgIGZvb3Rl
cl9zaXplICs9IEFMSUdOX1VQIChzaXplb2YgKHN0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVy
ZV9ub3RlKSwgNCk7Cj4gPj4+PiArICAgICAgLyoKPiA+Pj4+ICsgICAgICAgKiBSb3VuZHMgYSBh
cHBlbmRlZCBzaWduYXR1cmUgc2l6ZSArIGFwcGVuZGVkIHNpZ25hdHVyZSBub3RlIHNpemUgdXAg
dG8KPiA+Pj4+ICsgICAgICAgKiB0aGUgbmVhcmVzdCBtdWx0aXBsZSBvZiBhIDQtYnl0ZSBhbGln
bm1lbnQuCj4gPj4+PiArICAgICAgICovCj4gPj4+PiArICAgICAgZm9vdGVyX3NpemUgKz0gQUxJ
R05fVVAgKHNpemVvZiAoc3RydWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUpICsgYXBw
c2lnX3NpemUsIDQpOwo+ID4+Pj4gKyAgICAgIC8qIFRydW5jYXRpbmcgdG8gYXBwZW5kZWQgc2ln
bmF0dXJlIHNpemUuICovCj4gPj4+PiArICAgICAgZm9vdGVyX3NpemUgLT0gYXBwc2lnX3NpemU7
Cj4gPj4+Cj4gPj4+IFNob3VsZCBub3QgdGhpcyBiZQo+ID4+Pgo+ID4+PiBmb290ZXJfc2l6ZSAr
PSBBTElHTl9VUCAoc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9hcHBlbmRlZF9zaWduYXR1cmVfbm90ZSks
IDQpOwo+ID4+PiBhcHBzaWdfc2l6ZSArPSBBTElHTl9VUCAoYXBwc2lnX3NpemUsIDQpOwo+ID4+
Pgo+ID4+PiA/Cj4gPj4KPiA+PiBUaGFuayB5b3UgRGFuaWVsIGZvciB0aGUgcmV2aWV3Lgo+ID4+
Cj4gPj4gRGlkIHlvdSBtZWFudCBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoYXBwc2lnX3NpemUs
IDQpOyBpZiB5ZXMsIHRoZW4gaXQgc2hvdWxkIGJlIGxpa2UKPiA+Pgo+ID4+IGZvb3Rlcl9zaXpl
ICs9IEFMSUdOX1VQIChzaXplb2YgKHN0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9ub3Rl
KSwgNCk7Cj4gPj4gZm9vdGVyX3NpemUgKz0gQUxJR05fVVAgKGFwcHNpZ19zaXplLCA0KTsKPiA+
PiBmb290ZXJfc2l6ZSAtPSBhcHBzaWdfc2l6ZTsKPiA+Cj4gPiBUaGlzIHN1YnRyYWN0aW9uIG1h
a2VzIG1lIHZlcnkgc3VzcGljaW91cy4gU29tZXRoaW5nIGlzIG9mZiBvciBub3QKPiA+IHN1ZmZp
Y2llbnRseSBleHBsYWluZWQuIEUuZy4gdGhlIGNvbW1pdCBtZXNzYWdlIGRvZXMgbm90IHNheSBh
bnl0aGluZwo+ID4gd2hpY2ggcGFydCBvZiBFTEYgZmlsZSBoYXMgdG8gYmUgYWxpZ25lZC4KPgo+
IFNvcnJ5IERhbmllbC4gSSB3aWxsIGNvcnJlY3QgdGhlIGNvbW1pdCBtZXNzYWdlIGFuZCBhZGQg
dGhlIHByb3BlciBjb21tZW50cyBmb3Igc3VidHJhY3Rpb24uCj4KPiBXZSBzaG91bGQgbWFudWFs
bHkgdHJ1bmNhdGUgdGhlIGNvcmUgSW1hZ2Ugd2l0aCBhcHBzaWdfc2l6ZSBhZnRlciBjcmVhdGlu
ZyB0aGUgY29yZSBpbWFnZSBiZWZvcmUgc2lnbmluZyBpdAo+IGlmIHdlIGRvIG5vdCBzdWJ0cmFj
dCB0aGUgYXBwc2lnX3NpemUgd2l0aCBmb290ZXJfc2l6ZS4KPgo+IEV4YW1wbGU6Cj4KPiBncnVi
LW1raW1hZ2UgLU8gcG93ZXJwYy1pZWVlMTI3NSAtbyAuL2NvcmUuZWxmIC1kIGdydWItY29yZSAt
cCAvZ3J1YjIgLXggXAo+ICAgIGtlcm5lbC5kZXIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSA0
OTAgLi4uCj4KPiB0cnVuY2F0ZSAtcyAtNDkwIC4vY29yZS5lbGYKPgo+IHNpZ24tZmlsZSBTSEEy
NTYgLi9ncnViLmtleSAuL2dydWIucGVtIC4vY29yZS5lbGYgLi9jb3JlLmVsZi5zaWduZWQKPgo+
IElmIHN1YnRyYWN0IHRoZSBhcHBzaWdfc2l6ZSBmcm9tIHRoZSBmb290ZXJfc2l6ZSwgdGhlbiBp
dCByZWR1Y2Ugb25lIHN0ZXAgZm9yIEdSVUIgaW1hZ2Ugc2lnbmluZy4KPgo+IEV4YW1wbGU6Cj4K
PiBncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1pZWVlMTI3NSAtbyAuL2NvcmUuZWxmIC1kIGdydWIt
Y29yZSAtcCAvZ3J1YjIgLXggXAo+ICAgIGtlcm5lbC5kZXIgLS1hcHBlbmRlZC1zaWduYXR1cmUt
c2l6ZSA0OTAgLi4uCj4KPiBzaWduLWZpbGUgU0hBMjU2IC4vZ3J1Yi5rZXkgLi9ncnViLnBlbSAu
L2NvcmUuZWxmIC4vY29yZS5lbGYuc2lnbmVkCgpJIHRoaW5rIHlvdSBhcmUgbG9va2luZyBmb3Ig
dGhpczoKICBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9hcHBl
bmRlZF9zaWduYXR1cmVfbm90ZSksIDQpOwogIGZvb3Rlcl9zaXplICs9IEFMSUdOX1VQX09WRVJI
RUFEIChhcHBzaWdfc2l6ZSwgNCk7CgpUaG91Z2ggc3RpbGwgY29tbWl0IG1lc3NhZ2UgYmVncyBm
b3IgYmV0dGVyIGV4cGxhbmF0aW9uIG9mIHRoZSBpc3N1ZS4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
