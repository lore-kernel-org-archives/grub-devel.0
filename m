Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3DCA0C531DC
	for <grub-devel@archiver.kernel.org>; Fri, 16 Aug 2024 10:54:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seuaU-0008Vq-VI; Fri, 16 Aug 2024 06:53:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seuaT-0008VN-KO
 for grub-devel@gnu.org; Fri, 16 Aug 2024 06:53:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seuaR-00005Z-Ul
 for grub-devel@gnu.org; Fri, 16 Aug 2024 06:53:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42158 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2173365AbkHPKxh (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 16 Aug 2024 12:53:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 16 Aug 2024 12:53:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 08/25] asn1_test: changes for grub compatibility
Message-ID: <20240816105336.oij6v3quubtu3ic5@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-9-glin@suse.com>
 <20240814155214.nw7ztsz4avfipsrm@tomti.i.net-space.pl>
 <20240815064934.lt4dcltva7c6prou@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240815064934.lt4dcltva7c6prou@GaryLaptop>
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

T24gVGh1LCBBdWcgMTUsIDIwMjQgYXQgMDI6NDk6MzRQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NTI6MTRQTSArMDIwMCwgRGFuaWVsIEtpcGVy
IHdyb3RlOgo+ID4gT24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTg6NTFQTSArMDgwMCwgR2Fy
eSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiA+IERvIGEgZmV3IHRoaW5ncyB0byBtYWtl
IGFzbjEgdGVzdHMgY29tcGlsZSBhcyBwYXJ0IG9mIGdydWI6Cj4gPiA+Cj4gPiA+IC0gaW5jbHVk
ZSBhc24xX3Rlc3QuaCBvbmx5Cj4gPiA+Cj4gPiA+IC0gcmVuYW1lIHRoZSBtYWluIGZ1bmN0aW9u
cyB0byB0aGUgdGVzdCBuYW1lcwo+ID4gPgo+ID4gPiAtIHJlbW92ZSAndmVyYm9zZScgYW5kIHRo
ZSB1bm5lY2Vzc2FyeSBwcmludGYoKQo+ID4gPgo+ID4gPiAtIHByaW50IHRoZSBlcnJvciBtZXNz
YWdlcyB3aXRoIGdydWJfcHJpbnRmKCkKPiA+ID4KPiA+ID4gLSByZXR1cm4gZWl0aGVyIDAgb3Ig
MSB0byByZWZsZWN0IHRoZSByZXN1bHRzIG9mIHRoZSB0ZXN0cwo+ID4gPgo+ID4gPiAtIHJlcGxh
Y2UgdGhlIHN5c3RlbSBmdW5jdGlvbnMgd2l0aCBncnViIGZ1bmN0aW9ucywgZXg6IG1lbWNtcCgp
IC0+Cj4gPiA+ICAgZ3J1Yl9tZW1jbXAoKQo+ID4KPiA+IFdoZW4gSSBsb29rIGF0IHRoaXMgY29t
bWl0IG1lc3NhZ2UgSSB0aGluayB0aGlzIHBhdGNoIGNhbiBiZSBzcGxpdAo+ID4gZnVydGhlci4g
T0ssIHRoZSBsYXN0IGJ1bGxldCBjYW4gc3RheSBhcyBpcy4KPiA+Cj4gSSB3YXMgc3RydWdnbGlu
ZyBvbiB3aGV0aGVyIHRvIHNwbGl0IHRoaXMgcGF0Y2ggYmVjYXVzZSB0aGlzIHNlcmllcyBoYXMK
PiBncm93biBtdWNoIGJpZ2dlciB0aGFuIEkgdGhvdWdodC4gQmVzaWRlcywgdGhlIGNvdmVyaXR5
IGlzc3VlcyBhcmUgYWxsCgpJIGFtIE9LIHdpdGggbnVtYmVyIG9mIHBhdGNoZXMgdW50aWwgaXQg
aGFzIGdvb2QganVzdGlmaWNhdGlvbi4gSSB0aGluayBpdAppcyBtb3JlIGltcG9ydGFudCB0byBo
YXZlIHRoZSBwYXRjaGVzIHNwbGl0IGludG8gZGlzdGluY3QgbG9naWNhbCBwYXJ0cy4KCj4gYWJv
dXQgbGlidGFzbjEuIE1heWJlIGl0J3MgdGltZSB0byBicmVhayB0aGlzIHBhdGNoIHNlcmllcyBp
bnRvIHR3bzoKPiBsaWJ0YXNuMSBhbmQgdHBtMiwgc28gdGhhdCB3ZSBjYW4gZm9jdXMgb24gbGli
dGFzbjEsIGFuZCB0aGVuIHRwbTIuCgpJIGRvIG5vdCB0aGluayBzby4gVGhlIFRQTSB1bmxvY2sg
cGF0Y2hlcyBkZXBlbmQgb24gdGhlIGxpYnRhc24xIHBhdGNoZXMKYW5kIHRoZSBsaWJ0YXNuMSBw
YXRjaGVzIGFsb25lIGRvIG1ha2UgbXVjaCBzZW5zZS4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
