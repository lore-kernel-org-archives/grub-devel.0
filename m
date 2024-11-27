Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03526D6ACF3
	for <grub-devel@archiver.kernel.org>; Wed, 27 Nov 2024 16:29:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGKv1-0007aI-ND; Wed, 27 Nov 2024 11:29:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tGKv0-0007a7-6T
 for grub-devel@gnu.org; Wed, 27 Nov 2024 11:29:34 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tGKuy-000379-JW
 for grub-devel@gnu.org; Wed, 27 Nov 2024 11:29:33 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48862 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205551AbkK0Q3b (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 27 Nov 2024 17:29:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 27 Nov 2024 17:29:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2 3/3] commands/ls: Proper line breaks between arguments
Message-ID: <20241127162930.26eyqnhisfe2lsmb@tomti.i.net-space.pl>
References: <cover.1714214367.git.development@efficientek.com>
 <6988321447bea1613d81c959b7dc983d01d106f7.1714214367.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6988321447bea1613d81c959b7dc983d01d106f7.1714214367.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gU2F0LCBKdW4gMDgsIDIwMjQgYXQgMDQ6NTg6MzNQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlcmUgc2hvdWxkIGJlIGEgYmxhbmsgbGluZSBiZWZvcmUgZWFjaCBkaXJlY3Rv
cnkgYXJndW1lbnQgYW5kIGJlZm9yZQo+IGVhY2ggZmlsZSBhcnVnbWVudCB0aGF0IGNvbWUgYWZ0
ZXIgYSBkaXJlY3RvcnkgYXJndW1lbnQuIFRoaXMgYnJpbmdzIHRoZQo+IGxzIGNvbW1hbmQgbW9y
ZSBpbmxpbmUgd2l0aCBHTlUncyBscy4gQWx0aG91Z2ggb25lIGtleSBkaWZmZXJlbmNlIHN0aWxs
IGlzCj4gdGhhdCBHTlUncyBscyByZW9yZGVycyB0aGUgb3V0cHV0IG9mIGFyZ3VtZW50cyBzbyB0
aGF0IGFsbCBmaWxlIGFyZ3VtZW50cwo+IGFyZSBncm91cGVkIGF0IHRoZSBiZWdpbm5pbmcgb2Yg
b3V0cHV0LCB3aGlsZSBHUlVCJ3MgbHMgZG9lcyBubyByZW9yZGVyaW5nCj4gYW5kIHNob3dzIG91
dHB1dCBmb3IgZWFjaCBhcnVtZW50IGluIHRoZSBvcmRlciB0aGF0IGl0IHdhcyBzcGVjaWZpZWQg
b24KPiB0aGUgY29tbWFuZCBsaW5lLiBBbHNvIGZpeGVkIGlzIGFuIGlzc3VlIHdoZXJlIHRoZXJl
IHdhcyBhIGJsYW5rIGxpbmUKPiBiZXR3ZWVuIHRoZSBvdXRwdXQgb2YgY29uc2VjdXRpdmUgZmls
ZSBwYXRoIGFyZ3VtZW50cywgd2hpY2ggbmVlZGxlc3NseQo+IHdhc3RlcyB2YWx1YWJsZSBzY3Jl
ZW4gc3BhY2UuCgpBZ2FpbiwgdHdvIHNlcGFyYXRlIHBhdGNoZXM/CgpEYW5pZWwKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
