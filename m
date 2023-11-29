Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A9F2C4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 19:43:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8QTE-0003y2-NY; Wed, 29 Nov 2023 14:43:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8QTD-0003xl-37
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:43:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8QTB-0001yZ-F1
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:43:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46348 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2209445AbjK2Tne (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 Nov 2023 20:43:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 Nov 2023 20:43:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, debian-ia64@lists.debian.org,
 Daniel Axtens <dja@axtens.net>, Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v2 0/3] Bli: fix hidden module dependency
Message-ID: <20231129194333.7ixzh7w5bdypxwqe@tomti.i.net-space.pl>
References: <20231115200802.563564-1-osteffen@redhat.com>
 <20231116135017.2gr33mlvnp7naypg@tomti.i.net-space.pl>
 <20231121150035.z2edy5vamkwnwna2@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231121150035.z2edy5vamkwnwna2@tomti.i.net-space.pl>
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

T24gVHVlLCBOb3YgMjEsIDIwMjMgYXQgMDQ6MDA6MzVQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgTm92IDE2LCAyMDIzIGF0IDAyOjUwOjE3UE0gKzAxMDAsIERhbmllbCBL
aXBlciB3cm90ZToKPiA+IEFkZGluZyBhIGZldyBmb2xrcyB3aG8gY2FuIGJlIGludGVyZXN0ZWQg
aW4gdGhpcyBwYXRjaCBzZXQuLi4KPiA+Cj4gPiBPbiBXZWQsIE5vdiAxNSwgMjAyMyBhdCAwOTow
Nzo1OVBNICswMTAwLCBPbGl2ZXIgU3RlZmZlbiB3cm90ZToKPiA+ID4gVGhlIGJsaSBtb2R1bGUg
aGFzIGEgaGlkZGVuL2ltcGxpY2l0IGRlcGVuZGVuY3kgb24gdGhlIHBhcnRfZ3B0IG1vZHVsZS4K
PiA+ID4gVGhlIHBhcnRfZ3B0IG1vZHVsZSBoYXMgdG8gYmUgbG9hZGVkIGJlZm9yZSB0aGUgYmxp
IG1vZHVsZS4KPiA+ID4gVGhpcyBkZXBlbmRlbmN5IGlzIG5vdCBwaWNrZWQgdXAgYXV0b21hdGlj
YWxseSBieSB0aGUgYnVpbGQgc3lzdGVtCj4gPiA+IGJlY2F1c2UgdGhlIGJsaSBtb2R1bGUgZG9l
cyBub3QgdXNlIGFueSBmdW5jdGlvbiBvZiBwYXJ0X2dwdC4gSXQganVzdAo+ID4gPiBleHBlY3Rz
IEdydWIgdG8gYmUgYWJsZSB0byBwYXJzZSBHUFQgZm9ybWF0dGVkIGRpc2tzLgo+ID4KPiA+IFBs
ZWFzZSBiZSBtb3JlIGNvbnNpc3RlbnQgYW5kIHVzZSBHUlVCIGluc3RlYWQgb2YgR3J1YiBvciBv
dGhlciBmb3Jtcwo+ID4gZXZlcnl3aGVyZS4KPiA+Cj4gPiBBZGRpdGlvbmFsbHksIHdlIGFyZSBt
aXNzaW5nIGV4dHJhX2RlcHMubHN0IGV4Y2VwdGlvbiBlbnRyeSBpbiAuZ2l0aWdub3JlLgo+ID4g
Q291bGQgeW91IGFkZCBpdD8KPiA+Cj4gPiA+IFRoaXMgc2VyaWVzIGludHJvZHVjZXMgYSBtZWNo
YW5pc20gdGhhdCBhbGxvd3Mgc3BlY2lmeWluZyBtb2R1bGUKPiA+ID4gZGVwZW5kZW5jaWVzIGV4
cGxpY2l0bHkgaW4gYSBuZXcgZmlsZSBjYWxsZWQgZXh0cmFfZGVwcy5sc3QuCj4gPiA+Cj4gPiA+
IEFuIGV4cGxpY2l0IGRlcGVuZGVuY3kgaXMgdGhlbiBhZGRlZCBmb3IgdGhlIGJsaSBtb2R1bGUg
b24gdGhlIHBhcnRfZ3B0Cj4gPiA+IG1vZHVsZSBhbmQgdGhlIGRvY3VtZW50YXRpb24gaXMgaW1w
cm92ZWQuCj4gPiA+Cj4gPiA+IENoYW5nZXMgc2luY2UgdjEgWzFdOgo+ID4gPiAtIHJlbmFtZSBl
eHBsaWNpdF9kZXBlbmRlbmNpZXMubHN0IC0+IGV4dHJhX2RlcHMubHN0Cj4gPiA+IC0gZXhwbGFp
biB3aGF0IGJsaSBkb2VzL3doeSBpdCBuZWVkcyBwYXJ0X2dwdCBpbiB0aGUgY29tbWl0IG1lc3Nh
Z2UKPiA+ID4gLSBhbmQgaW4gdGhlIG1vZHVsZSBkb2N1bWVudGF0aW9uIGFzIHdlbGwuCj4gPiA+
Cj4gPiA+IFsxXSBodHRwczovL21haWwuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8y
MDIzLTExL21zZzAwMDc3Lmh0bWwKPiA+ID4KPiA+ID4gT2xpdmVyIFN0ZWZmZW4gKDMpOgo+ID4g
PiAgIEFsbG93IGV4cGxpY2l0IG1vZHVsZSBkZXBlbmRlbmNpZXMKPiA+ID4gICBibGk6IEFkZCBl
eHBsaWNpdCBkZXBlbmRlbmN5IG9uIHRoZSBwYXJ0X2dwdCBtb2R1bGUKPiA+ID4gICBibGk6IElt
cHJvdmUgZG9jdW1lbnRhdGlvbgo+ID4KPiA+IE90aGVyd2lzZSBwYXRjaCBzZXQgTEdUTS4uLgo+
ID4KPiA+IEEgZmV3IGRheXMgYWdvIFZsYWRpbWlyIHB1c2hlZCBmaXhlcyBmb3IgR1VJRCB0eXBl
cy4gSSBob3BlIHRvZ2V0aGVyCj4gPiB3aXRoIHRoaXMgcGF0Y2ggc2V0IGFsbCBrbm93biB4ODZf
NjQsIGFhcmNoNjQgYW5kIElBLTY0IEVGSSBpc3N1ZXMgYXJlCj4gPiBmaXhlZC4gU28sIGZvbGtz
LCBpbiBwYXJ0aWN1bGFyIFRvYmlhcywgcGxlYXNlIHRlc3QgdGhlIGxhdGVzdCBHUlVCCj4gPiB1
cHN0cmVhbSBtYXN0ZXIgYnJhbmNoIHdpdGggdGhlc2UgcGF0Y2hlcyBvbiB0b3AuIEV2ZW4gaWYg
dGhleSByZXF1aXJlCj4gPiBzb21lIG1pbm9yIHBvbGlzaGluZy4gV2hlbiBldmVyeXRoaW5nIGlz
IE9LIHdlIGNhbiBhc3N1bWUgYXQgbGVhc3QgdGhpcwo+ID4gcmVsZWFzZSByb2FkYmxvY2sgaGFz
IGJlZW4gbGlmdGVkLi4uCj4KPiBUb2JpYXMgYW5kIG90aGVyIGZvbGtzLCBwaW5nPyBJIHdvdWxk
IHJlYWxseSBsb3ZlIHRvIGhlYXIgc29tZXRoaW5nIGZyb20KPiB5b3Ugc29vbi4uLgoKUGluZz8g
SWYgSSBkbyBub3QgaGVhciBhbnl0aGluZyBmcm9tIHlvdSBndXlzIHNvb24gSSB3aWxsIGFzc3Vt
ZQpldmVyeXRoaW5nIHdvcmtzIGFzIGV4cGVjdGVkLCBtZXJnZSB0aGVzZSBwYXRjaGVzIGFuZCBj
dXQgdGhlIHJlbGVhc2UKYnkgdGhlIGVuZCBvZiBuZXh0IHdlZWsgb3Igc28uLi4gV2UgYXJlIGxv
bmcgYmVoaW5kIHRoZSBzY2hlZHVsZS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
