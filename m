Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EFC1E810BB
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 10:17:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlRbJ-0001RR-O6; Wed, 27 Sep 2023 06:17:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlRbE-0001QJ-IM
 for grub-devel@gnu.org; Wed, 27 Sep 2023 06:16:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlRbC-0007kW-Mr
 for grub-devel@gnu.org; Wed, 27 Sep 2023 06:16:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36436 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203520AbjI0KQw (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 27 Sep 2023 12:16:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 27 Sep 2023 12:16:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: darkpenguin <darkpenguin@posteo.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Add support for specifying the boot device by label
Message-ID: <20230927101651.jseblagxziyunujp@tomti.i.net-space.pl>
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
 <daa84538-80ef-e215-015d-e59bbcb963d2@posteo.de>
 <19c6c708-8330-2d8e-7c92-8c9426d1bab5@posteo.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <19c6c708-8330-2d8e-7c92-8c9426d1bab5@posteo.de>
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

T24gV2VkLCBTZXAgMjcsIDIwMjMgYXQgMDY6NTE6MzhBTSArMDAwMCwgZGFya3Blbmd1aW4gd3Jv
dGU6Cj4gSGVyZSBpcyBhbiB1cGRhdGVkIHBhdGNoIHRoYXQgdXNlcyBHUlVCX0VOQUJMRV9MSU5V
WF9MQUJFTD10cnVlIGluc3RlYWQuCj4KPiBTdXBwb3J0aW5nIHdoaXRlc3BhY2Ugb3Igb3RoZXIg
c3ltYm9scyBpbiB0aGUgbGFiZWwgZG9lc24ndCBtYWtlIHNlbnNlCj4gdW50aWwgd2UgY2FuIGZp
Z3VyZSBvdXQgaG93IHRvIHByb3Blcmx5IHNwZWNpZnkgdGhlbSBpbiBncnViLmNmZyAtIHNvCj4g
ZmFyLCBub3RoaW5nIEkndmUgdHJpZWQgd29ya3MgKGVzY2FwaW5nLCBxdW90aW5nLCAlMjAsIFx4
MjApLgoKSSBzdWdnZXN0IHRvIHJlcG9zdCB0aGlzIHBhdGNoIHVzaW5nICJnaXQgZm9ybWF0LXBh
dGNoIiBhbmQKImdpdCBzZW5kLWVtYWlsIiBjb21tYW5kcyB3aXRoIHByb3BlciBjb21taXQgbWVz
c2FnZSBhbmQgQ0MKYWxsIHBlb3BsZSBpbnZvbHZlZCBpbiB0aGlzIHRocmVhZC4KCkRhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
