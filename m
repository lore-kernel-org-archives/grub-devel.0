Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 713DCC71153
	for <grub-devel@archiver.kernel.org>; Tue, 29 Aug 2023 14:39:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qazsJ-00072q-E2; Tue, 29 Aug 2023 10:39:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qazsE-0006yw-46
 for grub-devel@gnu.org; Tue, 29 Aug 2023 10:39:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qazsA-0001gK-8Q
 for grub-devel@gnu.org; Tue, 29 Aug 2023 10:39:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43918 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2199969AbjH2OjK (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 29 Aug 2023 16:39:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 29 Aug 2023 16:39:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] LoongArch: Eliminate cmodel compilation warnings
Message-ID: <20230829143909.6jafq6czvy572ajc@tomti.i.net-space.pl>
References: <20230824130400.5851-1-wuxiaotian@loongson.cn>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230824130400.5851-1-wuxiaotian@loongson.cn>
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

T24gVGh1LCBBdWcgMjQsIDIwMjMgYXQgMDk6MDQ6MDFQTSArMDgwMCwgWGlhb3RpYW4gV3Ugd3Jv
dGU6Cj4gSW4gdGhlIGNvbmZpZ3VyZSBwaGFzZSwgdGhlICItbWNtb2RlbD1sYXJnZSIgQ0ZMQUdT
IHBhc3NlZCB0aGUgdGVzdCwgYnV0Cj4gYmVjYXVzZSBpdCBoYXMgbm90IGJlZW4gaW1wbGVtZW50
ZWQgaW4gZ2NjLCB0aGUgZm9sbG93aW5nIHdhcm5pbmcgd2lsbCBhcHBlYXIKPiB3aGVuIGNvbXBp
bGluZzoKPgo+ICAgICBnY2M6IHdhcm5pbmc6ICdsYXJnZScgaXMgbm90IHN1cHBvcnRlZCwgbm93
IGNtb2RlbCBpcyBzZXQgdG8gJ25vcm1hbCcKCk1pc3NpbmcgU2lnbmVkLW9mZi1ieS4gSSBjYW4g
YWRkIGl0IG9uIHlvdXIgYmVoYWxmIGlmIHlvdSBhcmUgT0sgd2l0aCBpdC4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
