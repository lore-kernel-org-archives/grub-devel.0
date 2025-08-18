Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D487ACA0ED1
	for <grub-devel@archiver.kernel.org>; Mon, 18 Aug 2025 15:19:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uo1dx-0007cH-7D; Mon, 18 Aug 2025 11:19:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uo1dv-0007c7-SW
 for grub-devel@gnu.org; Mon, 18 Aug 2025 11:19:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uo1du-0002L9-An
 for grub-devel@gnu.org; Mon, 18 Aug 2025 11:19:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52594 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2273171AblHRPTT (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 18 Aug 2025 17:19:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 18 Aug 2025 17:19:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: arraybolt3@gmail.com
Cc: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Subject: Re: [PATCH v5 2/3] include/xen: Add warning comment for cmd_line
Message-ID: <20250818151917.66iwgczi5t3ildrs@tomti.i.net-space.pl>
References: <20250814013645.2488043-1-arraybolt3@gmail.com>
 <20250814013645.2488043-3-arraybolt3@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250814013645.2488043-3-arraybolt3@gmail.com>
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

T24gV2VkLCBBdWcgMTMsIDIwMjUgYXQgMDg6MzY6NDRQTSAtMDUwMCwgYXJyYXlib2x0M0BnbWFp
bC5jb20gd3JvdGU6Cj4gRnJvbTogQWFyb24gUmFpbmJvbHQgPGFycmF5Ym9sdDNAZ21haWwuY29t
Pgo+Cj4gVGhlIGNtZF9saW5lIGZpZWxkIG9mIHRoZSBzdGFydF9pbmZvIHN0cnVjdCBpcyBub3Qg
Z3VhcmFudGVlZCB0byBiZQo+IE5VTC10ZXJtaW5hdGVkLCBldmVuIHRob3VnaCBpdCBpcyBpbnRl
bmRlZCB0byBjb250YWluIGEgTlVMLXRlcm1pbmF0ZWQKPiBzdHJpbmcuIEFkZCBhIHdhcm5pbmcg
YWJvdXQgdGhpcyBpbiBhIGNvbW1lbnQgc28gZnV0dXJlIGNvbnN1bWVycyBvZgo+IHRoaXMgZmll
bGQga25vdyB0byBjaGVjayBpdCBmb3IgYSBOVUwgdGVybWluYXRvciBiZWZvcmUgdXNpbmcgaXQu
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBBYXJvbiBSYWluYm9sdCA8YXJyYXlib2x0M0BnbWFpbC5jb20+
CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
