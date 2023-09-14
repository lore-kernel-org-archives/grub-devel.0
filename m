Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 527CCEEAA4E
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 15:04:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgntD-0001TB-Jg; Thu, 14 Sep 2023 11:04:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgntB-0001OD-4V
 for grub-devel@gnu.org; Thu, 14 Sep 2023 11:04:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgnt9-0005pL-DV
 for grub-devel@gnu.org; Thu, 14 Sep 2023 11:04:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35620 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195479AbjINPEK (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Sep 2023 17:04:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Sep 2023 17:04:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	grub-devel@gnu.org
Subject: Re: [RFC PATCH] configure: Enable -fno-omit-frame-pointer for
 backtrace module
Message-ID: <20230914150408.5udza5sz64dim5gs@tomti.i.net-space.pl>
References: <20230811222225.1647858-1-development@efficientek.com>
 <CAEaD8JMCc0Kjg0Xgs40DJhrBNfeoAOMK+CaQfkdgp5jg=TYy8w@mail.gmail.com>
 <20230814004733.3bc877f5@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230814004733.3bc877f5@crass-HP-ZBook-15-G2>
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

T24gTW9uLCBBdWcgMTQsIDIwMjMgYXQgMTI6NDc6MzNBTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gU2F0LCAxMiBBdWcgMjAyMyAwMTo1Nzo0MiArMDIwMAo+ICJWbGFkaW1pciAn
cGhjb2RlcicgU2VyYmluZW5rbyIgPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPgo+ID4gTGUg
c2FtLiAxMiBhb8O7dCAyMDIzLCAwMDoyMiwgR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVm
ZmljaWVudGVrLmNvbT4gYQo+ID4gw6ljcml0IDoKPiA+Cj4gPiA+IFRoZSBiYWNrdHJhY2UgbW9k
dWxlIGlzIHdyaXR0ZW4gYXNzdW1pbmcgdGhhdCB0aGUgZnJhbWUgcG9pbnRlciBpcyBpbiAlZWJw
Lgo+ID4gPiBCeSBkZWZhdWx0LCAtT3Mgb3B0aW1pemF0aW9uIGxldmVsIGlzIHVzZWQsIHdoaWNo
IGVuYWJsZXMgdGhlIGdjYyBvcHRpb24KPiA+ID4gLWZvbWl0LWZyYW1lLXBvaW50ZXIuIFRoaXMg
YnJlYWsgdGhlIGJhY2t0cmFjZSBmdW5jdGlvbmFsaXR5LiBFbmFibGluZwo+ID4gPiB0aGlzIG1h
eSBjYXVzZSBhbiB1bm5vdGljZWFibGUgcGVyZm9ybWFuY2UgY29zdCBhbmQgdmlydHVhbGx5IG5v
IHNpemUKPiA+ID4gaW5jcmVhc2UuCj4gPiA+Cj4gPiBEbyB5b3UgaGF2ZSBudW1iZXJzIG9uIGNv
cmUuaW1nIHNpemUgb24gaTM4Ni1wYz8KPgo+IE5vLCBJIGRvbid0IGJlY2F1c2UgSSdtIG5vdCBy
ZWFsbHkgdXNpbmcgaTM4Ni1wYy4gSG93ZXZlciwgZG8gdGhlc2UgbnVtYmVycyB3b3JrCj4gZm9y
IHlvdSBpbnN0ZWFkPyBPciBhcmUgeW91IHdhbnRpbmcgdG8gc2VlIGlmIHRoZSBjb3JlLmltZyBn
ZXRzIHRvbyBsYXJnZT8KPgo+ID09PT0gV2l0aCBmcmFtZSBwb2ludGVyCj4gJCBkdSAtYmMgZ3J1
Yi1pMzg2LXBjL2xpYi9ncnViL2kzODYtcGMvKi5tb2QgfCB0YWlsIC1uIDEKPiAxOTMyODUyIHRv
dGFsCj4gJCBkdSAtYmMgZ3J1Yi1pMzg2LXBjL2xpYi9ncnViL2kzODYtcGMva2VybmVsLmltZwo+
IDM0NjcyICAgZ3J1Yi1pMzg2LXBjL2xpYi9ncnViL2kzODYtcGMva2VybmVsLmltZwo+IDQzMTUy
ICAgdG90YWwKPgo+ID09PT0gTm8gZnJhbWUgcG9pbnRlcgo+ICQgZHUgLWJjIGdydWItaTM4Ni1w
Yy9saWIvZ3J1Yi9pMzg2LXBjLyoubW9kIHwgdGFpbCAtbiAxCj4gMTkyMzIzNiB0b3RhbAo+ICQg
ZHUgLWJjIGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjL2tlcm5lbC5pbWcKPiAzNDUxMiAg
IGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjL2tlcm5lbC5pbWcKCkkgd291bGQgbm90IGJv
dGhlciBtdWNoIGhlcmUgYmVjYXVzZSB3ZSBkbyBub3Qgc3VwcG9ydCBzbWFsbCBNQlIgZ2FwcyBm
b3IKcXVpdGUgbG9uZyB0aW1lLiBTbywgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Li4uCgpUaG91Z2guLi4KCj4gR2xlbm4KPgo+ID4gPgo+ID4gPiBT
aWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29t
Pgo+ID4gPiAtLS0KPiA+ID4gVGhlIGJhY2t0cmFjZSBjb21tYW5kIG9uIHg4Nl82NCBhbmQgcHJv
YmFibHkgaTM4NiBpcyBicm9rZW4gZHVlIHRvIHRoZQo+ID4gPiBhYm92ZSByYXRpb25hbGUuIEkn
dmUgbm90IHZlcmlmaWVkLCBidXQgcHJlc3VtYWJseSB0aGUgYmFja3RyYWNlIHRoYXQgdXNlZAo+
ID4gPiB0byBiZSBwcmludGVkIGZvciBhbiB1bmhhbmRsZWQgQ1BVIGV4Y2VwdGlvbiBpcyBhbHNv
IGJyb2tlbi4gRG8gYW55IGRpc3Ryb3MKPiA+ID4gaGFuZGxlIHRoaXM/Cj4gPiA+Cj4gPiA+IENv
bnNpZGVyaW5nIHRoYXQgKHRvIG15IGtub3dsZWRnZSkgbm8gb25lIGhhcyBjb21wbGFpbmVkIGFi
b3V0IHRoaXMgaW4gdGhlCj4gPiA+IG92ZXIgMTMgeWVhcnMgdGhhdCAtT3MgaGFzIGJlZW4gdXNl
ZCwgaGFzIHRoaXMgY29kZSBhY3R1YWxseSBiZWVuIHVzZWZ1bD8KPiA+ID4gSXMgaXQgd29ydGgg
ZGlzYWJsaW5nIC1mb21pdC1mcmFtZS1wb2ludGVyPyBUaG91Z2gsIEkgZG9uJ3Qgc2VlIG11Y2gK
PiA+ID4gZG93bnNpZGUKPiA+ID4gcmlnaHQgbm93IGluIGRpc2FibGluZyBpdC4gQWx0ZXJuYXRp
dmVseSwgd2UgY291bGQgZGlzYWJsZS9yZW1vdmUgdGhlCj4gPiA+IGJhY2t0cmFjZSBjb2RlLiBJ
IHRoaW5rIGl0IHdvdWxkIGJlIG5pY2UgdG8ga2VlcCBpdCBhbmQgaGF2ZSBpdCB3b3JraW5nLgo+
ID4gPgo+ID4gPiBOb3dhZGF5cywgcHJlc3VtYWJseSBRRU1VIG1ha2VzIHRoZSBHREIgc3R1YiBy
YXJlbHkgdXNlZCBhcyBJIGltYWdpbmUgbW9zdAo+ID4gPiBhcmUgZGV2ZWxvcGluZyBpbiBhIHZp
cnVhbCBtYWNoaW5lLiBBbHNvLCB0aGUgR0RCIHN0dWIgZG9lcyBub3Qgd29yayBpbgo+ID4gPiBV
RUZJCj4gPiA+IHNvIGlmIGFueW9uZSBpcyB1c2luZyBpdCBvbiByZWFsIGhhcmR3YXJlLCB0aGV5
IGFyZSBkb2luZyBzbyBvbiBwcmV0dHkgb2xkCj4gPiA+IG1hY2hpbmVzLiBUaGUgbGFjayBvZiBh
IEdEQiBzdHViIGRvZXMgbm90IHNlZW0gdG8gYmUgYSBwYWluIHBvaW50IGJlY2F1c2UKPiA+ID4g
bm8gb25lIGhhcyBnb3QgaXQgd29ya2luZyBvbiBVRUZJLgo+ID4gPgo+ID4gPiBUaGlzIHBhdGNo
IGdldHMgdGhlIGJhY2t0cmFjZSBjb21tYW5kIHdvcmtpbmcgb24geDg2XzY0LWVmaSBpbiBRRU1V
IGZvciBtZS4KPiA+ID4gSG93ZXZlciwgaXQgaGFuZ3Mgd2hlbiBydW4gb24gbXkgbGFwdG9wLiBO
b3Qgc3VyZSB3aGF0J3MgZ29pbmcgb24gdGhlcmUuCgouLi4gSSB3b3VsZCBtb3ZlIGV2ZXJ5dGhp
bmcgdXAgdW50aWwgaGVyZSB0byB0aGUgY29tbWl0IG1lc3NhZ2UuIElmIHlvdSBhcmUKT0sgd2l0
aCBpdCBJIGNhbiBkbyBpdCBmb3IgeW91LgoKPiA+ID4gQWxzbywgSSd2ZSBub3RpY2VkIHRoYXQg
cmVjZW50cyBidWlsZHMgaGF2ZSBjYXVzZWQgYSBiaWcgc2xvdyBkb3duIGluIHRoZQo+ID4gPiBh
bHJlYWR5IHNsb3cgTFVLUyB1bmxvY2sgY29kZSBvbiByZWFsIGhhcmR3YXJlLCBidXQgbm90IG5v
dGljZWFibGUgaW4gUUVNVS4KPiA+ID4gSXQgc2VlbXMgdG8gb2NjdXIgd2l0aCBhbmQgd2l0aG91
dCB0aGlzIHBhdGNoLiBJIG1lbnRpb24gdGhpcyBpZiBvdGhlcnMKPiA+ID4gd291bGQgYmUgaW50
ZXJlc3RlZCBpbiB0ZXN0aW5nIHRoaXMuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
