Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BECD9CD4849
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 21:21:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJIHV-0000lU-EN; Wed, 12 Nov 2025 16:21:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJHcc-0007CK-JH
 for grub-devel@gnu.org; Wed, 12 Nov 2025 15:39:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJHca-0005Zm-6v
 for grub-devel@gnu.org; Wed, 12 Nov 2025 15:39:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51670 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1173536AblKLUjL (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Nov 2025 21:39:11 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Nov 2025 21:39:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] linguas: Ensure that scripts runs from the directory
 that it resides
Message-ID: <20251112203909.gtk2tht32rhr2m7x@tomti.i.net-space.pl>
References: <20251109223152.3741702-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251109223152.3741702-1-development@efficientek.com>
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

T24gU3VuLCBOb3YgMDksIDIwMjUgYXQgMDQ6MzE6NTJQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIHNjcmlwdCBhc3N1bWVzIHRoYXQgaXQgaXMgcnVuIGZyb20gdGhlIHJvb3Qg
b2YgdGhlIHNvdXJjZSB0cmVlLAo+IHdoaWNoIGlzIHdoZXJlIGl0IGlzIGxvY2F0ZWQuIFNvIHRo
aXMgc2hvdWxkIGJlIGVuZm9yY2VkIHRvIHByZXZlbnQKPiBhY2NpZGVudGFsIG1pc3VzZXMuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsu
Y29tPgo+IC0tLQo+ICBsaW5ndWFzLnNoIHwgNSArKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNSBp
bnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvbGluZ3Vhcy5zaCBiL2xpbmd1YXMuc2gKPiBp
bmRleCBiOTVhZDRmN2Q5YzIuLjQ1Y2RmMmFjMTRhYyAxMDA3NTUKPiAtLS0gYS9saW5ndWFzLnNo
Cj4gKysrIGIvbGluZ3Vhcy5zaAo+IEBAIC0xLDUgKzEsMTAgQEAKPiAgIyEvYmluL3NoCj4KPiAr
U0RJUj0kKHJlYWxwYXRoIC1lICIkMCIpCgpTRElSPSQocmVhZGxpbmsgLWYgIiQwIikKCj4gK1NE
SVI9JHtTRElSJS8qfQoKU0RJUj0kKGRpcm5hbWUgIiRTRElSIikKCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
