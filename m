Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2DF1C27C77
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:35:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQvw-0004CP-K0; Wed, 12 Jun 2024 12:34:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQvv-0004CH-8c
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:34:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQvt-0007z6-TD
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:34:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48716 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2231672AbkFLQen (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:34:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:34:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests/util/grub-shell-luks-tester: Fix detached header
 test getting wrong header path
Message-ID: <20240612163441.czvmh52mrrccrudg@tomti.i.net-space.pl>
References: <20240609042205.176188-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240609042205.176188-1-development@efficientek.com>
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

T24gU2F0LCBKdW4gMDgsIDIwMjQgYXQgMTE6MjI6MDVQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gV2hlbiAkZGV0YWNoZWRfaGVhZGVyIHdhcyBzZXQgMSwgJGx1a3NkaXNrZmlsZSB3
YXMgc2V0IHRvIHRoZSBsdWtzIGhlYWRlcgo+IGZpbGUgcGF0aCB3aXRoICIke2RldGFjaGVkX2hl
YWRlcjotJGx1a3NmaWxlfSIgYXBwZW5kZWQsIHdoaWNoIGV2YWx1YXRlcwo+IHRvICIxIi4gRml4
IHRoaXMgYnkgdXNpbmcgdHdvIHN0YXRlbWVudHMgdG8gc2V0ICRsdWtzZGlza2ZpbGUuIFRoZSBm
aXJzdAo+IHNldHMgaXQgdG8gdGhlIGhlYWRlciBmaWxlIGlmICRkZXRhY2hlZF9oZWFkZXIgaXMg
c2V0LCBvdGhlcndpc2UgbGVhdmUgaXQKPiB1bnNldC4gVGhlIHNlY29uZCBzdGF0ZW1lbnQgc2V0
cyBpdCB0byBpdHNlbGYgaWYgaXQgaXMgYWxyZWFkeSBzZXQsCj4gb3RoZXJ3aXNlIGl0IGlzIHNl
dCB0byAkbHVrc2ZpbGUuCj4KPiBGaXhlczogYTdiNTQwZTZlICh0ZXN0czogQWRkIGNyeXB0b21v
dW50IGZ1bmN0aW9uYWwgdGVzdCkKPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2
ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFu
aWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
