Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50B94E7E63F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Sep 2023 14:46:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ql9Ke-00031s-1v; Tue, 26 Sep 2023 10:46:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ql9Kb-00030w-Ts
 for grub-devel@gnu.org; Tue, 26 Sep 2023 10:46:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ql9KZ-0006nZ-RG
 for grub-devel@gnu.org; Tue, 26 Sep 2023 10:46:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34766 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203446AbjIZOWO (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Sep 2023 16:22:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Sep 2023 16:22:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] util/grub-install-common: Print usable
 grub-mkimage command
Message-ID: <20230926142212.qacdotgmlitwyv3k@tomti.i.net-space.pl>
References: <cover.1695410939.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1695410939.git.development@efficientek.com>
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

T24gRnJpLCBTZXAgMjIsIDIwMjMgYXQgMDI6MzQ6MTZQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhpcyBmaXhlcyBhbiBpc3N1ZSB3aGVyZSBncnViLWluc3RhbGwgZG9lcyBub3Qg
cHJpbnQgYSBncnViLW1raW1hZ2UKPiBjb21tYW5kLCB3aGVuIHJ1bm5pbmcgaW4gdmVyYm9zZSBt
b3JlLCB0aGF0IGNhbiBiZSBydW4gYnkgZ3J1Yi1ta2ltYWdlLgo+IFNwZWNpZmljYWxseSwgLS1k
dGIgYW5kIC0tc2JhdCB3aWxsIG5vdCB0YWtlIGVtcHR5IHN0cmluZ3MgYXMgYXJndW1lbnRzLgo+
Cj4gY2hhbmdlcyBmcm9tIHYxOgo+ICAtIFNwbGl0IGludG8gdHdvIHBhdGNoZXMgdG8gbWFrZSBj
aGFuZ2VzIG1vcmUgY2xlYXIsIG5vIG90aGVyIGNvZGUgY2hhbmdlcwo+Cj4gR2xlbm4KPgo+IEds
ZW5uIFdhc2hidXJuICgyKToKPiAgIHV0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbjogTWlub3IgaW1w
cm92ZW1lbnRzIHRvIHByaW50aW5nIG9mCj4gICAgIGdydWItbWtpbWFnZSBjb21tYW5kCj4gICB1
dGlsL2dydWItaW5zdGFsbC1jb21tb246IFByaW50IHVzYWJsZSBncnViLW1raW1hZ2UgY29tbWFu
ZAoKRm9yIGJvdGggcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
