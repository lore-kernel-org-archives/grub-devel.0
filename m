Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7448BC27C43
	for <grub-devel@archiver.kernel.org>; Wed, 29 May 2024 14:39:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCKS3-0004Jd-UG; Wed, 29 May 2024 10:38:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sCKS1-0004J5-Ed
 for grub-devel@gnu.org; Wed, 29 May 2024 10:38:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sCKRz-00027w-Ms
 for grub-devel@gnu.org; Wed, 29 May 2024 10:38:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46770 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S79165AbkE2Oir (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 May 2024 16:38:47 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 May 2024 16:38:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/5] Import b64dec from gpg-error
Message-ID: <20240529143846.oibxyh4lhvs7ocra@tomti.i.net-space.pl>
References: <20240524173007.988-1-phcoder@gmail.com>
 <20240524173007.988-2-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240524173007.988-2-phcoder@gmail.com>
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

V2h5IHRoaXMgZmlsZSBpcyBuZWVkZWQ/IEZyb20gd2hpY2ggR1BHIHZlcnNpb24gdGhpcyBmaWxl
IGNvbWUgZnJvbT8KQW5kIG1pc3NpbmcgU09CLi4uCgpPbiBGcmksIE1heSAyNCwgMjAyNCBhdCAw
ODozMDowM1BNICswMzAwLCBWbGFkaW1pciBTZXJiaW5lbmtvIHdyb3RlOgo+IC0tLQo+ICBncnVi
LWNvcmUvbGliL2I2NGRlYy5jIHwgMjkzICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAyOTMgaW5zZXJ0aW9ucygrKQo+ICBjcmVhdGUg
bW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9iNjRkZWMuYwoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
