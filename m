Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04988C021B2
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 16:12:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tl99V-0007U2-8X; Thu, 20 Feb 2025 11:11:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl99M-0007TF-Bg
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:11:49 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl99J-0007As-H7
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:11:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48376 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2197710AblBTQLi (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Feb 2025 17:11:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Feb 2025 17:11:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: ross.philipson@oracle.com, Lukas Fink <lukas.fink1@gmail.com>,
 grub-devel@gnu.org
Subject: Re: [PATCH] commands/file: Fix null dereference in the knetbsd tests
Message-ID: <20250220161137.weo6kd4zmselwouq@tomti.i.net-space.pl>
References: <20250105082411.143880-1-development@efficientek.com>
 <ea15fd39-bab2-443e-addb-47e22a2729e6@oracle.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ea15fd39-bab2-443e-addb-47e22a2729e6@oracle.com>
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

T24gVHVlLCBKYW4gMTQsIDIwMjUgYXQgMTI6NDY6MDhQTSAtMDgwMCwgUm9zcyBQaGlsaXBzb24g
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gT24gMS81LzI1IDEyOjI0IEFNLCBHbGVubiBXYXNoYnVy
biB3cm90ZToKPiA+IEZyb206IEx1a2FzIEZpbmsgPGx1a2FzLmZpbmsxQGdtYWlsLmNvbT4KPiA+
Cj4gPiBUaGUgcG9pbnRlciByZXR1cm5lZCBieSBncnViX2VsZl9maWxlKCkgaXMgbm90IGNoZWNr
ZWQgdG8gdmVyaWZ5IGl0IGlzIG5vdAo+ID4gbnVsbCBiZWZvcmUgdXNlLiBBIG51bGwgcG9pbnRl
ciBtYXkgYmUgcmV0dXJuZWQgd2hlbiB0aGUgZ2l2ZW4gZmlsZSBkb2VzCj4gPiBub3QgaGF2ZSBh
IHZhbGlkIEVMRiBoZWFkZXIuCj4KPiBJbmRlZWQgb3IgZm9yIGEgbnVtYmVyIG9mIG90aGVyIHJl
YXNvbnMuIEFsc28gb3RoZXIgcGxhY2VzIGluIHRoZSBzd2l0Y2gKPiBjaGVjayBpZiBlbGYgPT0g
TlVMTC4KPgo+IFJldmlld2VkLWJ5OiBSb3NzIFBoaWxpcHNvbiA8cm9zcy5waGlsaXBzb25Ab3Jh
Y2xlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
