Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3D0FC3DA4A
	for <grub-devel@archiver.kernel.org>; Fri, 16 Aug 2024 10:43:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seuQZ-0004wY-79; Fri, 16 Aug 2024 06:43:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seuQT-0004fO-IC
 for grub-devel@gnu.org; Fri, 16 Aug 2024 06:43:22 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seuQS-0006vn-2e
 for grub-devel@gnu.org; Fri, 16 Aug 2024 06:43:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42116 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2173048AbkHPKnT (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 16 Aug 2024 12:43:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 16 Aug 2024 12:43:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 05/25] libtasn1: adjust the header paths in libtasn1.h
Message-ID: <20240816104318.mb4meo7zseqvuejb@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-6-glin@suse.com>
 <20240814154135.eqtrkozd3xqesjgk@tomti.i.net-space.pl>
 <20240815062418.hh2yhe4crvn7rzez@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240815062418.hh2yhe4crvn7rzez@GaryLaptop>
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

T24gVGh1LCBBdWcgMTUsIDIwMjQgYXQgMDI6MjQ6MThQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NDE6MzVQTSArMDIwMCwgRGFuaWVsIEtpcGVy
IHdyb3RlOgo+ID4gT24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTg6NDhQTSArMDgwMCwgR2Fy
eSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiA+IFVzZSB0aGUgZ3J1YiBoZWFkZXJzIGlu
c3RlYWQgb2YgdGhlIHN0YW5kYXJkIFBPU0lYIGhlYWRlcnMuCj4gPgo+ID4gQWdhaW4sIHdoeT8K
PiA+Cj4gImxpYnRhc24xLmgiIGlzIHRvIGJlIGluY2x1ZGVkIGJ5IHVzZXJzLCBub3Qgb25seSB0
aGUgbGlicmFyeS4gSWYgdGhlCj4gUE9TSVggaGVhZGVycyBhcmUgdXNlZCBoZXJlLCB0aGVuIHRo
ZSB1c2VycyBoYXZlIHRvIGFkZCBDUFBGTEFHU19QT1NJWAo+IGJlZm9yZSB1c2luZyB0aGUgbGli
cmFyeSwgYW5kIEkgZmVlbCBpdCdzIG5vdCBuZWNlc3NhcnkuCgpPSywgcGxlYXNlIGFkZCB0aGlz
IGV4cGxhbmF0aW9uIHRvIHRoZSBjb21taXQgbWVzc2FnZS4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
