Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 218D3C282C1
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 14:34:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to1RO-0006mG-6X; Fri, 28 Feb 2025 09:34:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to1RJ-0006lh-PH
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:34:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to1RI-00034d-5a
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:34:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42894 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2262196AblB1OeG (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Feb 2025 15:34:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Feb 2025 15:34:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>,
 Gary Lin <glin@suse.com>
Subject: Re: [PATCH] gitignore: Ignore generated files from libtasn
Message-ID: <20250228143404.rdfafvta76iac3xs@tomti.i.net-space.pl>
References: <20250110201941.464756-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250110201941.464756-1-development@efficientek.com>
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

T24gRnJpLCBKYW4gMTAsIDIwMjUgYXQgMDI6MTk6NDFQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIGNvbW1pdCA1MDQwNThlOCAoImxpYnRhc24xOiBDb21waWxlIGludG8gYXNu
MSBtb2R1bGUiKSBnZW5lcmF0ZXMgZmlsZXMKPiBpbnRvIHRoZSBncnViLWNvcmUvbGliL2xpYnRh
c24xLWdydWIgZGlyZWN0b3J5IGFuZCBjb21taXQgOTljZGE2NzgKPiAoImFzbjFfdGVzdDogVGVz
dCBtb2R1bGUgZm9yIGxpYnRhc24xIikgZ2VuZXJhdGVzIGZpbGVzIGludG8gdGhlCj4gZ3J1Yi1j
b3JlL3Rlc3RzL2FzbjEvdGVzdHMgZGlyZWN0b3J5LiBJZ25vcmUgdGhlc2UgZGlyZWN0b3JpZXMg
YXMgdGhleQo+IGFyZSBub3QgdW5kZXIgcmV2aXNpb24gY29udHJvbC4KPgo+IFNpZ25lZC1vZmYt
Ynk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+CgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
