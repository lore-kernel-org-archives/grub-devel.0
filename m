Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 729BEC83F01
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 14:38:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbMKi-000565-SJ; Wed, 30 Aug 2023 10:38:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbMKh-00055S-7r
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:38:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbMKf-0005Uo-1p
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:38:11 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45192 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2190589AbjH3OiF (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Aug 2023 16:38:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Aug 2023 16:38:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Oliver Steffen <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Message-ID: <20230830143804.yecbqhusro5xu4er@tomti.i.net-space.pl>
References: <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <CAMj1kXFujZ16Yg6iWW6o_nDaP8UMWXphOO-on1ZkAywW-1gbFA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAMj1kXFujZ16Yg6iWW6o_nDaP8UMWXphOO-on1ZkAywW-1gbFA@mail.gmail.com>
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

T24gV2VkLCBBdWcgMzAsIDIwMjMgYXQgMDQ6MjM6MzZQTSArMDIwMCwgQXJkIEJpZXNoZXV2ZWwg
d3JvdGU6Cj4gT24gV2VkLCAzMCBBdWcgMjAyMyBhdCAxNjoxOCwgRGFuaWVsIEtpcGVyIDxka2lw
ZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+Cj4gPiBPbiBGcmksIEF1ZyAyNSwgMjAyMyBhdCAw
NTo1MDo1OEFNIC0wNzAwLCBPbGl2ZXIgU3RlZmZlbiB3cm90ZToKPiA+ID4gUXVvdGluZyBWbGFk
aW1pciAncGhjb2RlcicgU2VyYmluZW5rbyAoMjAyMy0wOC0xNSAxODoxNDoxMSkKPiA+Cj4gPiBb
Li4uXQo+ID4KPiA+ID4gSSBhbSBub3Qgc3VyZSB3aGF0IHRoZSBiZXN0IHdheSBmb3J3YXJkIGlz
IG5vdywgYnV0IHdlIGF0IGxlYXN0IGhhdmUgdGhlCj4gPiA+IHBhdGNoZXMgZnJvbSBWbGFkaW1p
ciAodGhhbmtzISkuCj4gPiA+Cj4gPiA+IFBlZHJvLCBBZHJpYW4sIGNvdWxkIHlvdSAtIGlmIHlv
dSBnZXQgYSBjaGFuY2UgLSB0cnkgdGhlbSB3aXRoIGEgNCBieXRlCj4gPiA+IGFsaWdubWVudCB0
b28/Cj4gPgo+ID4gWWVzLCB0aGF0IHdvdWxkIGJlIHBlcmZlY3QuIElmIEl0YW5pdW0gd29ya3Mg
dGhlbiBJIHN1Z2dlc3QgdG8gYWxpZ24KPiA+IEdVSURzIHRvIDQgYnl0ZXMuIFRoaXMgYWxpZ25t
ZW50IGlzIHVzZWQgaW4gdGhlIGtlcm5lbCBmb3IgbW9yZSB0aGFuCj4gPiA0IHllYXJzIGFuZCBp
dCBsb29rcyBub2JvZHkgY29tcGxhaW5zLi4uCj4gPgo+ID4gUGVkcm8sIEFkcmlhbiwgY291bGQg
eW91IGNoYW5nZSBHVUlEcyBhbGlnbm1lbnQgaW4gVmxhZGltaXIncyBwYXRjaGVzIHRvCj4gPiA0
IGFuZCB0ZXN0IHRoZW0gb24gSXRhbml1bT8KPiA+Cj4KPiBOb3RlIHRoYXQgaXRhbml1bSBpcyBh
IDY0LWJpdCBhcmNoaXRlY3R1cmUsIHdoZXJlYXMgdGhlIHBvdGVudGlhbAo+IGFsaWdubWVudC9w
YWRkaW5nIGlzc3VlIEkgcmFpc2VkIG9ubHkgb2NjdXJzIG9uIDMyLWJpdCBzeXN0ZW1zLgoKWWVh
aCwgSSBrbm93LiBCdXQgSUlSQyB5b3VyIExpbnV4IGtlcm5lbCBwYXRjaCBhbGlnbnMgR1VJRHMg
dG8gNCBieXRlcwpldmVuIG9uIEl0YW5pdW0uIFNvLCBob3cgZG9lcyBpdCB3b3JrIG9uIDY0LWJp
dCBhcmNoaXRlY3R1cmUgYW5kIG5vYm9keQpjb21wbGFpbmVkIGZvciBtb3JlIHRoYW4gNCB5ZWFy
cy4uLiBIbW1tLi4uCgo+IFNvIGFub3RoZXIgb3B0aW9uIGlzIHRvIGFsaWduIEdVSURzIHRvIF9f
YWxpZ25vZl9fKHZvaWQqKQoKVmxhZGltaXIgYW5kIEkgYXJlIGNvbnNpZGVyaW5nIGFuIGlmZGVm
ZXJ5IGlmIG5lZWRlZC4gT3Igd2UgY2FuIHBvdGVudGlhbGx5CnVzZSB5b3VyIHByb3Bvc2FsLi4u
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
