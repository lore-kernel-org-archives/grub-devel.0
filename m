Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1510FD58D76
	for <grub-devel@archiver.kernel.org>; Mon, 25 Nov 2024 18:26:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFdn8-0008NT-3s; Mon, 25 Nov 2024 13:26:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tFdn5-0008Mr-2Q
 for grub-devel@gnu.org; Mon, 25 Nov 2024 13:26:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tFdn3-0007FK-7K
 for grub-devel@gnu.org; Mon, 25 Nov 2024 13:26:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44830 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2247746AbkKYS02 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 25 Nov 2024 19:26:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 25 Nov 2024 19:26:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: Scottie Shore <scottie.shore@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/4 v11] disk/lvm: Remove unused cache_pool
Message-ID: <20241125182627.chwaty5xfmycykk5@tomti.i.net-space.pl>
References: <CAOCpoWdvSJ8MmLq41Q_JjMv8c-3b9N5D8kNVk5s1n+om3gvQbA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWdvSJ8MmLq41Q_JjMv8c-3b9N5D8kNVk5s1n+om3gvQbA@mail.gmail.com>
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

T24gTW9uLCBOb3YgMTEsIDIwMjQgYXQgMDE6MzM6MThQTSAtMDUwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IGNhY2hlX3Bvb2wgaXMgbmV2ZXIgcmVhZCBvciB1c2VkLCByZW1vdmUgaXQK
Pgo+IFNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNv
bT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
