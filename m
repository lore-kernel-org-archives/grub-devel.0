Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 180B4C2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 17:07:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH3xf-0005Hp-KD; Mon, 19 May 2025 13:07:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uH3xd-0005Gl-Pi
 for grub-devel@gnu.org; Mon, 19 May 2025 13:07:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uH3xc-0000d8-6u
 for grub-devel@gnu.org; Mon, 19 May 2025 13:07:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60062 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1090452AblESRHb (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 19 May 2025 19:07:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 19 May 2025 19:07:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: khaalid cali <khaliidcaliy@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [RESEND PATCH 3/3] commands/efi/tmp: Fix memory leak
Message-ID: <20250519170730.wr3uaosmsumadmic@tomti.i.net-space.pl>
References: <20250516191950.2394-1-khaliidcaliy@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250516191950.2394-1-khaliidcaliy@gmail.com>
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

T24gRnJpLCBNYXkgMTYsIDIwMjUgYXQgMDc6MTk6MzZQTSArMDAwMCwga2hhYWxpZCBjYWxpIHdy
b3RlOgo+IEZyb206IGtoYWFsaWQgPGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+Cj4KPiBGcmVlIGhh
bmRsZXMgcHJvYmFibHkgYmVmb3JlIHJldHVybi4KPgo+IFNpZ25lZC1vZmYtYnk6IEtoYWxpZCBB
bGkgPGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+CgpDb3VsZCB5b3UgbWVyZ2UgdGhpcyBwYXRjaCB3
aXRoICJjb21tYW5kcy9lZmkvbHNlZmk6IEZpeCBtZW1vcnkgbGVhayIgb25lPwoKRGlkIHlvdSBj
aGVjayBvdGhlciBncnViX2VmaV9sb2NhdGVfaGFuZGxlKCkgY2FsbHM/CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
