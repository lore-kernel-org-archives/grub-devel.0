Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75775C6FA8F
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 14:43:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbMPb-0000x8-Cm; Wed, 30 Aug 2023 10:43:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbMPZ-0000ww-W9
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:43:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbMPX-0006nA-SO
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:43:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45194 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193394AbjH3OnI (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Aug 2023 16:43:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Aug 2023 16:43:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org,
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] misc: Make grub_vsnprintf C99/POSIX conformant
Message-ID: <20230830144306.gpa2ybhwthkc6nsp@tomti.i.net-space.pl>
References: <20230818171527.2697491-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230818171527.2697491-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gRnJpLCBBdWcgMTgsIDIwMjMgYXQgMTI6MTU6MjdQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVG8gY29tcGx5IHdpdGggQzk5IGFuZCBQT1NJWCBzdGFuZGFyZHMsIHNucHJpbnRm
IHNob3VsZCByZXR1cm4gdGhlCj4gbnVtYmVyIG9mIGJ5dGVzIHRoYXQgd291bGQgYmUgd3JpdHRl
biB0byB0aGUgc3RyaW5nIChleGNsdWRpbmcgdGhlCj4gdGVybWluYXRpbmcgTlVMTCBieXRlKSBp
ZiB0aGUgYnVmZmVyIHNpemUgd2FzIGJpZyBlbm91Z2guIEJlZm9yZSB0aGlzCj4gY2hhbmdlLCB0
aGUgcmV0dXJuIHZhbHVlIHdhcyB0aGUgbWluaW11bSBvZiB0aGUgc3RhbmRhcmQgcmV0dXJuIGFu
ZAo+IHRoZSBsZW5ndGggb2YgdGhlIGJ1ZmZlci4gUmFyZWx5IGlzIHRoZSByZXR1cm4gdmFsdWUg
b2YgZ3J1Yl9zbnByaW50Zgo+IG9yIGdydWJfdnNucHJpbnRmIHVzZWQgd2l0aCBjdXJyZW50IGNv
ZGUsIGFuZCB0aGUgZmV3IHBsYWNlcyB3aGVyZSBpdCBpcwo+IHVzZWQgZG8gbm90IG5lZWQgdG8g
YmUgY2hhbmdlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVu
dEBlZmZpY2llbnRlay5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
