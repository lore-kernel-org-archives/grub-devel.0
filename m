Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 577B7D2F7DA
	for <grub-devel@archiver.kernel.org>; Thu, 17 Oct 2024 01:43:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1FXl-0003bg-0A; Wed, 16 Oct 2024 21:43:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1t1FXc-0003bE-Em
 for grub-devel@gnu.org; Wed, 16 Oct 2024 21:43:04 -0400
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1t1FXa-0002ZN-BW
 for grub-devel@gnu.org; Wed, 16 Oct 2024 21:43:03 -0400
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 49H1frnw027244;
 Wed, 16 Oct 2024 20:41:54 -0500
Message-ID: <a4db91ec8487122290c70591c2c380da46d1408a.camel@kernel.crashing.org>
Subject: Re: [PATCH] acpi: Fix out of bounds access in
 grub_acpi_xsdt_find_table()
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org, Adam Williamson <awilliam@redhat.com>, Daniel Kiper
 <dkiper@net-space.pl>
Date: Thu, 17 Oct 2024 12:41:53 +1100
In-Reply-To: <CAAfJHtp0HecQpkkYf62ZJCT92nWEg7VqN5f_ZopsuW59xk4-XA@mail.gmail.com>
References: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
 <CAAfJHtp0HecQpkkYf62ZJCT92nWEg7VqN5f_ZopsuW59xk4-XA@mail.gmail.com>
User-Agent: Evolution 3.52.3-0ubuntu1 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gV2VkLCAyMDI0LTEwLTE2IGF0IDE0OjE4ICswMTAwLCBNYXRlIEt1a3JpIHdyb3RlOgo+IFdl
IGhhdmUgcmV2ZXJ0ZWQgdGhlIFNQQ1IgdGFibGUgcGF0Y2hlcyBpbiBEZWJpYW4gZHVlIHRvIGNy
YXNoZXMsIEkKPiBndWVzcyB0aGlzIG1pZ2h0IGhhdmUgYmVlbiB0aGUgcmVhc29uLgoKUXVpdGUg
bGlrZWx5ICEKClRoZSBidWcgd291bGQgYmUgdHJpZ2dlcmVkIGJ5IHRyeWluZyB0byBzZWFyY2gg
Zm9yIGEgdGFibGUgdGhhdCBkb2Vzbid0CmV4aXN0LCB3aGljaCBJIHRoaW5rIGluIGdydWIgdG9k
YXkgbW9zdGx5IGhhcHBlbnMgd2l0aCBTUENSIHdoaWNoIG1heQpvciBtYXkgbm90IGJlIHRoZXJl
LgoKSXQgbWlnaHQgYmUgd29ydGggcmUtZW5hYmxpbmcgaW4gRGViaWFuIGFmdGVyIHRoYXQgZml4
LiBUaGUgU1BDUiBpcyB0aGUKb25seSByZWFsaXN0aWMgd2F5IG9mIGdldHRpbmcgYSBzZXJpYWwg
Y29uc29sZSBvbiBFQzIgbWV0YWwgaW5zdGFuY2VzCmZvciBleGFtcGxlIDopCgpDaGVlcnMsCkJl
bi4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
