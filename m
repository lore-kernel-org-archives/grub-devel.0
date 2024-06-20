Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8CCDAC27C79
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 12:22:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKGni-0003OP-Ol; Thu, 20 Jun 2024 08:22:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sKGnV-0003NS-Ou
 for grub-devel@gnu.org; Thu, 20 Jun 2024 08:21:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sKGnU-0007tC-B8
 for grub-devel@gnu.org; Thu, 20 Jun 2024 08:21:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35506 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2228201AbkFTMVo (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Jun 2024 14:21:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Jun 2024 14:21:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: development@efficientek.com, hsiangkao@linux.alibaba.com,
 phcoder@gmail.com, dja@axtens.net, zhangboyang.id@gmail.com,
 daniel.kiper@oracle.com, grub-devel@gnu.org
Subject: Re: [PATCH] fs/erofs: Fix EROFS label tests in grub-fs-tester
Message-ID: <20240620122143.gvgu3t7admtsx2r3@tomti.i.net-space.pl>
References: <20240612072841.2815411-1-zhaoyifan@sjtu.edu.cn>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612072841.2815411-1-zhaoyifan@sjtu.edu.cn>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDM6Mjg6NDFQTSArMDgwMCwgWWlmYW4gWmhhbyB3cm90
ZToKPiBta2ZzLmVyb2ZzIHdpdGggdmVyc2lvbiA8IDEuNiBkb2VzIG5vdCBzdXBwb3J0IHRoZSAt
TCBvcHRpb24uCj4gTGV0J3MgZGV0ZWN0IHRoZSB2ZXJzaW9uIG9mIG1rZnMuZXJvZnMgYW5kIHNr
aXAgdGhlIGxhYmVsIHRlc3RzCj4gaWYgaXQgaXMgbm90IHN1cHBvcnRlZC4KPgo+IFNpZ25lZC1v
ZmYtYnk6IFlpZmFuIFpoYW8gPHpoYW95aWZhbkBzanR1LmVkdS5jbj4KClJldmlld2VkLWJ5OiBE
YW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
