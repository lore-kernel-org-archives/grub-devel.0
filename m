Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 681F9CCF9E3
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 16:27:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCKct-0000gn-C9; Fri, 24 Oct 2025 12:26:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vCKcr-0000gb-TP
 for grub-devel@gnu.org; Fri, 24 Oct 2025 12:26:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vCKcq-0000uO-Dj
 for grub-devel@gnu.org; Fri, 24 Oct 2025 12:26:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42468 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843534AblJXQ0q (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 24 Oct 2025 18:26:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 24 Oct 2025 18:26:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Yann Diorcet <diorcet.yann@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tss2: Always init out buffer before calling
 tpm2_submit_command_real
Message-ID: <20251024162645.bawzv67ektnootkn@tomti.i.net-space.pl>
References: <20251023120250.87966-1-diorcet.yann@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251023120250.87966-1-diorcet.yann@gmail.com>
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

T24gVGh1LCBPY3QgMjMsIDIwMjUgYXQgMDI6MDI6NTBQTSArMDIwMCwgWWFubiBEaW9yY2V0IHdy
b3RlOgo+IFdoZW4gdHBtMl9zdWJtaXRfY29tbWFuZF9yZWFsIGlzIGNhbGxlZCBmb3IgYSByZXRy
eSwgdGhlIGNvbnRlbnQgb2YKPiBvdXQgYnVmZmVyIGNhbiBhbHJlYWR5IGJlIHNldCB3aXRoIHBy
ZXZpb3VzIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZF9yZWFsCj4gY2FsbCdzIHJlcGx5LiBBZGQg
YSBjYWxsIHRvIGdydWJfdHBtMl9idWZmZXJfaW5pdCBiZWZvcmUKPiB0cG0yX3N1Ym1pdF9jb21t
YW5kX3JlYWwuCj4KPiBUaGlzIHNvbHZlcyB0aGUgaXNzdWVzIG9jY3VycmluZyBkdXJpbmcgVFBN
X0NDX0xvYWQgY29tbWFuZCBvbiB0aGUgaW50ZWdyYXRlZAo+IFRQTSAyLjAgaW4gSW50ZWwgRWxr
aGFydCBMYWtlIGNoaXAuCj4KPiBTaWduZWQtb2ZmLWJ5OiBZYW5uIERpb3JjZXQgPGRpb3JjZXQu
eWFubkBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
