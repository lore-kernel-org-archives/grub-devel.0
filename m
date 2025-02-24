Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FE51C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 17:25:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmcD0-0005uC-WD; Mon, 24 Feb 2025 12:25:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmcCw-0005sW-PJ
 for grub-devel@gnu.org; Mon, 24 Feb 2025 12:25:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmcCs-0006wD-L7
 for grub-devel@gnu.org; Mon, 24 Feb 2025 12:25:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58092 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248354AblBXRZY (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 18:25:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 18:25:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Jernej Jakob <jernej.jakob+savgnu@gmail.com>
Subject: Re: [PATCH] docs: Do not reference non-existent "--dumb" option
Message-ID: <20250224172522.j3veacwy6ffppmb5@tomti.i.net-space.pl>
References: <20250104075032.102539-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250104075032.102539-1-development@efficientek.com>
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

T24gU2F0LCBKYW4gMDQsIDIwMjUgYXQgMDE6NTA6MzJBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhpcyBhcHBlYXJzIHRvIGJlIGEgcmVsaWMgZnJvbSBHUlVCIGxlZ2FjeSB0aGF0
IHVzZWQgYSAtLWR1bWIgb3B0aW9uIGZvcgo+IGl0cyB0ZXJtaW5hbCBjb21tYW5kLiBUaGUgcHJv
cGVyIHdheSB0byBkbyB0aGlzIGluIEdSVUIyIGlzIHRvIHNldCB0aGUKPiB0ZW1yaW5hbCB0byAi
ZHVtYiIgdmlhIHRoZSB0ZXJtaW5mbyBjb21tYW5kLgo+Cj4gRml4ZXM6IGh0dHBzOi8vc2F2YW5u
YWguZ251Lm9yZy9idWdzLz82NjMwMgo+IFJlcG9ydGVkLWJ5OiBKZXJuZWogSmFrb2IgPGplcm5l
ai5qYWtvYitzYXZnbnVAZ21haWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJu
IDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
