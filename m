Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4F14C4332F
	for <grub-devel@archiver.kernel.org>; Wed,  8 Nov 2023 16:20:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0lHx-0001WT-3u; Wed, 08 Nov 2023 11:20:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0lHu-0001WL-SJ
 for grub-devel@gnu.org; Wed, 08 Nov 2023 11:20:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0lHt-0003Z8-Ez
 for grub-devel@gnu.org; Wed, 08 Nov 2023 11:20:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45096 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2204765AbjKHQUO (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Nov 2023 17:20:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Nov 2023 17:20:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/9] ppc64: Restrict memory allocations for kernel and
 initrd
Message-ID: <20231108162012.ltbfe63kkd57ibv6@tomti.i.net-space.pl>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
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

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgMDE6NTA6MjJQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBQb3dlclBDIGllZWUx
Mjc1IG1lbW9yeSBhbGxvY2F0b3IKPiBmb3Iga2VybmVsIGFuZCBpbml0cmQgdG8gdXNlIHRoZSAo
UG93ZXJQQykgcmVnaW9uc19jbGFpbSBtZW1vcnkgYWxsb2NhdG9yCj4gdGhhdCB0YWtlcyBpbnRv
IGFjY291bnQgbWVtb3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwK
PiBzdWNoIGFzIHRoZSBnYXAgYmV0d2VlbiA2NDBNQiBhbmQgNzY4TUIgYXMgd2VsbCBhcyBtZW1v
cnkgcmVnaW9ucyBiZXlvbmQKPiBhbiBhZGRyZXNzIGluIGNhc2UgYW4gZmFkdW1wIGlzIHByZXNl
bnQuIE90aGVyd2lzZSB0aG9zZSB0d28gY291bGQgYmUKPiBsb2FkZWQgaW50byByZXN0cmljdGVk
IG1lbW9yeSByZWdpb25zIGFuZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgo+IGNvcnJ1cHRpb24g
b2YgdGhlIGZhZHVtcC4KPgo+IEkgYWRqdXN0ZWQgdGhlIGtlcm5lbCBhbmQgaW5pdHJkIGxvYWQg
aW4gbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUgdG8gdXNlIHRoZQo+IG5ldyBtZW1vcnkgYWxsb2Nh
dG9yIG9ubHkgb24gUG93ZXJWTSBhbmQgUG93ZXJLVk0gc2luY2UgdGhpcyBjb2RlIGlzIHNoYXJl
ZAo+IHdpdGggb3RoZXIgcGxhdGZvcm1zLCBzdWNoIGFzIG9sZCBQb3dlck1BQ3MuCgpJIGhhdmUg
c2VudCB5b3Ugc29tZSBtb3JlIGNvbW1lbnRzLiBNb3N0bHkgbml0cy4gSWYgeW91IHRha2UgdGhl
bSBpbnRvCmFjY291bnQgZmVlbCBmcmVlIHRvIGFkZCBteSBSQiB0byBhbGwgcGF0Y2hlcy4KClRo
YW5rcywKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
