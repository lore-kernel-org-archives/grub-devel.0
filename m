Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D0BBC282EC
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 14:27:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tre5X-0006EB-Ge; Mon, 10 Mar 2025 10:26:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tre5U-0006AY-9c
 for grub-devel@gnu.org; Mon, 10 Mar 2025 10:26:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tre5O-00088W-NH
 for grub-devel@gnu.org; Mon, 10 Mar 2025 10:26:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51980 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2264614AblCJO00 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 Mar 2025 15:26:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 Mar 2025 15:26:23 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests/util/grub-shell-luks-tester: Find cryptodisk by UUID
Message-ID: <20250310142623.fhlxlogu432kyudw@tomti.i.net-space.pl>
References: <20250306061843.3391672-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250306061843.3391672-1-development@efficientek.com>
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

T24gVGh1LCBNYXIgMDYsIDIwMjUgYXQgMTI6MTg6NDNBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gR1JVQiBoYXMgdGhlIGNhcGFiaWxpdHkgdG8gc2VhcmNoIGFsbCB0aGUgZGlza3Mg
Zm9yIGEgY3J5cHRvZGlzayBvZiBhCj4gZ2l2ZW4gVVVJRC4gVXNlIHRoaXMgaW5zdGVhZCBvZiBo
YXJkY29kaW5nIHdoaWNoIGRpc2sgaXMgdGhlIGNyeXB0b2Rpc2ssCj4gd2hpY2ggY2FuIGNoYW5n
ZSB3aGVuIGRldmljZXMgYXJlIGFkZGVkIG9yIHJlbW92ZWQsIG9yIHBvdGVudGlhbGx5IHdoZW4K
PiBRRU1VIGlzIHVwZ3JhZGVkLiBUaGlzIGNhbiBub3QgYmUgZG9uZSBmb3IgdGhlIGRldGFjaGVk
IGhlYWRlciB0ZXN0cwo+IGJlY2F1c2UgdGhlIGhlYWRlciBjb250YWlucyB0aGUgVVVJRC4KPgo+
IEFsc28sIGNhcGl0YWxpemUgY29tbWVudCBsaW5lcyBmb3IgY29uc2lzdGVuY3kuCj4KPiBTaWdu
ZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgoK
UmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5p
ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
