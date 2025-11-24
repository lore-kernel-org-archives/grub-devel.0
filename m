Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B545CFA466
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 10:31:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNTqg-00021v-BL; Mon, 24 Nov 2025 05:31:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vNTqa-0001mB-40
 for grub-devel@gnu.org; Mon, 24 Nov 2025 05:31:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vNTqX-0002qE-H5
 for grub-devel@gnu.org; Mon, 24 Nov 2025 05:31:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49092 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279426AblKXKay (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Nov 2025 11:30:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Nov 2025 11:30:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Ingo =?iso-8859-1?Q?Bre=DFler?= <dev@ingobressler.net>
Cc: grub-devel@gnu.org, John Lane <john@lane.uk.net>,
 Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Patrick Steinhardt <ps@pks.im>
Subject: Re: bug #65889: cryptomount with keyfile fails because of shim lock
 verifier
Message-ID: <20251124103052.cffv43b4eavqscsu@tomti.i.net-space.pl>
References: <d72bf438-2da6-4891-9204-f2dc0c649b73@ingobressler.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <d72bf438-2da6-4891-9204-f2dc0c649b73@ingobressler.net>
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

SGksCgpBZGRpbmcgSm9obiwgRGVuaXMsIEdsZW5uIGFuZCBQYXRyaWNrLi4uCgpPbiBTdW4sIE5v
diAyMywgMjAyNSBhdCAxMDoyNzoyMFBNICswMTAwLCBJbmdvIEJyZcOfbGVyIHdyb3RlOgo+IEhp
IGdydWIgZGV2ZWxvcGVycywKPgo+IEkgZm91bmQgdGhpcyBidWcgZGVzY3JpcHRpb24gKGh0dHBz
Oi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz9mdW5jPWRldGFpbGl0ZW0maXRlbV9pZD02NTg4OSkg
d2hpY2ggSSBjYW4gY29uZmlybSAod2l0aCAyLjE0cmMxKS4gSSBhbSBhbHNvIGludGVyZXN0ZWQg
aW4gdGhlIHN1Z2dlc3RlZCBtb2RpZmljYXRpb24gYW5kIEkgYW0gd29uZGVyaW5nIGlmIHRoZXJl
IGFyZSBhbnkgc2VjdXJpdHkgaW1wbGljYXRpb25zIHdoaWNoIHN0YW5kIGFnYWluc3QgbWFraW5n
IHRoaXMgY2hhbmdlPwo+Cj4gU2luY2UsIHRoZXJlIGlzIGFsc28gR1JVQl9GSUxFX1RZUEVfWkZT
X0VOQ1JZUFRJT05fS0VZIGFsbG93ZWQgaW4gdGhlIHNhbWUgZmlsZSwgSSBndWVzcyB0aGUgb3Ro
ZXIgZW5jcnlwdGlvbiBrZXkgZmlsZSB0eXBlcyBzaG91bGQgYmUgb2sgdG8gYWRkIGFzIHdlbGw/
IFRoZSBzdWdnZXN0ZWQgcGF0Y2ggd291bGQgYmU6Cj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2tlcm4vZWZpL3NiLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+IGluZGV4IDQ0MDllMDNj
NS4uYjJiZjM4YTU0IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCj4gKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKPiBAQCAtMTUyLDYgKzE1Miw4IEBAIHNoaW1fbG9j
a192ZXJpZmllcl9pbml0IChncnViX2ZpbGVfdCBpbyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSks
Cj4gICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1RFU1RMT0FEOgo+ICAgICAgY2FzZSBHUlVCX0ZJ
TEVfVFlQRV9HRVRfU0laRToKPiAgICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfWkZTX0VOQ1JZUFRJ
T05fS0VZOgo+ICsgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DUllQVE9ESVNLX0VOQ1JZUFRJT05f
S0VZOgo+ICsgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DUllQVE9ESVNLX0RFVEFDSEVEX0hFQURF
UjoKPiAgICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfQ0FUOgo+ICAgICAgY2FzZSBHUlVCX0ZJTEVf
VFlQRV9IRVhDQVQ6Cj4gICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NNUDoKPgo+IFBsZWFzZSBs
ZXQgdXMga25vdywgd2hhdCBjb25zaWRlcmF0aW9ucyB3b3VsZCBkaXNjb3VyYWdlIHRoZSBhY2Nl
cHRpbmcgdGhlIHBhdGNoLgoKSSBjYW5ub3Qgc2VlIGFueSBwcm9ibGVtcyB3aXRoIHRoZXNlIGZp
bGUgdHlwZXMgYnV0IEkgd2FudCB0byBoZWFyIGZyb20KZm9sa3MgbWVudGlvbmVkIGFib3ZlIHdo
YXQgdGhleSB0aGluayBhYm91dCB0aGVtIHRvby4gU28sIHBsZWFzZSBwcmVwYXJlCmEgcGF0Y2gg
dGhlbiBzZW5kIGl0IHRvIGdydWItZGV2ZWwgYW5kIENDIEpvaG4sIERlbmlzLCBHbGVubiBhbmQg
UGF0cmljay4KCj4gVGhhbmsgeW91IHZlcnkgbXVjaCBhbmQgYmVzdCByZWdhcmRzIQo+IEluZ28K
Pgo+ID4gSGkuIEkgaGF2ZSBwb3N0ZWQgYSBidWcgaGVyZSBhbmQgZGVzY3JpYmVkIGl0IC4KPiA+
Cj4gPiBJIHJldmlld2VkIHNvdXJjZSBjb2RlIGFuZCBmaW5kIG91dCB0aGUgY2F1c2U6Cj4gPgo+
ID4gdHlwZSAiR1JVQl9GSUxFX1RZUEVfQ1JZUFRPRElTS19FTkNSWVBUSU9OX0tFWSIgd2hpY2gg
aXMgZGVmaW5lZCBpbiBmaWxlICJncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMiIGlzIG5vdCBp
bmNsdWRlZCBpbiAiZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMiIGluICJzaGltX2xvY2tfdmVyaWZp
ZXJfaW5pdCIgLiBiZWNhdXNlIG9mIHRoYXQgZ3J1YiB3aWxsIGRlbnkgbG9hZGluZyBrZXlmaWxl
IGFuZCBzYXlzICJlcnJvcjogcHJvaGliaXRlZCBieSBzZWN1cmUgYm9vdCBwb2xpY3kiIC4gU28g
aW4gb3JkZXIgdG8gZml4IHRoYXQsIHdlIHNob3VsZCBzaW1wbHkgYWRkIHR3byBsaW5lcyBvZiBi
ZWxvdyBpbiBzd2l0Y2ggY2FzZSBzdGF0ZW1lbnQgb2YgdGhlIGltYWdlIGF0dGFjaG1lbnQ6Cj4g
Pgo+ID4gMSAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DUllQVE9ESVNLX0VOQ1JZUFRJT05fS0VZOgo+
ID4gMiAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DUllQVE9ESVNLX0RFVEFDSEVEX0hFQURFUjoKPiA+
Cj4gPiBJJ3ZlIGRvbmUgYW5kIGJ1aWx0IGl0IHdpdGggdGhpcyBtb2RpZmljYXRpb24gYW5kIGl0
IHdhcyBPSy4KPiA+Cj4gPiBUaGFua3MuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
