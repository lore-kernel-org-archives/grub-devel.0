Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50886CCF9E0
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 16:30:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCKgA-0001Wm-H8; Fri, 24 Oct 2025 12:30:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@psmk.org.pl>)
 id 1vCKY2-00085K-80
 for grub-devel@gnu.org; Fri, 24 Oct 2025 12:21:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@psmk.org.pl>)
 id 1vCKXz-0000uO-Hg
 for grub-devel@gnu.org; Fri, 24 Oct 2025 12:21:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42460 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1952366AblJXQVl (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 24 Oct 2025 18:21:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 24 Oct 2025 18:21:38 +0200
From: Daniel Kiper <dkiper@psmk.org.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] fs/ntfs.c: Correct next_attribute validation
Message-ID: <20251024162138.dm6ri5revmuxnvlw@tomti.i.net-space.pl>
References: <20250601155222.21934-1-adhamilt@gmail.com>
 <20250601155222.21934-2-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250601155222.21934-2-adhamilt@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@psmk.org.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 24 Oct 2025 12:30:12 -0400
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

T24gU3VuLCBKdW4gMDEsIDIwMjUgYXQgMTA6NTI6MjJBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEltcHJvdmVkIGFkLWhvYyBmdXp6aW5nIGNvdmVyYWdlIHJlbGVhdmVkIGEgcG9z
c2libGUgYWNjZXNzIHZpb2xhdGlvbgo+IGFyb3VuZCBsaW5lIDM0MiBvZiBudGZzLmMgd2hlbiBh
Y2Nlc3NpbmcgdGhlIGF0dHJfY3VyIHBvaW50ZXIgZHVlIHRvCj4gcG9zc2libGl0eSBvZiBtb3Zp
bmcgcG9pbnRlciAnbmV4dCcgYmV5b25kIG9mIHRoZSBlbmQgb2YgdGhlIHZhbGlkCj4gYnVmZmVy
IGluc2lkZSBuZXh0X2F0dHJpYnV0ZS4gUHJldmVudCB0aGlzIGZvciBjYXNlcyB3aGVyZSBmdWxs
Cj4gYXR0cmlidXRlIHZhbGlkYXRpb24gaXMgbm90IHBlcmZvcm1lZCAoc3VjaCBhcyBvbiBhdHRy
aWJ1dGUgbGlzdHMpCj4gYnkgcGVyZm9ybWluZyBhIHNhbml0eSBjaGVjayBvbiB0aGUgbmV3bHkg
Y2FsY3VsYXRlZCBuZXh0IHBvaW50ZXIuCj4KPiBGaXhlczogMDY5MTRiNjE0IChmcy9udGZzOiBD
b3JyZWN0IGF0dHJpYnV0ZSB2cyBhdHRyaWJ1dGUgbGlzdCB2YWxpZGF0aW9uKQo+Cj4gU2lnbmVk
LW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+CgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
