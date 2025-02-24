Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77A15C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 16:33:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmbOL-0007I8-Ks; Mon, 24 Feb 2025 11:33:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbOH-0007Gs-TK
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:33:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbOG-0006WW-I0
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:33:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57992 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2243416AblBXQdH (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 17:33:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 17:33:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Egor Ignatov <egori@altlinux.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/3] fs/xfs: Handle root inode read failure in
 grub_xfs_mount
Message-ID: <20250224163306.cyodbzkidwk6bxvk@tomti.i.net-space.pl>
References: <20250123174415.1251915-1-egori@altlinux.org>
 <20250123174415.1251915-2-egori@altlinux.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250123174415.1251915-2-egori@altlinux.org>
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

T24gVGh1LCBKYW4gMjMsIDIwMjUgYXQgMDg6NDQ6MTNQTSArMDMwMCwgRWdvciBJZ25hdG92IHdy
b3RlOgoKSSB0aGluayB5b3Ugc2hvdWxkIGV4cGxhaW4gaW4gdGhlIGNvbW1pdCBtZXNzYWdlIHdo
eSB0aGlzCnBhdGNoIGlzIG5lZWRlZC4KCj4gU2lnbmVkLW9mZi1ieTogRWdvciBJZ25hdG92IDxl
Z29yaUBhbHRsaW51eC5vcmc+Cj4gLS0tCj4gIGdydWItY29yZS9mcy94ZnMuYyB8IDIgKysKPiAg
MSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9mcy94ZnMuYyBiL2dydWItY29yZS9mcy94ZnMuYwo+IGluZGV4IDhlMDJhYjRhMzAuLjdjOTAz
ZjAxYTMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jCj4gKysrIGIvZ3J1Yi1jb3Jl
L2ZzL3hmcy5jCj4gQEAgLTEwNTMsNiArMTA1Myw4IEBAIGdydWJfeGZzX21vdW50IChncnViX2Rp
c2tfdCBkaXNrKQo+ICAJICAgICAgIGdydWJfY3B1X3RvX2JlNjQoZGF0YS0+c2Jsb2NrLnJvb3Rp
bm8pKTsKPgo+ICAgIGdydWJfeGZzX3JlYWRfaW5vZGUgKGRhdGEsIGRhdGEtPmRpcm9wZW4uaW5v
LCAmZGF0YS0+ZGlyb3Blbi5pbm9kZSk7Cj4gKyAgaWYgKGdydWJfZXJybm8pCgppZiAoZ3J1Yl9l
cnJubyAhPSBHUlVCX0VSUl9OT05FKQoKPiArICAgIGdvdG8gZmFpbDsKPgo+ICAgIHJldHVybiBk
YXRhOwo+ICAgZmFpbDoKCklmIHlvdSBmaXggdGhlc2UgdHdvIGlzc3VlcyB5b3UgY2FuIGFkZCBt
eSBSQi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
