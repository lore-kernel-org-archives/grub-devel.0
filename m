Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C9306CDB47E
	for <grub-devel@archiver.kernel.org>; Wed, 18 Oct 2023 16:41:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qt9Yz-0001Zk-0W; Wed, 18 Oct 2023 12:38:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qt9Ym-0001P7-L8
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:38:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qt9Yk-0007QK-Vc
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:38:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48880 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200727AbjJRQiD (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Oct 2023 18:38:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Oct 2023 18:37:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Richard Marko <srk@48.io>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] configure.ac: Make the unifont FONT_SOURCE configurable
 as --with-unifont=FILE
Message-ID: <20231018163758.uldutydieymrxyvt@tomti.i.net-space.pl>
References: <20231017155558.2453752-1-srk@48.io>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231017155558.2453752-1-srk@48.io>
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

T24gVHVlLCBPY3QgMTcsIDIwMjMgYXQgMDU6NTU6NThQTSArMDIwMCwgUmljaGFyZCBNYXJrbyB3
cm90ZToKPiBSZXZpdmFsIG9mIGh0dHBzOi8vd3d3Lm1haWwtYXJjaGl2ZS5jb20vZ3J1Yi1kZXZl
bEBnbnUub3JnL21zZzE4NDkyLmh0bWwKPiBieSBNYWRzIEtpaWxlcmljaCBzdHJpcHBlZCBvZiBz
ZXR0aW5nIERKVlVfRk9OVF9TT1VSQ0UuCgpQbGVhc2UgYWRkIG1vcmUgaW5mbyBhYm91dCB0aGUg
cGF0Y2ggdG8gdGhlIGNvbW1pdCBtZXNzYWdlLiBJIHRoaW5rIG9uZQppbiB0aGUgb3JpZ2luYWwg
ZW1haWwgaXMgZ29vZCBzdGFydGluZyBwb2ludC4KClBsZWFzZSBhZGQgU2lnbmVkLW9mZi1ieSBv
ZiBvcmlnaW5hbCBhdXRob3IgaGVyZSBhbmQgQ0MgaGltLgoKPiBTaWduZWQtb2ZmLWJ5OiBSaWNo
YXJkIE1hcmtvIDxzcmtANDguaW8+Cj4gLS0tCj4gIGNvbmZpZ3VyZS5hYyB8IDMzICsrKysrKysr
KysrKysrKysrKysrLS0tLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9u
cygrKSwgMTMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29u
ZmlndXJlLmFjCj4gaW5kZXggZGE5YzhkNTYwLi43YjhjMzY5OGMgMTAwNjQ0Cj4gLS0tIGEvY29u
ZmlndXJlLmFjCj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAgLTE4MzIsMjEgKzE4MzIsMjggQEAg
ZmkKPgo+ICBBQ19TVUJTVChbREpWVV9GT05UX1NPVVJDRV0pCj4KPiAtRk9OVF9TT1VSQ0U9Cj4g
LQo+IC1mb3IgZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0dGYgdHRmLmd6OyBkbwo+IC0g
IGZvciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hh
cmUvZm9udHMvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL3VuaSAvdXNyL3NoYXJlL2ZvbnRzL3Ry
dWV0eXBlL3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy9taXNjOyBkbwo+IC0gICAgaWYgdGVzdCAt
ZiAiJGRpci91bmlmb250LiRleHQiOyB0aGVuCj4gLSAgICAgIG1kNT0iJChtZDVzdW0gIiRkaXIv
dW5pZm9udC4kZXh0Inxhd2sgJ3sgcHJpbnQgJDE7IH0nKSIKPiAtICAgICAgIyBQQ0YgYW5kIEJE
RiBmcm9tIHZlcnNpb24gNi4zIGlzbid0IGhhbmxlZCBwcm9wZXJseSBieSBsaWJmcmVldHlwZS4K
PiAtICAgICAgaWYgdGVzdCAiJG1kNSIgPSAwYTU0ODM0ZDI3ODhjODM4ODZhM2UxNzg1YTZhMWU2
MSB8fCB0ZXN0ICIkbWQ1IiA9IDI4ZjI1NjVjN2E0MWQ4ZDQwN2UyNTUxMTU5Mzg1ZWRiIHx8IHRl
c3QgIiRtZDUiID0gZGFlNWU1ODg0NjFiM2I5MmI4N2I2ZmZlZTczNGY5MzYgfHwgdGVzdCAiJG1k
NSIgPSA0YTNkNjg3YWE1YmIzMjllZDA1ZjQyNjNhMTAxNjc5MSA7IHRoZW4KPiAtICAgICAgICBj
b250aW51ZQo+ICtBQ19BUkdfV0lUSChbdW5pZm9udF0sCj4gKyAgICAgICAgICAgIEFTX0hFTFBf
U1RSSU5HKFstLXdpdGgtdW5pZm9udD1GSUxFXSwKPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgW3NldCB0aGUgdW5pZm9udCBzb3VyY2UgW1tndWVzc2VkXV1dKSkKPiArCj4gK2lmIHRlc3Qg
Ingkd2l0aF91bmlmb250IiA9IHg7IHRoZW4KPiArICAjIHNlYXJjaCBpbiB3ZWxsLWtub3duIGRp
cmVjdG9yaWVzCj4gKyAgZm9yIGV4dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRmIHR0Zi5n
ejsgZG8KPiArICAgIGZvciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9t
aXNjIC91c3Ivc2hhcmUvZm9udHMvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL3VuaSAvdXNyL3No
YXJlL2ZvbnRzL3RydWV0eXBlL3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy9taXNjOyBkbwo+ICsg
ICAgICBpZiB0ZXN0IC1mICIkZGlyL3VuaWZvbnQuJGV4dCI7IHRoZW4KPiArICAgICAgICBtZDU9
IiQobWQ1c3VtICIkZGlyL3VuaWZvbnQuJGV4dCJ8YXdrICd7IHByaW50ICQxOyB9JykiCj4gKyAg
ICAgICAgIyBQQ0YgYW5kIEJERiBmcm9tIHZlcnNpb24gNi4zIGlzbid0IGhhbmxlZCBwcm9wZXJs
eSBieSBsaWJmcmVldHlwZS4KPiArICAgICAgICBpZiB0ZXN0ICIkbWQ1IiA9IDBhNTQ4MzRkMjc4
OGM4Mzg4NmEzZTE3ODVhNmExZTYxIHx8IHRlc3QgIiRtZDUiID0gMjhmMjU2NWM3YTQxZDhkNDA3
ZTI1NTExNTkzODVlZGIgfHwgdGVzdCAiJG1kNSIgPSBkYWU1ZTU4ODQ2MWIzYjkyYjg3YjZmZmVl
NzM0ZjkzNiB8fCB0ZXN0ICIkbWQ1IiA9IDRhM2Q2ODdhYTViYjMyOWVkMDVmNDI2M2ExMDE2Nzkx
IDsgdGhlbgo+ICsgICAgICAgICAgY29udGludWUKPiArICAgICAgICBmaQo+ICsgICAgICAgIEZP
TlRfU09VUkNFPSIkZGlyL3VuaWZvbnQuJGV4dCIKPiArICAgICAgICBicmVhayAyCj4gICAgICAg
IGZpCj4gLSAgICAgIEZPTlRfU09VUkNFPSIkZGlyL3VuaWZvbnQuJGV4dCIKPiAtICAgICAgYnJl
YWsgMgo+IC0gICAgZmkKPiArICAgIGRvbmUKPiAgICBkb25lCj4gLWRvbmUKPiArZWxzZQo+ICsg
IEZPTlRfU09VUkNFPSIkd2l0aF91bmlmb250Igo+ICtmaQoKSSB3b3VsZCBhZGQgc2ltaWxhciBv
cHRpb24gZm9yIERlamFWdSBmb250IGluIHNlcGFyYXRlIHBhdGNoCmZvciBjb21wbGV0ZW5lc3Mu
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
