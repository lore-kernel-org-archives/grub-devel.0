Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DB8AC71153
	for <grub-devel@archiver.kernel.org>; Tue, 29 Aug 2023 14:44:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qazwm-00024T-K8; Tue, 29 Aug 2023 10:44:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qazwj-00022b-HL
 for grub-devel@gnu.org; Tue, 29 Aug 2023 10:43:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qazwf-0003as-HC
 for grub-devel@gnu.org; Tue, 29 Aug 2023 10:43:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43922 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193696AbjH2Onl (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 29 Aug 2023 16:43:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 29 Aug 2023 16:43:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Subject: Re: [PATCH v2 0/2] Fix documentation issues reported by Olaf
Message-ID: <20230829144339.6l6hdls32qve4h4b@tomti.i.net-space.pl>
References: <cover.1692728553.git.development@efficientek.com>
 <20230824110249.3b19f52c.olaf@aepfle.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230824110249.3b19f52c.olaf@aepfle.de>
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

T24gVGh1LCBBdWcgMjQsIDIwMjMgYXQgMTE6MDI6NDlBTSArMDIwMCwgT2xhZiBIZXJpbmcgd3Jv
dGU6Cj4gVHVlLCAyMiBBdWcgMjAyMyAxMzoyNjoyNyAtMDUwMCBHbGVubiBXYXNoYnVybiA8ZGV2
ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPjoKPgo+ID4gT2xhZiwgd291bGQgeW91IHNlZSBpZiB0
aGlzIHVwZGF0ZWQgcGF0Y2ggc2VyaWVzIGZpeGVzIHlvdXIgaXNzdWVzPwo+Cj4gWWVzLCB0aGlz
IGZpeGVzIGJ1aWxkaW5nIHRoZSBkb2N1bWVudGF0aW9uIGluIFNMRTEyU1A1LiBUaGFua3MuCgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCk9sYWYs
IG1heSBJIGFkZCAiVGVzdGVkLWJ5IiBvbiB5b3VyIGJlaGFsZj8KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
