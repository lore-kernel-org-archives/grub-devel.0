Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D12CCC54E49
	for <grub-devel@archiver.kernel.org>; Thu, 29 Feb 2024 18:01:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfkj4-0001UW-Gb; Thu, 29 Feb 2024 13:01:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rfkj2-0001TH-Tf
 for grub-devel@gnu.org; Thu, 29 Feb 2024 13:01:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rfkj1-0007K1-Or
 for grub-devel@gnu.org; Thu, 29 Feb 2024 13:01:44 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49468 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2128827AbkB2SBn (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 29 Feb 2024 19:01:43 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 29 Feb 2024 19:01:42 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: development@efficientek.com, grub-devel@gnu.org,
 hsiangkao@linux.alibaba.com
Subject: Re: [PATCH v4 rebased 2/2] fs/erofs: Add tests for EROFS in
 grub-fs-tester
Message-ID: <20240229180142.bs2wng6hwlcrfusq@tomti.i.net-space.pl>
References: <20240219062238.285667-1-zhaoyifan@sjtu.edu.cn>
 <20240219062238.285667-2-zhaoyifan@sjtu.edu.cn>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240219062238.285667-2-zhaoyifan@sjtu.edu.cn>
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

T24gTW9uLCBGZWIgMTksIDIwMjQgYXQgMDI6MjI6MjRQTSArMDgwMCwgWWlmYW4gWmhhbyB3cm90
ZToKPiBJbiB0aGlzIHBhdGNoLCB0aHJlZSB0ZXN0cyBvZiBFUk9GUyBhcmUgaW50cm9kdWNlZCBh
bmQgdGhleSBjb3Zlcgo+IGNvbXBhY3QsIGV4dGVuZGVkIGFuZCBjaHVuay1iYXNlZCBpbm9kZXMs
IHJlc3BlY3RpdmVseS4KPgo+IFNpZ25lZC1vZmYtYnk6IFlpZmFuIFpoYW8gPHpoYW95aWZhbkBz
anR1LmVkdS5jbj4KCkxHVE0uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
