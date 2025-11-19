Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA311CF58E6
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 20:28:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLomc-0000Wc-TY; Wed, 19 Nov 2025 15:28:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLomW-0000Tw-Sq
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:28:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLomP-00061L-48
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:27:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38502 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281380AblKSU1v (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Nov 2025 21:27:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Nov 2025 21:27:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/1] Check linker for --image-base support
Message-ID: <20251119202750.vic52pscy7jjthyp@tomti.i.net-space.pl>
References: <cover.1763512485.git.nvinson234@gmail.com>
 <cfd9b0f95bfcc91fb4e27059b2768468948068a1.1763512485.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cfd9b0f95bfcc91fb4e27059b2768468948068a1.1763512485.git.nvinson234@gmail.com>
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

T24gVHVlLCBOb3YgMTgsIDIwMjUgYXQgMDc6Mzg6MDdQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IEluIHNldmVyYWwgc2NlbmFyaW9zLCBjb25maWd1cmUgdGVzdHMgYXNzdW1lIGl0
J3Mgc2FmZSB0byB1c2UKPiAnLVdsLC1UdGV4dCw8YWRkcmVzcz4nLCBidXQgc3RhcnRpbmcgd2l0
aCBsZC5sbGQtMjEsIGJsaW5kbHkgdXNpbmcgdGhhdAo+IGZsYWcgbWF5IHJlc3VsdCBpbiBjb25m
aWd1cmUtdGVzdCBmYWlsdXJlcyBkdWUgdG8gbGQubGxkIGZhaWxpbmcgdG8KPiBsaW5rLiBUaGUg
ZmFpbHVyZSBpcyBiZWNhdXNlIGxkLmxsZC0yMSBubyBsb25nZXIgYWxsb3dzIHRoZSBzcGVjaWZp
ZWQKPiBhZGRyZXNzIGlzIGxlc3MgdGhhbiB0aGUgYmFzZSBhZGRyZXNzLgo+Cj4gSG93ZXZlciwg
bGQubGxkLTIxKyBhbmQgbGQuYmZkLTIuNDQrIGJvdGggcHJvdmlkZSBzdXBwb3J0IGZvciB0aGUK
PiAtLWltYWdlLWJhc2UgZmxhZyBtYWtpbmcgaXQgcHJlZmVyYWJsZSBvdmVyIHRoZSBvbGRlciBg
LVR0ZXh0YCBmbGFnLgo+Cj4gRml4ZXM6IDY3NjYyCj4gU2lnbmVkLW9mZi1ieTogTmljaG9sYXMg
Vmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
