Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 946E0C5B543
	for <grub-devel@archiver.kernel.org>; Wed, 28 May 2025 14:05:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKHPU-0006sF-Gp; Wed, 28 May 2025 10:05:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKHPQ-0006rX-4N
 for grub-devel@gnu.org; Wed, 28 May 2025 10:05:32 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKHPH-0004GO-H1
 for grub-devel@gnu.org; Wed, 28 May 2025 10:05:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55752 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843058AblE1OFV (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 May 2025 16:05:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 May 2025 16:05:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, masayuki.moriyama@miraclelinux.com,
 andrea.biardi@viavisolutions.com
Subject: Re: [PATCH v3 0/2] Support dates outside of 1901..2038 range
Message-ID: <20250528140520.iheibgqjj5ba3t6r@tomti.i.net-space.pl>
References: <20250418145400.55884-1-adhamilt@gmail.com>
 <CA+04=DbauwBrFyQJSA0vDRHhLLQoeXkgnt_ATu=TZjyHmCB3gQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+04=DbauwBrFyQJSA0vDRHhLLQoeXkgnt_ATu=TZjyHmCB3gQ@mail.gmail.com>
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

T24gRnJpLCBNYXkgMjMsIDIwMjUgYXQgMDc6MjM6MzJBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEhlbGxvLAo+Cj4gSSB3YXMgd29uZGVyaW5nIGlmIHRoaXMgd2FzIHN0aWxsIG9u
IHRoZSByYWRhci4KClllcywgaXQgaXMgYnV0IGl0IGlzIG5vdCB0aGUgaGlnaGVzdCBwcmlvcml0
eS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
