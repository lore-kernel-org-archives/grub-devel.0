Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A09FC71153
	for <grub-devel@archiver.kernel.org>; Sat,  2 Sep 2023 18:28:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qcVMK-0003Wm-IJ; Sat, 02 Sep 2023 14:28:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVMF-0003WG-Uv
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:28:32 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVMD-0003Wd-Og
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:28:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49984 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200376AbjIBS2U (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 2 Sep 2023 20:28:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 2 Sep 2023 20:28:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests/util/grub-shell: Enable RNG device to better test
 stack smashing
Message-ID: <20230902182816.7lw6zvyv6xouo3t4@tomti.i.net-space.pl>
References: <20230901045056.3461179-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230901045056.3461179-1-development@efficientek.com>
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

T24gVGh1LCBBdWcgMzEsIDIwMjMgYXQgMTE6NTA6NTZQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gSW4gY2VydGFpbiBmaXJtd2FyZXMsIGVnLiBPVk1GLCB0aGUgUk5HIHByb3RvY29s
IGlzIG5vdCBlbmFibGVkIHVubGVzcwo+IHRoZXJlIGlzIGFuIFJORyBkZXZpY2UuIFdoZW4gbm90
IGVuYWJsZWQsIEdSVUIgZmFpbHMgdG8gaW5pdGlhbGl6ZSB0aGUKPiBzdGFjayBndWFyZCB3aXRo
IHJhbmRvbSBieXRlcy4gRm9yIHRlc3RpbmcsIHRoaXMgaXMgbm90IGEgYmlnIGlzc3VlLCBidXQK
PiB0aGVyZSBoYXZlIGJlZW4gYnVncyBmb3VuZCBpbiB0aGUgaW5pdGlhbGl6YXRpb24uIFNvIHR1
cm4gdGhpcyBvbiBmb3IgRUZJCj4gcGxhdGZvcm1zIHRvIGNhdGNoIGFueSByZWdyZXNzaW9ucy4K
Pgo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRl
ay5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4KCj4gLS0tCj4gVGhpcyBwYXRjaCB3aWxsIHBvdGVudGlhbGx5IGNhdXNlIGEgbG90IG9mIGZh
aWx1cmVzIG9uIEVGSSBwbGF0Zm9ybXMKPiBiZWNhdXNlIG9mIGEgYnVnIGluIHN0YWNrIHNtYXNo
aW5nIGluaXRpYWxpemF0aW9uLCB3aGljaCB0aGUgbGlzdCBoYXMKPiBiZWVuIG5vdGlmaWVkIG9m
LiBUaGlzIHBhdGNoIGlzIGluIHBhcnQgbWVhbnQgdG8gZXhlcmNpc2UgdGhhdCBidWcgYW5kCj4g
YWxsb3dzIHN1Y2Nlc3NmdWwgdGVzdCBydW5zIHdoZW4gdGhhdCBidWcgaXMgZml4ZWQuCgpJIHdp
bGwgcmV2aWV3IHRoZSBwYXRjaCBtZW50aW9uZWQgYWJvdmUgYW5kIHRoZW4gcHVzaCBib3RoIHBh
dGNoZXMKdG9nZXRoZXIgdG8gbm90IGJyZWFrIHRlc3RzIGF0IHRoaXMgcG9pbnQuCgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
