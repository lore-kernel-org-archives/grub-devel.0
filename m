Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87800C19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 14:45:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to1bg-0004dX-IM; Fri, 28 Feb 2025 09:44:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to1bc-0004aD-CG
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:44:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to1ba-0004QM-FU
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:44:47 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42962 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248035AblB1Oon (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Feb 2025 15:44:43 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Feb 2025 15:44:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: James Le Cuirot <chewi@gentoo.org>
Cc: grub-devel@gnu.org, James Le Cuirot <jlecuirot@microsoft.com>
Subject: Re: [PATCH] script/execute: Don't let trailing blank lines determine
 the return code
Message-ID: <20250228144441.vwfaml4lwdnw5cxv@tomti.i.net-space.pl>
References: <20241230105225.672563-1-chewi@gentoo.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241230105225.672563-1-chewi@gentoo.org>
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

T24gTW9uLCBEZWMgMzAsIDIwMjQgYXQgMTA6NTI6MjNBTSArMDAwMCwgSmFtZXMgTGUgQ3Vpcm90
IHdyb3RlOgo+IEZyb206IEphbWVzIExlIEN1aXJvdCA8amxlY3Vpcm90QG1pY3Jvc29mdC5jb20+
Cj4KPiBncnViX3NjcmlwdF9leGVjdXRlX3NvdXJjZWNvZGUoKSBwYXJzZXMgYW5kIGV4ZWN1dGVz
IGNvZGUgb25lIGxpbmUgYXQgYQo+IHRpbWUsIHVwZGF0aW5nIHRoZSByZXR1cm4gY29kZSBlYWNo
IHRpbWUgYmVjYXVzZSBvbmx5IHRoZSBsYXN0IGxpbmUKPiBkZXRlcm1pbmVzIHRoZSBmaW5hbCBz
dGF0dXMuIEhvd2V2ZXIsIHRyYWlsaW5nIG5ldyBsaW5lcyB3ZXJlIGFsc28KPiBleGVjdXRlZCwg
bWFza2luZyBhbnkgZmFpbHVyZSBvbiB0aGUgcHJldmlvdXMgbGluZS4gRml4IHRoaXMgYnkgb25s
eQo+IHRyeWluZyB0byBleGVjdXRlIHRoZSBjb21tYW5kIHdoZW4gdGhlcmUgaXMgYWN0dWFsbHkg
b25lIHByZXNlbnQuCj4KPiBUaGlzIGhhcyBwcmVzdW1hYmx5IG5ldmVyIGJlZW4gbm90aWNlZCBi
ZWNhdXNlIHRoaXMgY29kZSBpcyBub3QgdXNlZCBieQo+IHJlZ3VsYXIgZnVuY3Rpb25zLCBvbmx5
IGluIHNwZWNpYWwgY2FzZXMgbGlrZSBldmFsIGFuZCBtZW51IGVudHJpZXMuIFRoZQo+IGxhdHRl
ciBnZW5lcmFsbHkgZG9uJ3QgcmV0dXJuIGF0IGFsbCwgaGF2aW5nIGJvb3RlZCBhbiBPUy4gV2hl
biBmYWlsaW5nCj4gdG8gYm9vdCwgdXBzdHJlYW0gR1JVQiB0cmlnZ2VycyB0aGUgZmFsbGJhY2sg
bWVjaGFuaXNtIHJlZ2FyZGxlc3Mgb2YgdGhlCj4gcmV0dXJuIGNvZGUuCj4KPiBXZSBub3RpY2Vk
IHRoZSBwcm9ibGVtIHdoaWxlIHVzaW5nIFJlZCBIYXQncyBwYXRjaGVzLCB3aGljaCBjaGFuZ2Ug
dGhpcwo+IGJlaGF2aW91ciB0byB0YWtlIGFjY291bnQgb2YgdGhlIHJldHVybiBjb2RlLiBJbiB0
aGF0IGNhc2UsIGEgZmFpbHVyZQo+IHRha2VzIHlvdSBiYWNrIHRvIHRoZSBtZW51IHJhdGhlciB0
aGFuIHRyaWdnZXJpbmcgYSBmYWxsYmFjay4KPgo+IFNpZ25lZC1vZmYtYnk6IEphbWVzIExlIEN1
aXJvdCA8amxlY3Vpcm90QG1pY3Jvc29mdC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
