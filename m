Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C1B51CD484E
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 21:59:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJIsX-0003NG-BK; Wed, 12 Nov 2025 16:59:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJIJM-0001mM-MP
 for grub-devel@gnu.org; Wed, 12 Nov 2025 16:23:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJIJL-00054q-BT
 for grub-devel@gnu.org; Wed, 12 Nov 2025 16:23:28 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51768 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2275061AblKLVXZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Nov 2025 22:23:25 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Nov 2025 22:23:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 0/4] EROFS test fixes and improvements
Message-ID: <20251112212324.e7o6twwxv2pbfwh7@tomti.i.net-space.pl>
References: <cover.1762746714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1762746714.git.development@efficientek.com>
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

T24gU3VuLCBOb3YgMDksIDIwMjUgYXQgMDk6NTY6MjhQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gdjIgdXBkYXRlczoKPiAgKiBUaGUgZmlyc3QgcGF0Y2ggd2FzIGZyb20gdGhlIHdy
b25nIGJyYW5jaCBhbmQgbmVlZGVkIHRvIGJlIG1vZGlmaWVkLgo+Cj4gR2xlbm4KPgo+IEdsZW5u
IFdhc2hidXJuICg0KToKPiAgIHRlc3RzL2Vyb2ZzX3Rlc3Q6IEZpeCBta2ZzLmVyb2ZzIHZlcnNp
b24gdGVzdCB0byBub3QgdXNlIHByb2Nlc3MKPiAgICAgc3Vic3RpdHV0aW9uIGJhc2hpc20KPiAg
IHRlc3RzL2Vyb2ZzX3Rlc3Q6IFJlbW92ZSByb290IGNoZWNrCj4gICB0ZXN0cy9lcm9mc190ZXN0
OiBEaXNhYmxlIGZpbGV0aW1lIGNoZWNrIGZvciBlcm9mc19jb21wYWN0Cj4gICB0ZXN0cy9lcm9m
c190ZXN0OiBJbXByb3ZlIGFjY3VyYWN5IG9mIEZTVElNRSBjaGVjawoKRm9yIGFsbCBidXQgZmly
c3Qgb25lIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
Pi4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
