Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ECA72CA5FA7
	for <grub-devel@archiver.kernel.org>; Tue, 20 Jan 2026 16:16:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1viENr-00083J-6R; Tue, 20 Jan 2026 11:15:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1viENp-00082j-Ir
 for grub-devel@gnu.org; Tue, 20 Jan 2026 11:15:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1viENo-0007Qm-8u
 for grub-devel@gnu.org; Tue, 20 Jan 2026 11:15:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41372 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2285719AbmATQPC (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 20 Jan 2026 17:15:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 20 Jan 2026 17:15:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Wanda Phinode <wanda@phinode.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] mmap/mmap: Fix integer overflow in binary search
Message-ID: <20260120161501.wamstur45vodmqba@tomti.i.net-space.pl>
References: <4cc24526-8cbd-4b32-a68b-63982fc0058c@phinode.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4cc24526-8cbd-4b32-a68b-63982fc0058c@phinode.net>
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

T24gVGh1LCBKYW4gMTUsIDIwMjYgYXQgMDE6MjI6MjdBTSArMDEwMCwgV2FuZGEgUGhpbm9kZSB3
cm90ZToKPiBUaGUgaW50ZWdlciBvdmVyZmxvdyB0cmlnZ2VyZWQgZm9yIHNpbXBsZSBtYXNrcyBp
biB0aGUgImJhZHJhbSIKPiBjb21tYW5kLCBzdWNoIGFzICJiYWRyYW0gMHgwMDAwMDAwMDEyMzQw
MDAwLDB4ZmZmZmZmZmZmZmZmZmZmOCIuCj4gVGhpcyByZXN1bHRlZCBpbiBhbiBpbmZpbml0ZSBs
b29wLCBsb2NraW5nIHVwIHRoZSBtYWNoaW5lLgo+Cj4gU2lnbmVkLW9mZi1ieTogV2FuZGEgUGhp
bm9kZSA8d2FuZGFAcGhpbm9kZS5uZXQ+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5p
ZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
