Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C781BEEAA40
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 14:27:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgnIq-0003kr-Fc; Thu, 14 Sep 2023 10:26:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgnIn-0003kY-BZ
 for grub-devel@gnu.org; Thu, 14 Sep 2023 10:26:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgnIk-0005qw-LZ
 for grub-devel@gnu.org; Thu, 14 Sep 2023 10:26:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35578 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193420AbjINO0i (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Sep 2023 16:26:38 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Sep 2023 16:26:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] LoongArch: Eliminate cmodel compilation warnings
Message-ID: <20230914142636.wt3efxoco2i43mxv@tomti.i.net-space.pl>
References: <20230824130400.5851-1-wuxiaotian@loongson.cn>
 <20230829143909.6jafq6czvy572ajc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230829143909.6jafq6czvy572ajc@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCBBdWcgMjksIDIwMjMgYXQgMDQ6Mzk6MDlQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgQXVnIDI0LCAyMDIzIGF0IDA5OjA0OjAxUE0gKzA4MDAsIFhpYW90aWFu
IFd1IHdyb3RlOgo+ID4gSW4gdGhlIGNvbmZpZ3VyZSBwaGFzZSwgdGhlICItbWNtb2RlbD1sYXJn
ZSIgQ0ZMQUdTIHBhc3NlZCB0aGUgdGVzdCwgYnV0Cj4gPiBiZWNhdXNlIGl0IGhhcyBub3QgYmVl
biBpbXBsZW1lbnRlZCBpbiBnY2MsIHRoZSBmb2xsb3dpbmcgd2FybmluZyB3aWxsIGFwcGVhcgo+
ID4gd2hlbiBjb21waWxpbmc6Cj4gPgo+ID4gICAgIGdjYzogd2FybmluZzogJ2xhcmdlJyBpcyBu
b3Qgc3VwcG9ydGVkLCBub3cgY21vZGVsIGlzIHNldCB0byAnbm9ybWFsJwo+Cj4gTWlzc2luZyBT
aWduZWQtb2ZmLWJ5LiBJIGNhbiBhZGQgaXQgb24geW91ciBiZWhhbGYgaWYgeW91IGFyZSBPSyB3
aXRoIGl0LgoKUGluZz8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
