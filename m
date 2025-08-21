Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A908CA0EF8
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 13:48:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up5eY-0002kx-4C; Thu, 21 Aug 2025 09:48:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1up5eV-0002fv-RX
 for grub-devel@gnu.org; Thu, 21 Aug 2025 09:48:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1up5eR-0001J3-NE
 for grub-devel@gnu.org; Thu, 21 Aug 2025 09:48:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43502 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948803AblHUNsT (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 21 Aug 2025 15:48:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 21 Aug 2025 15:48:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Kancy Joe <kancy2333@outlook.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efi/console: treat scan_code 0x0102 (suspend) as enter.
Message-ID: <20250821134818.zubknge5aremwtcg@tomti.i.net-space.pl>
References: <SEZPR04MB6156E5141CDE6F90EDE12622A330A@SEZPR04MB6156.apcprd04.prod.outlook.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <SEZPR04MB6156E5141CDE6F90EDE12622A330A@SEZPR04MB6156.apcprd04.prod.outlook.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gVHVlLCBBdWcgMTksIDIwMjUgYXQgMTE6MTI6MDNQTSArMDgwMCwgS2FuY3kgSm9lIHdyb3Rl
Ogo+IFNvbWUgUXVhbGNvbW0tYmFzZWQgVUVGSSBwbGF0Zm9ybXMgb25seSBwcm92aWRlCj4gdm9s
dW1lIHVwLCB2b2x1bWUgZG93biwgYW5kIHBvd2VyIGtleXMuIFRoZSB2b2x1bWUga2V5cyBhcmUg
YWxyZWFkeSBtYXBwZWQgdG8KPiBTQ0FOX1VQIGFuZCBTQ0FOX0RPV04sIHdoaWxlIHRoZSBwb3dl
ciBrZXkgaXMgbWFwcGVkIHRvIFNDQU5fU1VTUEVORCAoc2Nhbl9jb2RlIDB4MDEwMikuCj4KPiBP
biBzdWNoIGRldmljZXMsIHRoZSBwb3dlciBrZXkgaXMgY29tbW9ubHkgdXNlZCBhcyB0aGUgIkVu
dGVyIiAoY29uZmlybSkgYnV0dG9uLAo+IHNpbmNlIG5vIGRlZGljYXRlZCBFbnRlciBrZXkgZXhp
c3RzLiBUaGlzIHBhdGNoIHRyZWF0cyBzY2FuX2NvZGUgMHgwMTAyCj4gYXMgRW50ZXIgdG8gaW1w
cm92ZSB1c2FiaWxpdHkgb24gdGhlc2UgcGxhdGZvcm1zLgo+Cj4gU2lnbmVkLW9mZi1ieTogS2Fu
Y3kgSm9lIDxrYW5jeTIzMzNAb3V0bG9vay5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
