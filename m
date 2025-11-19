Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7E039CF58E2
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 20:21:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLog4-0006I9-IH; Wed, 19 Nov 2025 15:21:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLog2-0006HN-9G
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:21:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLofz-0004hV-NK
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:21:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38460 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281241AblKSUVM (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Nov 2025 21:21:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Nov 2025 21:21:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/5] Various doc fixes and test code explanation
Message-ID: <20251119202111.3cposkhd6abfbwkh@tomti.i.net-space.pl>
References: <cover.1763423880.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1763423880.git.development@efficientek.com>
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

T24gTW9uLCBOb3YgMTcsIDIwMjUgYXQgMDY6MDE6MzlQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gUGF0Y2ggIzEgaXMgYSBzbWFsbCBzcGVsbGluZyBlcnJvciBvciB0eXBvIGFuZCBj
b3VsZCBiZSBmb2xkZWQgaW50byBwYXRjaAo+ICMyLCBvciBzb21lIG90aGVyIHBhdGNoIG9mIHRy
aXZpYWwgc3BlbGxpbmcgZml4ZXMsIG5vdCBzdXJlIHdoaWNoIGlzCj4gcHJlZmVycmVkLiBQYXRj
aCAjMiB3YXMgY3JlYXRlZCB2aWEgYSBjdXJzb3J5IHJlYWQgdGhyb3VnaC4gVGhlcmUgYXJlCj4g
bW9yZSBpbXByb3ZtZW50cyB0byBiZSBoYWQgYW5kIEkgdGhpbmsgc29tZSBwYXJ0cyB3aGVyZSBJ
IHdhcyB1bnN1cmUgb2YKPiB0aGUgbWVhbmluZy4gVGhlIHJlc3Qgb2YgdGhlIHBhdGNoZXMgYXJl
IHNlbGYtZXhwbGFuYXRvcnkuCj4KPiBHbGVubgo+Cj4gR2xlbm4gV2FzaGJ1cm4gKDUpOgo+ICAg
bWlzYzogRml4IHNwZWxsaW5nIG1pc3Rha2VzCj4gICBkb2NzOiBGaXggc3BlbGxpbmcsIGdyYW1t
YXRpY2FsIGFuZCB1c2FnZSBpc3N1ZXMgd2l0aCBuZXcgUG9ydGluZwo+ICAgICBzZWN0aW9uCj4g
ICBkb2NzOiBBZGQgbm90ZSBhbmQgZXhwbGFuYXRpb24gdGhhdCB0aGUgcHJpdmlsZWdlZCB1c2Vy
IGlzIHJlcXVpcmVkCj4gICAgIGZvciBwcm9wZXJseSBydW5uaW5nIHRoZSB0ZXN0cwo+ICAgZG9j
czogUmVvcmdhbml6ZSB0ZXN0IHNlY3Rpb24gYW5kIGFkZCBzZWN0aW9uIG9uIHdyaXRpbmcgdGVz
dHMKPiAgIElOU1RBTEw6IE1ha2Ugbm90ZSB0aGF0IGxpbnV4IGtlcm5lbCA2LjEyLnggb3IgZWFy
bGllciBpcyBuZWVkZWQKCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
