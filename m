Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8760CD6ACF3
	for <grub-devel@archiver.kernel.org>; Wed, 27 Nov 2024 16:24:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGKpZ-0005zT-8r; Wed, 27 Nov 2024 11:23:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tGKpX-0005zI-8H
 for grub-devel@gnu.org; Wed, 27 Nov 2024 11:23:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tGKpV-000379-QV
 for grub-devel@gnu.org; Wed, 27 Nov 2024 11:23:55 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48854 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205551AbkK0QXv (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 27 Nov 2024 17:23:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 27 Nov 2024 17:23:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2 1/3] commands/ls: Allow printing mtime for file
 arguments
Message-ID: <20241127162349.jvd5p7sohyre76ow@tomti.i.net-space.pl>
References: <cover.1714214367.git.development@efficientek.com>
 <187a173d6e8a926e1b561cef30bbe80a4ef43682.1714214367.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <187a173d6e8a926e1b561cef30bbe80a4ef43682.1714214367.git.development@efficientek.com>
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

T24gU2F0LCBKdW4gMDgsIDIwMjQgYXQgMDQ6NTg6MzFQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gRmlsZSBhcmd1bWVudHMgd2VyZSBwcm9jZXNzZWQgZGlmZmVyZW50bHkgdGhhbiBm
aWxlcyBsaXN0ZWQgZnJvbSBkaXJlY3RvcnkKPiBhcmd1bWVudHMuIEEgc2lkZSBlZmZlY3Qgb2Yg
dGhpcyB3YXMgdGhhdCBtdGltZSB3YXMgbm90IHNob3duIGZvciBmaWxlCj4gYXJndW1lbnRzIHdo
ZW4gbG9uZyBsaXN0aW5nIHdhcyBlbmFibGVkLiBSZWZhY3RvciB0byBoYXZlIHRoZSBzYW1lIGNv
ZGUKPiBwYXRoIGZvciBwcmludGluZyBmaWxlcyB0aGF0IGFyZSBhcmd1bWVudHMgYW5kIG9uZXMg
dGhhdCBhcmUgY29udGFpbmVkIGluCj4gZGlyZWN0b3JpZXMuIFRoaXMgYWxzbyBoYXMgdGhlIGFk
ZGVkIGJlbmVmaXQgb2Ygc2ltcGxpZnlpbmcgdGhlIGNvZGUgcGF0aC4KCkkgdGhpbmsgeW91IGFy
ZSBkb2luZyBhdCBsZWFzdCB0aHJlZSBkaWZmZXJlbnQgdGhpbmdzIGluIHRoaXMgcGF0Y2guIEZp
cnN0CnlvdSBjaGFuZ2UgaG93IHByaW50X2ZpbGVzX2xvbmcoKSB3b3Jrcy4gVGhhbiB5b3UgcmVw
bGFjZSBwcmludF9maWxlcygpCmFuZCBwcmludF9maWxlc19sb25nKCkgd2l0aCBwcmludF9maWxl
cygpLiBBbmQgZmluYWxseSB5b3UgY2hhbmdlIGhvdyB0aGUKbHMgd29ya3MgaW4gZ2VuZXJhbC4g
U28sIEkgY2FuIHNlZSB0aHJlZSBwYXRjaGVzIGhlcmUuLi4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
