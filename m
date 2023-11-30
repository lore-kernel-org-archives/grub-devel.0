Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C905DC4167B
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 13:36:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hDH-0007CL-1u; Thu, 30 Nov 2023 08:36:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8hDC-0007AI-J2
 for grub-devel@gnu.org; Thu, 30 Nov 2023 08:36:15 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8hDB-00074f-1I
 for grub-devel@gnu.org; Thu, 30 Nov 2023 08:36:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50814 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2209430AbjK3NgJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 30 Nov 2023 14:36:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 30 Nov 2023 14:36:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski via Grub-devel <grub-devel@gnu.org>
Cc: Oliver Steffen <osteffen@redhat.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 debian-ia64@lists.debian.org, Daniel Axtens <dja@axtens.net>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v2 0/3] Bli: fix hidden module dependency
Message-ID: <20231130133607.kzklvidk52wauw55@tomti.i.net-space.pl>
References: <20231115200802.563564-1-osteffen@redhat.com>
 <20231116135017.2gr33mlvnp7naypg@tomti.i.net-space.pl>
 <20231121150035.z2edy5vamkwnwna2@tomti.i.net-space.pl>
 <20231129194333.7ixzh7w5bdypxwqe@tomti.i.net-space.pl>
 <ecb8d81c-e0a9-450a-9db7-9e1fb8899350@googlemail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ecb8d81c-e0a9-450a-9db7-9e1fb8899350@googlemail.com>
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

T24gV2VkLCBOb3YgMjksIDIwMjMgYXQgMDk6NTQ6MzRQTSArMDEwMCwgVG9iaWFzIFBvd2Fsb3dz
a2kgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gQW0gMjkuMTEuMjMgdW0gMjA6NDMgc2NocmllYiBE
YW5pZWwgS2lwZXI6Cj4gPiBPbiBUdWUsIE5vdiAyMSwgMjAyMyBhdCAwNDowMDozNVBNICswMTAw
LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gPiA+IE9uIFRodSwgTm92IDE2LCAyMDIzIGF0IDAyOjUw
OjE3UE0gKzAxMDAsIERhbmllbCBLaXBlciB3cm90ZToKClsuLi5dCgo+ID4gPiA+IEEgZmV3IGRh
eXMgYWdvIFZsYWRpbWlyIHB1c2hlZCBmaXhlcyBmb3IgR1VJRCB0eXBlcy4gSSBob3BlIHRvZ2V0
aGVyCj4gPiA+ID4gd2l0aCB0aGlzIHBhdGNoIHNldCBhbGwga25vd24geDg2XzY0LCBhYXJjaDY0
IGFuZCBJQS02NCBFRkkgaXNzdWVzIGFyZQo+ID4gPiA+IGZpeGVkLiBTbywgZm9sa3MsIGluIHBh
cnRpY3VsYXIgVG9iaWFzLCBwbGVhc2UgdGVzdCB0aGUgbGF0ZXN0IEdSVUIKPiA+ID4gPiB1cHN0
cmVhbSBtYXN0ZXIgYnJhbmNoIHdpdGggdGhlc2UgcGF0Y2hlcyBvbiB0b3AuIEV2ZW4gaWYgdGhl
eSByZXF1aXJlCj4gPiA+ID4gc29tZSBtaW5vciBwb2xpc2hpbmcuIFdoZW4gZXZlcnl0aGluZyBp
cyBPSyB3ZSBjYW4gYXNzdW1lIGF0IGxlYXN0IHRoaXMKPiA+ID4gPiByZWxlYXNlIHJvYWRibG9j
ayBoYXMgYmVlbiBsaWZ0ZWQuLi4KPiA+ID4gVG9iaWFzIGFuZCBvdGhlciBmb2xrcywgcGluZz8g
SSB3b3VsZCByZWFsbHkgbG92ZSB0byBoZWFyIHNvbWV0aGluZyBmcm9tCj4gPiA+IHlvdSBzb29u
Li4uCj4gPiBQaW5nPyBJZiBJIGRvIG5vdCBoZWFyIGFueXRoaW5nIGZyb20geW91IGd1eXMgc29v
biBJIHdpbGwgYXNzdW1lCj4gPiBldmVyeXRoaW5nIHdvcmtzIGFzIGV4cGVjdGVkLCBtZXJnZSB0
aGVzZSBwYXRjaGVzIGFuZCBjdXQgdGhlIHJlbGVhc2UKPiA+IGJ5IHRoZSBlbmQgb2YgbmV4dCB3
ZWVrIG9yIHNvLi4uIFdlIGFyZSBsb25nIGJlaGluZCB0aGUgc2NoZWR1bGUuLi4KPiA+Cj4gPiBE
YW5pZWwKPgo+IEhpLAo+Cj4gc29ycnkgbXkgdXNlIGNhc2UgY2hhbmdlZCwgc28gSSBkb24ndCB1
c2UgYmxpIGFzIG1vZHVsZSBpbiB0aGUgaW5jbHVkZWQKPiBhcnJheSBhbnltb3JlLgoKTm8gd29y
cmllcy4gVGhhbmsgeW91IGZvciB1cGRhdGUhCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
