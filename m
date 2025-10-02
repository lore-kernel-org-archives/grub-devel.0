Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57726CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 12:22:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4IJe-00006f-9d; Thu, 02 Oct 2025 08:21:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4IJc-0008Tk-EI
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:21:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4IJL-000175-TJ
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:21:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59850 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278124AblJBMVX (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 14:21:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 14:21:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Dave Vasilevsky <dave@vasilevsky.ca>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] hfsplus: Allow reading files created by Mac OS 9
Message-ID: <20251002122122.3anl7k777cxvip34@tomti.i.net-space.pl>
References: <20251001210349.802717-1-dave@vasilevsky.ca>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251001210349.802717-1-dave@vasilevsky.ca>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBPY3QgMDEsIDIwMjUgYXQgMDU6MDM6NDhQTSAtMDQwMCwgRGF2ZSBWYXNpbGV2c2t5
IHdyb3RlOgo+IFRoZSBgcGVybWlzc2lvbnNgIGZpZWxkIG9mIGhmc3BsdXMgZmlsZXMgaXMgb25s
eSB1c2VkIGJ5IE1hYyBPUyBYLiBUaGlzCj4gY2F1c2VzIEdydWIgdG8gc2tpcCByZWFkaW5nIGZp
bGVzIGNyZWF0ZWQgYnkgTWFjIE9TIDksIHNpbmNlIHRoZWlyCj4gZmlsZSBtb2RlIGlzIHJlYWQg
YXMgdW5rbm93bi4gSW5zdGVhZCwgYXNzdW1lIGZpbGVzIHdpdGggemVybyBtb2RlCj4gYXJlIHJl
Z3VsYXIgZmlsZXMuCj4KPiBGcm9tIFRlY2hub3RlIDExNTA6ICJUaGUgdHJhZGl0aW9uYWwgTWFj
IE9TIGltcGxlbWVudGF0aW9uIG9mIEhGUyBQbHVzCj4gZG9lcyBub3QgdXNlIHRoZSBwZXJtaXNz
aW9ucyBmaWVsZC4gRmlsZXMgY3JlYXRlZCBieSB0cmFkaXRpb25hbCBNYWMgT1MKPiBoYXZlIHRo
ZSBlbnRpcmUgZmllbGQgc2V0IHRvIDAuIgoKRXhjZXB0IG1pc3NpbmcgU09CIHBhdGNoIExHVE0u
IEkgY2FuIGFkZCBTaWduZWQtb2ZmLWJ5IG9uIHlvdXIgYmVoYWxmIGlmCnlvdSBhcmUgT0sgd2l0
aCBpdC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
