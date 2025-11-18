Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 30701CED617
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 12:43:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLL3G-0004tO-1K; Tue, 18 Nov 2025 07:43:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLL3D-0004sg-D9
 for grub-devel@gnu.org; Tue, 18 Nov 2025 07:43:15 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLL3B-00089Q-VU
 for grub-devel@gnu.org; Tue, 18 Nov 2025 07:43:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34950 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78670AblKRMnL (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 18 Nov 2025 13:43:11 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 18 Nov 2025 13:43:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH v2 3/4] bootstrap: Condense and simplify LINGUAS generation
Message-ID: <20251118124309.gd4hpgb35mojfgkl@tomti.i.net-space.pl>
References: <cover.1762844371.git.development@efficientek.com>
 <b9bbe64cd8b85d52fa94b740026991b0528289d6.1762844371.git.development@efficientek.com>
 <20251117172931.n43mzuoozzdstbpc@tomti.i.net-space.pl>
 <20251117133525.57514df5@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251117133525.57514df5@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gTW9uLCBOb3YgMTcsIDIwMjUgYXQgMDE6MzU6MjVQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gTW9uLCAxNyBOb3YgMjAyNSAxODoyOTozMSArMDEwMCBEYW5pZWwgS2lwZXIg
PGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4gT24gVHVlLCBOb3YgMTEsIDIwMjUgYXQg
MDE6MTM6MjhBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiA+IFJlbW92ZSB1bm5l
Y2Vzc2FyeSBzdWJzaGVsbHMuIExvb3Agb3ZlciBhdXRvZ2VuZXJhdGVkIHBvIGZpbGVzIG9ubHkg
b25jZS4KPiA+ID4gVXNlIGV4aXN0aW5nIExJTkdVQVMgY3JlYXRlZCBieSBib290c3RyYXAgaW5z
dGVhZCBvZiBmaW5kaW5nIHBvIGZpbGVzCj4gPiA+IGFnYWluLgo+ID4gPgo+ID4gPiBTaWduZWQt
b2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+ID4g
PiAtLS0KPiA+ID4gIGJvb3RzdHJhcC5jb25mIHwgMTkgKysrKysrKy0tLS0tLS0tLS0tLQo+ID4g
PiAgMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25zKC0pCj4gPiA+
Cj4gPiA+IGRpZmYgLS1naXQgYS9ib290c3RyYXAuY29uZiBiL2Jvb3RzdHJhcC5jb25mCj4gPiA+
IGluZGV4IDc5ZDQyNDhjODRhYS4uNzEwNDY5MmQ0M2VhIDEwMDY0NAo+ID4gPiAtLS0gYS9ib290
c3RyYXAuY29uZgo+ID4gPiArKysgYi9ib290c3RyYXAuY29uZgo+ID4gPiBAQCAtMTEzLDE3ICsx
MTMsMTIgQEAgYm9vdHN0cmFwX2VwaWxvZ3VlICgpIHsKPiA+ID4gICAgICAjIGxhbmd1YWdlcy4K
PiA+ID4gICAgICBhdXRvZ2VuZXJhdGVkPSJlbkBxdW90IGVuQGhlYnJldyBkZUBoZWJyZXcgZW5A
Y3lyaWxsaWMgZW5AZ3JlZWsgZW5AYXJhYmljIGVuQHBpZ2xhdGluIGRlX0NIIgo+ID4gPgo+ID4g
PiAtICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbwo+ID4gPiAtICAgICAgcm0gLWYgInBv
LyR4LnBvIjsKPiA+ID4gLSAgICBkb25lCj4gPiA+IC0KPiA+ID4gLSAgICAoCj4gPiA+IC0gICAg
ICAoCj4gPiA+IC0gICAgICAgIGNkIHBvICYmIGxzICoucG98IGN1dCAtZC4gLWYxCj4gPiA+IC0g
ICAgICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbwo+ID4gPiAtICAgICAgICAgICAgZWNo
byAiJHgiOwo+ID4gPiAtICAgICAgICBkb25lCj4gPiA+IC0gICAgICApIHwgc29ydCB8IHVuaXEg
fCB4YXJncwo+ID4gPiAtICAgICkgPnBvL0xJTkdVQVMKPiA+ID4gKyAgICB7Cj4gPiA+ICsgICAg
ICBscyBwby8qLnBvIHwgeGFyZ3MgLUwgMTAwIGJhc2VuYW1lIC1zIC5wbyAtYQo+ID4KPiA+IEkg
c3VnZ2VzdCB0byBhZGQgIi1yIiBvcHRpb24gdG8gdGhlIHhhcmdzIGNvbW1hbmQuCj4KPiBZZXMs
IGdvb2QgY2F0Y2guCgpIbW1tLi4uIEkgaGF2ZSBvbmUgcHJvYmxlbSB3aXRoICItciIuIEl0IGlz
IGEgR1VOIGV4dGVuc2lvbi4gVGhvdWdoCkkgdGhpbmsgaXQgc2hvdWxkIG5vdCBiZSBiaWcgZGVh
bCBmb3IgdXMgaGVyZS4uLgoKPiA+ID4gKyAgICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBk
bwo+ID4gPiArICAgICAgICBybSAtZiAicG8vJHgucG8iCj4gPiA+ICsgICAgICAgIGVjaG8gIiR4
Igo+ID4gPiArICAgICAgZG9uZQo+ID4gPiArICAgIH0gfCBzb3J0IHwgdW5pcSB8IHhhcmdzID5w
by9MSU5HVUFTCj4gPgo+ID4gRGl0dG8uLi4KPgo+IEhlcmUgSSBkb24ndCB0aGluayBpdCBtYXR0
ZXJzLiBUaGVyZSBpcyBubyBjb21tYW5kLCBzbyBubyBjb21tYW5kIGlzCj4gcnVuIHJlZ2FyZGxl
c3MgaWYgdGhlcmUncyBpbnB1dCBvciBub3QuIFdlIGRvbid0IGhhdmUgdGhlIHByb2JsZW0gb2Yg
dGhlCj4gdXNhZ2UgYWJvdmUgKG5hbWVseSBydW5uaW5nIHRoZSBjb21tYW5kIHdpdGggbm8gYXJn
dW1lbnRzKS4gSXQgc2hvdWxkCj4gYmUgc2FpZCB0aGF0IHRoaXMgdXNhZ2UgaXMgdW5tb2RpZmll
ZCBmcm9tIGxpbmd1YXMuc2guIEl0IGFwcGVhcnMgdGhhdAo+IHRoZSBvbmx5IHJlYXNvbiB4YXJn
cyBpcyB1c2VkIGhlcmUgaXMgdG8gY29udmVydCBuZXdsaW5lcyB0byBzcGFjZXMsCj4gd2hpY2gg
Y291bGQgYmUgbW9yZSBleHBsaWNpdGx5IGRvbmUgYnkgdXNpbmcgInRyICdcbicgJyAnIi4gU2lu
Y2UgaXQKPiB3YXMgYSBzdHJhbmdlIHVzYWdlIGFuZCB3YXNuJ3QgMTAwJSBzdXJlIGlmIHRoZXJl
IHdlcmUgb3RoZXIgcmVhc29ucyBpdAoKWWVhaCwgaXQgaXMgcmVhbGx5IHN0cmFuZ2UuLi4KCj4g
d2FzIHVzZWQsIEkgbGVmdCBpdCBhcyBpcy4gU28gSSB0aGluayB3ZSBzaG91bGQgbGVhdmUgYXMg
aXMgb3IgY29udmVydAoKWWVhaCwgSSBjb25jdXIuCgo+IHRvIHRyLiBJJ2xsIGxlYXZlIGFzIGlz
IGZvciBub3csIHVubGVzcyB5b3UncmUgYWRhbWFudCBhYm91dCBhZGRpbmcgLXIuCgpObywgSSBh
Z3JlZSB3ZSBjYW4gbGl2ZSB3aXRob3V0IGl0IGhlcmUuLi4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
