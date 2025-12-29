Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15328E92734
	for <grub-devel@archiver.kernel.org>; Mon, 29 Dec 2025 16:06:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vaFlF-0006oe-GG; Mon, 29 Dec 2025 11:06:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaFlD-0006ne-Rh
 for grub-devel@gnu.org; Mon, 29 Dec 2025 11:06:19 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaFlC-0002vR-8s
 for grub-devel@gnu.org; Mon, 29 Dec 2025 11:06:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46734 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279500AblL2QGP (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Dec 2025 17:06:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Dec 2025 17:06:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Srish Srinivasan <ssrish@linux.ibm.com>
Cc: grub-devel@gnu.org, stefanb@linux.ibm.com, sudhakar@linux.ibm.com,
 sridharm@linux.ibm.com, development@efficientek.com
Subject: Re: [PATCH v2] tests: add functional tests for ecb/cbc helpers
Message-ID: <20251229160614.xttdm7hw6xkf5pvq@tomti.i.net-space.pl>
References: <20251208082816.538103-1-ssrish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251208082816.538103-1-ssrish@linux.ibm.com>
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

QWRkaW5nIEdsZW5uLi4uCgpPbiBNb24sIERlYyAwOCwgMjAyNSBhdCAwMTo1ODoxNlBNICswNTMw
LCBTcmlzaCBTcmluaXZhc2FuIHdyb3RlOgo+IFRlc3QgdGhlIGZvbGxvd2luZyBoZWxwZXIgZnVu
Y3Rpb25zIHVzaW5nIEFFUyB3aXRoIDEyOCwgMTkyLCBhbmQKPiAyNTYgYml0IGtleXM6Cj4KPiBn
cnViX2NyeXB0b19lY2JfZW5jcnlwdAo+IGdydWJfY3J5cHRvX2VjYl9kZWNyeXB0Cj4gZ3J1Yl9j
cnlwdG9fY2JjX2VuY3J5cHQKPiBncnViX2NyeXB0b19jYmNfZGVjcnlwdAo+Cj4gU2lnbmVkLW9m
Zi1ieTogU3Jpc2ggU3Jpbml2YXNhbiA8c3NyaXNoQGxpbnV4LmlibS5jb20+CgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
