Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2423BCF8860
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 15:17:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM6PU-00016Y-Dv; Thu, 20 Nov 2025 10:17:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vM6PP-00013q-4o
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:17:21 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vM6PN-0006Jk-Mf
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:17:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40572 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999078AblKTPRP (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Nov 2025 16:17:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Nov 2025 16:17:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <20251120151713.gfqfabciv7uewjcx@tomti.i.net-space.pl>
References: <20251120062550.35922-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251120062550.35922-1-mchang@suse.com>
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

T24gVGh1LCBOb3YgMjAsIDIwMjUgYXQgMDI6MjU6NTBQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGUgZ3J1Yl9zdHJ0b2woKSBjYWxsIGluIGJsc3VraV9p
c19kZWZhdWx0X2VudHJ5KCkgY2FuIHNldCBncnViX2Vycm5vCj4gdG8gZWl0aGVyIEdSVUJfRVJS
X0JBRF9OVU1CRVIgb3IgR1JVQl9FUlJfT1VUX09GX1JBTkdFIGlmIHRoZSBpbnB1dAo+IHN0cmlu
ZyBpcyBpbnZhbGlkIG9yIG91dCBvZiByYW5nZS4KPgo+IFRoaXMgZXJybm8gdmFsdWUgaXMgY3Vy
cmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBjYW4gbGVhZCB0bwo+IHVuZXhwZWN0ZWQgYmVo
YXZpb3IgaW4gc3Vic2VxdWVudCBmdW5jdGlvbnMgdGhhdCByZWx5IG9uIGNoZWNraW5nCj4gY3Vy
cmVudCBzdGF0ZSBvZiBncnViX2Vycm5vLgo+Cj4gQ2xlYXIgZ3J1Yl9lcnJubyB1bmNvbmRpdGlv
bmFsbHkgd2hlbiBncnViX3N0cnRvbCgpIHJlcG9ydHMgZXJyb3Igc28KPiB0aGF0IHdlIGNhbiBw
bHVnIHRoZSBsZWFrLgo+Cj4gU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPgo+IFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4
LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJt
LmNvbT4KPiBSZXZpZXdlZC1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+
CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
