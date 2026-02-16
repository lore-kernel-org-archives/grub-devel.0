Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0388E81A44
	for <grub-devel@archiver.kernel.org>; Mon, 16 Feb 2026 16:58:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vs1vd-0004yM-L6; Mon, 16 Feb 2026 11:58:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs1vb-0004wI-89
 for grub-devel@gnu.org; Mon, 16 Feb 2026 11:58:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs1vZ-0001YU-Ne
 for grub-devel@gnu.org; Mon, 16 Feb 2026 11:58:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35628 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278562AbmBPQ62 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Feb 2026 17:58:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Feb 2026 17:58:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 3/3] util/resolve.c: Save str[r]chr() ret val to const
 data ptr
Message-ID: <20260216165827.qicb3mvl7wugywtf@tomti.i.net-space.pl>
References: <cover.1771026876.git.nvinson234@gmail.com>
 <151558ba3abec32c3fc4efaad6fb85c27a8c7d6d.1771026876.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <151558ba3abec32c3fc4efaad6fb85c27a8c7d6d.1771026876.git.nvinson234@gmail.com>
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

T24gRnJpLCBGZWIgMTMsIDIwMjYgYXQgMDc6MTg6NTBQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IFdpdGggZ2xpYmMtMi40MyBpbXBsZW1lbnRpbmcgdGhlIEMyMyBzdGFuZGFyZCwg
c3RycmNocigpIGFuZCBzdHJjaHIoKQo+IG5vdyByZXR1cm4gJ2NvbnN0IGNoYXIgKicgd2hlbiBp
dHMgZmlyc3QgYWdydW1lbnQgaXMgJ2NvbnN0IGNoYXIgKicuCj4KPiBUaGUgZml4IGlzIHVwZGF0
ZSBhbGwgcG9pbnRlcnMgcmVjZWl2aW5nIHN0cnJjaHIoKSBhbmQgc3RyY2hyKCkncyByZXR1cm4K
PiB2YWx1ZXMgc28gdGhhdCB0aGV5IGFyZSBub3cgJ2NvbnN0IGNoYXIgKicgaW5zdGVhZCBvZiAn
Y2hhciAqJy4KPgo+IFNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBn
bWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
