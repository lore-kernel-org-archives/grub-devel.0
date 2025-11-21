Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34937CF64B1
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 08:41:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMcrv-0006iE-Qp; Fri, 21 Nov 2025 20:56:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vMbm1-0000xZ-8u
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:46:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vMblr-00082a-Vy
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:46:43 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43316 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279216AblKUS2X (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Nov 2025 19:28:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Nov 2025 19:28:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH v4 0/4] Improve generating of LINGUAS
Message-ID: <20251121182821.sctm6czv3mibybal@tomti.i.net-space.pl>
References: <cover.1763664648.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1763664648.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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

T24gVGh1LCBOb3YgMjAsIDIwMjUgYXQgMTI6NTY6NDRQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gSSd2ZSBzZWVuIHNldmVyYWwgdGltZXMgYW5kIGJlbGlldmUgdGhhdCBxdWl0ZSBv
ZnRlbiBwZW9wbGUgYnVpbGRpbmcgR1JVQgo+IGZvcmdldCB0byBydW4gbGluZ3Vhcy5zaCB0byBk
b3dubG9hZCBhbmQgc2V0dXAgdGhlIGJ1aWxkIGZvciB0aGUgZXh0ZXJuYWwKPiB0cmFuc2xhdGlv
bnMuIFNvIG1ha2Ugc2V0dGluZyB1cCBMSU5HVUFTIGhhcHBlbiBieSBkZWZhdWx0IHdoZW4gcnVu
bmluZwo+IGJvb3RzdHJhcC4gSWYgYSB1c2VyIGRvZXMgbm90IHdhbnQgdG8gc2V0dXAgTElOR1VB
UyBpdCBjYW4gYmUgc2tpcHBlZCBieQo+IHJ1bm5pbmcgYm9vdHN0cmFwIHdpdGggdGhlIGV4aXN0
aW5nIC0tc2tpcC1wbyBhcmd1bWVudC4gSW4gZmFjdCwgYm9vdHN0cmFwCj4gYWxyZWFkeSBoYXMg
ZnVuY3Rpb25hbGl0eSB0aGF0IGF1dG9tYXRpY2FsbHkgZG93bmxvYWRzIGEgcHJvamVjdHMgdHJh
bnNsYXRpb25zLAo+IHNvIHN3aXRjaCB0byB1c2luZyB0aGF0IGluIHBhdGNoICMyLiBBbHNvIGl0
IGlzIG5lZWRlZCB0byBydW4gc29tZSBleHRyYSBjb2RlCj4gYmVjYXVzZSBib290c3RyYXAgd2ls
bCBub3QgYWRkIEdSVUIncyBhdXRvZ2VuZXJhdGVkIGxhbmd1YWdlcy4gSW4gcGF0Y2ggIzMKPiBz
aW1wbGlmeSB0aGUgTElOR1VBUyBnZW5lcmF0aW9uIGFuZCBwYXRjaCAjNCBmaXhlcyBhIGNvdXBs
ZSBpc3N1ZXMgaW4gdGhlCj4gSU5TVEFMTCB0aGF0IGlzIGRlcGVuZGVudCBvbiBwYXRjaCAjMS4K
Pgo+IHY0Ogo+ICAqIExpc3Qgd2dldCBhcyBhIHNvZnQgcmVxdWlyZW1lbnQgaW4gSU5TVEFMTAo+
Cj4gdjM6Cj4gICogRml4IGFuIGlzc3VlIHdoZXJlIGJhc2VuYW1lIGNvdWxkIGJlIGNhbGxlZCBi
eSB4YXJncyB3aXRoIG5vIGFyZ3VtZW50cwo+Cj4gdjI6Cj4gICogVGhlcmUgd2Fzbid0IGludGVu
dGlvbmFsbHkgYSB2MSwgYnV0IEkgYWNjaWRlbnRhbGx5IGNyZWF0ZWQgYSBwYXRjaAo+ICAgIHNl
cmllcywgYW5kIHRoZW4gSSByZWFsaXplZCB0aGF0IHBhdGNoICMyIGRlcGVuZHMgb24gcGF0Y2gg
IzEuCj4KPiBHbGVubgo+Cj4gR2xlbm4gV2FzaGJ1cm4gKDQpOgo+ICAgYm9vdHN0cmFwOiBSdW4g
bGluZ3Vhcy5zaCBpbiBib290c3RyYXAgZXBpbG9ndWUKPiAgIGJvb3RzdHJhcDogTWlncmF0ZSBs
aW5ndWFzLnNoIGludG8gYm9vdHN0cmFwLmNvbmYKPiAgIGJvb3RzdHJhcDogQ29uZGVuc2UgYW5k
IHNpbXBsaWZ5IExJTkdVQVMgZ2VuZXJhdGlvbgo+ICAgSU5TVEFMTDogRml4IGEgZ3JhbW1hdGlj
YWwgZXJyb3IKCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5p
ZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
