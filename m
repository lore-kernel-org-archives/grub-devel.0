Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE956D2F03F
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 14:48:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkkMj-0006Rw-VW; Tue, 27 Jan 2026 09:48:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vkkMe-0006P3-OF
 for grub-devel@gnu.org; Tue, 27 Jan 2026 09:48:24 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vkkMc-00088b-Qa
 for grub-devel@gnu.org; Tue, 27 Jan 2026 09:48:20 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52766 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2286159AbmA0OsP (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Jan 2026 15:48:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Jan 2026 15:48:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org, floppym@gentoo.org
Subject: Re: [PATCH 1/5] i386/pc/int.h: conditionally apply regparm attr.
Message-ID: <20260127144809.bwmcl2dhvlvaj4pz@tomti.i.net-space.pl>
References: <cover.1769419912.git.nvinson234@gmail.com>
 <05ecb61534f2aefab5d89fdbb7e99c273879e8c6.1769419912.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <05ecb61534f2aefab5d89fdbb7e99c273879e8c6.1769419912.git.nvinson234@gmail.com>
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

T24gTW9uLCBKYW4gMjYsIDIwMjYgYXQgMDY6NTk6MzJBTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IE1vZGVybiBjb21waWxlcnMgYXJlIGJlY29taW5nIG1vcmUgc3RyaWN0IGFuZCBh
cmUgc3RhcnRpbmcgdG8gd2FybiB3aGVuCj4gY2VydGFpbiBhdHRyaWJ1dHMgYXJlIGlnbm9yZWQu
IFRoZSByZWdwYXJhbSBhdHRyaWJ1dGUgaXMgc3VjaCBhbgo+IGF0dHJpYnV0ZS4KPgo+IFVwZGF0
ZSB0aGUgY29kZSBzbyB0aGUgcmVncGFyYW0gYXR0cmlidXRlIGlzIG9ubHkgYXBwbGVkIHdoZW4g
YnVpbGRpbmcKPiBhZ2FpbnN0IGkzODYgdGFyZ2V0cyBhcyB0aGF0IGlzIHRoZSBvbmx5IHNjZW5h
cmlvIHdoZW4gaXQgaXMgbm90Cj4gaWdub3JlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IE5pY2hvbGFz
IFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
