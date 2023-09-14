Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81CE6EEAA40
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 14:23:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgnFC-0002Kv-GZ; Thu, 14 Sep 2023 10:22:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgnFA-0002Km-Q2
 for grub-devel@gnu.org; Thu, 14 Sep 2023 10:22:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgnF9-0005qw-7o
 for grub-devel@gnu.org; Thu, 14 Sep 2023 10:22:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35570 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2202161AbjINOWc (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Sep 2023 16:22:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Sep 2023 16:22:27 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Anthony PERARD <anthony.perard@citrix.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] templates/linux_xen: Fix XSM entries generation
Message-ID: <20230914142227.2yzetj5nmlcrb3y2@tomti.i.net-space.pl>
References: <20230911134345.31253-1-anthony.perard@citrix.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230911134345.31253-1-anthony.perard@citrix.com>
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

T24gTW9uLCBTZXAgMTEsIDIwMjMgYXQgMDI6NDM6NDVQTSArMDEwMCwgQW50aG9ueSBQRVJBUkQg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gSXQgdHVybnMgb3V0IHRoYXQgc2V0dGluZyAkeGVuX3Zl
cnNpb24gaW4gbGludXhfZW50cnlfeHNtKCkgb3ZlcnJpZGUKPiAkeGVuX3ZlcnNpb24gaW4gdGhl
IGxvb3Agb3ZlciAkcmV2ZXJzZV9zb3J0ZWRfeGVuX2xpc3QuIFRoaXMgbWVhbnMKPiB0aGF0IG9u
bHkgb25lIGVudHJ5IHBlciBYZW4gdmVyc2lvbiBpcyBnb2luZyB0byBlbmFibGUgWFNNLCBidXQg
YWxsCj4gZnVydGhlciBlbnRyaWVzIGFyZSBnb2luZyB0byBoYXZlICIoWFNNIGVuYWJsZWQpIiBp
biB0aGVpciB0aXRsZXMKPiB3aXRob3V0IGVuYWJsaW5nIFhTTS4KPgo+IFdoZW4gYSAieGVucG9s
aWN5LSR4ZW5fdmVyc2lvbiIgZmlsZSB3YXMgZm91bmQgZm9yIHRoZSBjdXJyZW50Cj4gJHhlbl92
ZXJzaW9uLCBpdCB3b3VsZCBvdmVyd3JpdGUgJHhlbl92ZXJzaW9uIHRvIGFkZCAiKFhTTSBlbmFi
bGVkKSIKPiB0byB0aGUgbWVudSBlbnRyeSB0aXRsZS4gT25jZSB1cGRhdGVkLCB0aGUgbmV4dCBj
YWxsIHRvCj4gbGludXhfZW50cnlfeHNtKCkgd291bGQgYWxzbyBoYXZlIHRoaXMgbW9kaWZpZWQg
JHhlbl92ZXJzaW9uIGFuZCB3b3VsZAo+IGxvb2sgZm9yIHRoZSBmaWxlICJ4ZW5wb2xpY3ktKihY
U00gZW5hYmxlZCkiIGFuZCBmYWlsLgo+Cj4gU2lnbmVkLW9mZi1ieTogQW50aG9ueSBQRVJBUkQg
PGFudGhvbnkucGVyYXJkQGNpdHJpeC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
