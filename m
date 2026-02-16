Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A735E81A44
	for <grub-devel@archiver.kernel.org>; Mon, 16 Feb 2026 16:57:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vs1uc-0002x0-Cx; Mon, 16 Feb 2026 11:57:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs1u5-0002Mu-Aq
 for grub-devel@gnu.org; Mon, 16 Feb 2026 11:57:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs1u4-0001YU-1B
 for grub-devel@gnu.org; Mon, 16 Feb 2026 11:56:57 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35626 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278562AbmBPQ4x (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Feb 2026 17:56:53 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Feb 2026 17:56:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/3] util/probe.c: save strrchr() ret val to const data
 ptr.
Message-ID: <20260216165652.jzvz72kbn722g4ao@tomti.i.net-space.pl>
References: <cover.1771026876.git.nvinson234@gmail.com>
 <8402efc00344f90223b91b7a660e15c064de227c.1771026876.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <8402efc00344f90223b91b7a660e15c064de227c.1771026876.git.nvinson234@gmail.com>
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

T24gRnJpLCBGZWIgMTMsIDIwMjYgYXQgMDc6MTg6NDRQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IFdpdGggZ2xpYmMtMi40MyBpbXBsZW1lbnRpbmcgdGhlIEMyMyBzdGFuZGFyZCwg
c3RycmNocigpIG5vdyByZXR1cm5zCj4gJ2NvbnN0IGNoYXIgKicgd2hlbiBpdHMgZmlyc3QgYWdy
dW1lbnQgaXMgJ2NvbnN0IGNoYXIgKicuCj4KPiBUaGUgZml4IGlzIHVwZGF0ZSBhbGwgcG9pbnRl
cnMgcmVjZWl2aW5nIHN0cnJjaHIoKSdzIHJldHVybiB2YWx1ZSBzbwo+IHRoYXQgdGhleSBhcmUg
bm93ICdjb25zdCBjaGFyIConIGluc3RlYWQgb2YgJ2NoYXIgKicuCj4KPiBTaWduZWQtb2ZmLWJ5
OiBOaWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
