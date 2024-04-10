Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66252CD11C2
	for <grub-devel@archiver.kernel.org>; Wed, 10 Apr 2024 15:12:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ruZc4-0003eH-WB; Wed, 10 Apr 2024 11:11:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ruZc0-0003e6-Ml
 for grub-devel@gnu.org; Wed, 10 Apr 2024 11:11:45 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ruZby-0001x6-SS
 for grub-devel@gnu.org; Wed, 10 Apr 2024 11:11:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50314 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78816AbkDJPLk (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 10 Apr 2024 17:11:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 10 Apr 2024 17:11:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] util/bash-completion: Fix for bash-completion 2.12
Message-ID: <20240410151139.ziam364qz2adlti4@tomti.i.net-space.pl>
References: <20240325021134.11075-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240325021134.11075-1-glin@suse.com>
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

T24gTW9uLCBNYXIgMjUsIDIwMjQgYXQgMTA6MTE6MzRBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gX3NwbGl0X2xvbmdvcHQoKSB3YXMgdGhlIGJhc2gtY29tcGxldGlv
biBwcml2YXRlIEFQSSBhbmQgcmVtb3ZlZCBzaW5jZQo+IGJhc2gtY29tcGxldGlvbiAyLjEyLiBU
aGlzIGNvbW1pdCBpbml0aWFsaXplcyB0aGUgYmFzaC1jb21wbGV0aW9uCj4gZ2VuZXJhbCB2YXJp
YWJsZXMgd2l0aCBfaW5pdF9jb21wbGV0aW9uKCkgdG8gYXZvaWQgdGhlIHBvdGVudGlhbAo+ICdj
b21tYW5kIG5vdCBmb3VuZCcgZXJyb3IuCj4KPiBBbHRob3VnaCBiYXNoLWNvbXBsZXRpb24gMi4x
MiBpbnRyb2R1Y2VzIF9jb21wX2luaXRpYWxpemUoKSB0byBkZXByZWNhdGUKPiBfaW5pdF9jb21w
bGV0aW9uKCksIF9pbml0X2NvbXBsZXRpb24oKSBpcyBzdGlsbCBjaG9zZW4gZm9yIHRoZSBiZXR0
ZXIKPiBiYWNrd2FyZCBjb21wYXRpYmlsaXR5Lgo+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
