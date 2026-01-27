Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC853D2FEC0
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 17:24:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkmne-00073n-8u; Tue, 27 Jan 2026 12:24:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vkmnd-00070x-0k
 for grub-devel@gnu.org; Tue, 27 Jan 2026 12:24:21 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vkmnb-0007fh-D5
 for grub-devel@gnu.org; Tue, 27 Jan 2026 12:24:20 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52964 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279776AbmA0RYQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Jan 2026 18:24:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Jan 2026 18:24:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org, floppym@gentoo.org
Subject: Re: [PATCH 5/5] configure: drop -Ttext checks for i386-pc
Message-ID: <20260127172415.6e2g2apdnp4xd4ax@tomti.i.net-space.pl>
References: <cover.1769419912.git.nvinson234@gmail.com>
 <bb475c26c750b1a433ffc81523cf598da7aa45af.1769419912.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb475c26c750b1a433ffc81523cf598da7aa45af.1769419912.git.nvinson234@gmail.com>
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

T24gTW9uLCBKYW4gMjYsIDIwMjYgYXQgMDY6NTk6MzZBTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IFRoZSBpMzg2LXBjIHRhcmdldCBub3cgdXNlcyBhIGxpbmtlciBzY3JpcHQsIHNv
IC1UdGV4dCBpcyBubyBsb25nZXIKPiByZXF1aXJlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IE5pY2hv
bGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkFuZCB5b3UgY2FuIGlnbm9yZSBteSBjb21t
ZW50IFdSVCAiPSIgYW5kICIsIiBpbiBwYXRjaCAjMiByZXZpZXcuCk5vdyBJIHVuZGVyc3RhbmQg
dGhlIHJlYXNvbi4gVGhvdWdoIEkgdGhpbmsgaXQgc2hvdWxkIGJlIGV4cGxhaW5lZCBpbgp0aGUg
Y29tbWl0IG1lc3NhZ2Ugb2YgIzIuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
