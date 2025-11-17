Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CC8FCE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 17:29:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL32n-0006v5-My; Mon, 17 Nov 2025 12:29:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL32m-0006uC-M9
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:29:36 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL32l-0002BP-7Z
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:29:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33270 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281139AblKQR3c (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Nov 2025 18:29:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Nov 2025 18:29:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH v2 3/4] bootstrap: Condense and simplify LINGUAS generation
Message-ID: <20251117172931.n43mzuoozzdstbpc@tomti.i.net-space.pl>
References: <cover.1762844371.git.development@efficientek.com>
 <b9bbe64cd8b85d52fa94b740026991b0528289d6.1762844371.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b9bbe64cd8b85d52fa94b740026991b0528289d6.1762844371.git.development@efficientek.com>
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

T24gVHVlLCBOb3YgMTEsIDIwMjUgYXQgMDE6MTM6MjhBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gUmVtb3ZlIHVubmVjZXNzYXJ5IHN1YnNoZWxscy4gTG9vcCBvdmVyIGF1dG9nZW5l
cmF0ZWQgcG8gZmlsZXMgb25seSBvbmNlLgo+IFVzZSBleGlzdGluZyBMSU5HVUFTIGNyZWF0ZWQg
YnkgYm9vdHN0cmFwIGluc3RlYWQgb2YgZmluZGluZyBwbyBmaWxlcwo+IGFnYWluLgo+Cj4gU2ln
bmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4K
PiAtLS0KPiAgYm9vdHN0cmFwLmNvbmYgfCAxOSArKysrKysrLS0tLS0tLS0tLS0tCj4gIDEgZmls
ZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2Jvb3RzdHJhcC5jb25mIGIvYm9vdHN0cmFwLmNvbmYKPiBpbmRleCA3OWQ0MjQ4Yzg0YWEu
LjcxMDQ2OTJkNDNlYSAxMDA2NDQKPiAtLS0gYS9ib290c3RyYXAuY29uZgo+ICsrKyBiL2Jvb3Rz
dHJhcC5jb25mCj4gQEAgLTExMywxNyArMTEzLDEyIEBAIGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7
Cj4gICAgICAjIGxhbmd1YWdlcy4KPiAgICAgIGF1dG9nZW5lcmF0ZWQ9ImVuQHF1b3QgZW5AaGVi
cmV3IGRlQGhlYnJldyBlbkBjeXJpbGxpYyBlbkBncmVlayBlbkBhcmFiaWMgZW5AcGlnbGF0aW4g
ZGVfQ0giCj4KPiAtICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbwo+IC0gICAgICBybSAt
ZiAicG8vJHgucG8iOwo+IC0gICAgZG9uZQo+IC0KPiAtICAgICgKPiAtICAgICAgKAo+IC0gICAg
ICAgIGNkIHBvICYmIGxzICoucG98IGN1dCAtZC4gLWYxCj4gLSAgICAgICAgZm9yIHggaW4gJGF1
dG9nZW5lcmF0ZWQ7IGRvCj4gLSAgICAgICAgICAgIGVjaG8gIiR4IjsKPiAtICAgICAgICBkb25l
Cj4gLSAgICAgICkgfCBzb3J0IHwgdW5pcSB8IHhhcmdzCj4gLSAgICApID5wby9MSU5HVUFTCj4g
KyAgICB7Cj4gKyAgICAgIGxzIHBvLyoucG8gfCB4YXJncyAtTCAxMDAgYmFzZW5hbWUgLXMgLnBv
IC1hCgpJIHN1Z2dlc3QgdG8gYWRkICItciIgb3B0aW9uIHRvIHRoZSB4YXJncyBjb21tYW5kLgoK
PiArICAgICAgZm9yIHggaW4gJGF1dG9nZW5lcmF0ZWQ7IGRvCj4gKyAgICAgICAgcm0gLWYgInBv
LyR4LnBvIgo+ICsgICAgICAgIGVjaG8gIiR4Igo+ICsgICAgICBkb25lCj4gKyAgICB9IHwgc29y
dCB8IHVuaXEgfCB4YXJncyA+cG8vTElOR1VBUwoKRGl0dG8uLi4KCklmIHlvdSBmaXggdGhlc2Ug
bWlub3IgaXNzdWVzIHlvdSBjYW4gYWRkIG15IFJCIHRvIGFsbCBwYXRjaGVzLi4uCgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
