Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 722C3C4332F
	for <grub-devel@archiver.kernel.org>; Wed, 13 Dec 2023 20:24:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rDVmJ-0003Uy-6l; Wed, 13 Dec 2023 15:24:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rDVmG-0003UX-Uj
 for grub-devel@gnu.org; Wed, 13 Dec 2023 15:24:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rDVmF-00059P-Ee
 for grub-devel@gnu.org; Wed, 13 Dec 2023 15:24:20 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:32982 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2207849AbjLMUYN (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 Dec 2023 21:24:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 Dec 2023 21:24:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Subject: Re: [PATCH v2 1/3] efi: Initialize canary to non-zero value
Message-ID: <20231213202407.47iwp24tujvyfe5c@tomti.i.net-space.pl>
References: <cover.1702321396.git.development@efficientek.com>
 <a993f050ce895f761dd1cb5a2a89ffbe5cdd1911.1702321396.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <a993f050ce895f761dd1cb5a2a89ffbe5cdd1911.1702321396.git.development@efficientek.com>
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

T24gTW9uLCBEZWMgMTEsIDIwMjMgYXQgMDE6Mjc6NDhQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIGNhbmFyeSwgX19zdGFja19jaGtfZ3VhcmQsIGlzIGluIHRoZSBCU1MgYW5k
IHNvIHdpbGwgZ2V0IGluaXRpYWxpemVkIHRvCj4gemVybyBpZiBpdCBpcyBub3QgZXhwbGljaXRs
eSBpbml0aWFsaXplZC4gSWYgdGhlIFVFRkkgZmlybXdhcmUgZG9lcyBub3QKPiBzdXBwb3J0IHRo
ZSBSTkcgcHJvdG9jb2wsIHRoZW4gdGhlIGNhbmFyeSB3aWxsIG5vdCBiZSByYW5kb21pemVkIGFu
ZCB3aWxsCj4gYmUgemVyby4gVGhpcyBzZWVtcyBsaWtlIGEgcG9zc2libHkgZWFzaWVyIHZhbHVl
IHRvIHdyaXRlIGJ5IGFuIGF0dGFja2VyLgo+IEluaXRpYWxpemUgY2FuYXJ5IHRvIHN0YXRpYyBy
YW5kb20gYnl0ZXMsIHNvIHRoYXQgaXQgaXMgc3RpbGwgcmFuZG9tIHdoZW4KPiB0aGVyZSBpcyBu
byBSTkcgcHJvdG9jb2wuIFNldCBhdCBsZWFzdCBvbmUgYnl0ZSB0byBOVUxMIHRvIHByb3RlY3Qg
YWdhaW5zdAoKcy9OVUxML05VTC8/IElmIHllcyB0aGVuIHBsZWFzZSBmaXggb3RoZXIgcGxhY2Vz
IHRvby4KCj4gc3RyaW5nIGJ1ZmZlciBvdmVyZmxvdyBhdHRhY2tzLgoKSSB0aGluayBJIGNhbiBp
bWFnaW5lIGhvdyBpdCB3b3JrcyBidXQgaW5zdGVhZCBvZiBndWVzc2luZyBJIHdvdWxkCnByZWZl
ciB0byBoYXZlIHRoaXMgd3JpdHRlbiBkb3duIGluIHRoZSBjb21taXQgbWVzc2FnZS4KCkFkZGl0
aW9uYWxseSwgdG8gaGF2ZSBjb25zaXN0ZW50IGJlaGF2aW9yIG92ZXIgdGhlIGNvZGUgSSB3b3Vs
ZCB6ZXJvIG91dApoaWdoZXN0IG9yZGVyIGJ5dGUgd2hlbiB0aGV5IGNvbWUgZnJvbSBSTkcgdG9v
LgoKLi4uIGFuZCBpdCBzZWVtcyB0byBtZSB0aGlzIHdpbGwgbm90IHdvcmsgZm9yIGJpZyBlbmRp
YW4gQ1BVcy4KZ3J1Yl9iZV90b19jcHU2NF9jb21waWxlX3RpbWUoKT8KCkxhc3QgYnV0IG5vdCBs
ZWFzdCwgSSB0aGluayBpdCB3b3VsZCBiZSBuaWNlIHRvIGhhdmUgdGhpcyBmZWF0dXJlCmF2YWls
YWJsZSBvbiBub24tRUZJIHBsYXRmb3JtcyB0b28uIEl0IHdvdWxkIGhlbHAgdXMgZmFzdGVyIGRl
dGVjdAp2YXJpb3VzIG92ZXJ3cml0ZXMgaW4gdGhlIGNvZGUgd2hpY2ggbWF5IHNsaXAgdGhyb3Vn
aCBjcmFja3MuCgpBbnl3YXksIEkgd291bGQgd2FudCB0byBoYXZlIHRoaXMgcGF0Y2ggc2V0IGlu
IHRoZSByZWxlYXNlLiBTbywgcGxlYXNlCmFkZHJlc3MgZmlyc3QgdHdvIGNvbW1lbnRzIEFTQVAg
KGlmIG5vdGhpbmcgYmxvd3MgdXAgYWdhaW4gSSB3YW50IHRvCmN1dCB0aGUgcmVsZWFzZSBhdCB0
aGUgYmVnZ2luZyBvZiBuZXh0IHdlZWspLiBUaGUgb3RoZXIgdHdvIHRoaW5ncyBjYW4KYmUgYWRk
cmVzc2VkIGFmdGVyIHRoZSByZWxlYXNlLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
