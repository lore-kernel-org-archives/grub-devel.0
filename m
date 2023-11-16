Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 366E1C54FB9
	for <grub-devel@archiver.kernel.org>; Thu, 16 Nov 2023 13:50:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3clN-0000rl-Bm; Thu, 16 Nov 2023 08:50:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r3clF-0000pO-DP
 for grub-devel@gnu.org; Thu, 16 Nov 2023 08:50:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r3clD-0007Ke-JM
 for grub-devel@gnu.org; Thu, 16 Nov 2023 08:50:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41330 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206628AbjKPNuU (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Nov 2023 14:50:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Nov 2023 14:50:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, debian-ia64@lists.debian.org,
 Daniel Axtens <dja@axtens.net>, Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v2 0/3] Bli: fix hidden module dependency
Message-ID: <20231116135017.2gr33mlvnp7naypg@tomti.i.net-space.pl>
References: <20231115200802.563564-1-osteffen@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231115200802.563564-1-osteffen@redhat.com>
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

QWRkaW5nIGEgZmV3IGZvbGtzIHdobyBjYW4gYmUgaW50ZXJlc3RlZCBpbiB0aGlzIHBhdGNoIHNl
dC4uLgoKT24gV2VkLCBOb3YgMTUsIDIwMjMgYXQgMDk6MDc6NTlQTSArMDEwMCwgT2xpdmVyIFN0
ZWZmZW4gd3JvdGU6Cj4gVGhlIGJsaSBtb2R1bGUgaGFzIGEgaGlkZGVuL2ltcGxpY2l0IGRlcGVu
ZGVuY3kgb24gdGhlIHBhcnRfZ3B0IG1vZHVsZS4KPiBUaGUgcGFydF9ncHQgbW9kdWxlIGhhcyB0
byBiZSBsb2FkZWQgYmVmb3JlIHRoZSBibGkgbW9kdWxlLgo+IFRoaXMgZGVwZW5kZW5jeSBpcyBu
b3QgcGlja2VkIHVwIGF1dG9tYXRpY2FsbHkgYnkgdGhlIGJ1aWxkIHN5c3RlbQo+IGJlY2F1c2Ug
dGhlIGJsaSBtb2R1bGUgZG9lcyBub3QgdXNlIGFueSBmdW5jdGlvbiBvZiBwYXJ0X2dwdC4gSXQg
anVzdAo+IGV4cGVjdHMgR3J1YiB0byBiZSBhYmxlIHRvIHBhcnNlIEdQVCBmb3JtYXR0ZWQgZGlz
a3MuCgpQbGVhc2UgYmUgbW9yZSBjb25zaXN0ZW50IGFuZCB1c2UgR1JVQiBpbnN0ZWFkIG9mIEdy
dWIgb3Igb3RoZXIgZm9ybXMKZXZlcnl3aGVyZS4KCkFkZGl0aW9uYWxseSwgd2UgYXJlIG1pc3Np
bmcgZXh0cmFfZGVwcy5sc3QgZXhjZXB0aW9uIGVudHJ5IGluIC5naXRpZ25vcmUuCkNvdWxkIHlv
dSBhZGQgaXQ/Cgo+IFRoaXMgc2VyaWVzIGludHJvZHVjZXMgYSBtZWNoYW5pc20gdGhhdCBhbGxv
d3Mgc3BlY2lmeWluZyBtb2R1bGUKPiBkZXBlbmRlbmNpZXMgZXhwbGljaXRseSBpbiBhIG5ldyBm
aWxlIGNhbGxlZCBleHRyYV9kZXBzLmxzdC4KPgo+IEFuIGV4cGxpY2l0IGRlcGVuZGVuY3kgaXMg
dGhlbiBhZGRlZCBmb3IgdGhlIGJsaSBtb2R1bGUgb24gdGhlIHBhcnRfZ3B0Cj4gbW9kdWxlIGFu
ZCB0aGUgZG9jdW1lbnRhdGlvbiBpcyBpbXByb3ZlZC4KPgo+IENoYW5nZXMgc2luY2UgdjEgWzFd
Ogo+IC0gcmVuYW1lIGV4cGxpY2l0X2RlcGVuZGVuY2llcy5sc3QgLT4gZXh0cmFfZGVwcy5sc3QK
PiAtIGV4cGxhaW4gd2hhdCBibGkgZG9lcy93aHkgaXQgbmVlZHMgcGFydF9ncHQgaW4gdGhlIGNv
bW1pdCBtZXNzYWdlCj4gLSBhbmQgaW4gdGhlIG1vZHVsZSBkb2N1bWVudGF0aW9uIGFzIHdlbGwu
Cj4KPiBbMV0gaHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAy
My0xMS9tc2cwMDA3Ny5odG1sCj4KPiBPbGl2ZXIgU3RlZmZlbiAoMyk6Cj4gICBBbGxvdyBleHBs
aWNpdCBtb2R1bGUgZGVwZW5kZW5jaWVzCj4gICBibGk6IEFkZCBleHBsaWNpdCBkZXBlbmRlbmN5
IG9uIHRoZSBwYXJ0X2dwdCBtb2R1bGUKPiAgIGJsaTogSW1wcm92ZSBkb2N1bWVudGF0aW9uCgpP
dGhlcndpc2UgcGF0Y2ggc2V0IExHVE0uLi4KCkEgZmV3IGRheXMgYWdvIFZsYWRpbWlyIHB1c2hl
ZCBmaXhlcyBmb3IgR1VJRCB0eXBlcy4gSSBob3BlIHRvZ2V0aGVyCndpdGggdGhpcyBwYXRjaCBz
ZXQgYWxsIGtub3duIHg4Nl82NCwgYWFyY2g2NCBhbmQgSUEtNjQgRUZJIGlzc3VlcyBhcmUKZml4
ZWQuIFNvLCBmb2xrcywgaW4gcGFydGljdWxhciBUb2JpYXMsIHBsZWFzZSB0ZXN0IHRoZSBsYXRl
c3QgR1JVQgp1cHN0cmVhbSBtYXN0ZXIgYnJhbmNoIHdpdGggdGhlc2UgcGF0Y2hlcyBvbiB0b3Au
IEV2ZW4gaWYgdGhleSByZXF1aXJlCnNvbWUgbWlub3IgcG9saXNoaW5nLiBXaGVuIGV2ZXJ5dGhp
bmcgaXMgT0sgd2UgY2FuIGFzc3VtZSBhdCBsZWFzdCB0aGlzCnJlbGVhc2Ugcm9hZGJsb2NrIGhh
cyBiZWVuIGxpZnRlZC4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
