Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0BC3C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 16:37:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmbSQ-0000YG-6t; Mon, 24 Feb 2025 11:37:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbSG-0000WB-9K
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:37:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbSE-0008G1-Pd
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:37:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58002 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2243416AblBXQhM (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 17:37:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 17:37:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Egor Ignatov <egori@altlinux.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/3] fs/xfs: Fix grub_xfs_iterate_dir return value in
 case of failure
Message-ID: <20250224163711.o6e5suobv56kkynt@tomti.i.net-space.pl>
References: <20250123174415.1251915-1-egori@altlinux.org>
 <20250123174415.1251915-3-egori@altlinux.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250123174415.1251915-3-egori@altlinux.org>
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

T24gVGh1LCBKYW4gMjMsIDIwMjUgYXQgMDg6NDQ6MTRQTSArMDMwMCwgRWdvciBJZ25hdG92IHdy
b3RlOgo+IENvbW1pdCBlZjc4NTBjNzU3IGludHJvZHVjZWQgbXVsdGlwbGUgYm91bmRhcnkgY2hl
Y2tzIGluIGdydWJfeGZzX2l0ZXJhdGVfZGlyKCkKPiBidXQgaGFuZGxlZCB0aGUgZXJyb3IgaW5j
b3JyZWN0bHkgcmV0dXJuaW5nIGVycm9yIGNvZGUgaW5zdGVhZCBvZiAwLgo+Cj4gQWxzbyBjaGFu
Z2UgdGhlIGVycm9yIG1lc3NhZ2Ugc28gdGhhdCBpdCBkb2Vzbid0IG1hdGNoIHRoZSBtZXNzYWdl
Cj4gaW4gZ3J1Yl94ZnNfcmVhZF9pbm9kZSgpLgo+Cj4gRml4ZXM6IGVmNzg1MGM3NTcgKGZzL3hm
czogRml4IGlzc3VlcyBmb3VuZCB3aGlsZSBmdXp6aW5nIHRoZSBYRlMgZmlsZXN5c3RlbSkKPgo+
IFNpZ25lZC1vZmYtYnk6IEVnb3IgSWduYXRvdiA8ZWdvcmlAYWx0bGludXgub3JnPgoKUmV2aWV3
ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
