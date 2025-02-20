Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D81B9C021B1
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 16:16:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tl9Dh-0004Kj-AP; Thu, 20 Feb 2025 11:16:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl9Dc-00047S-8n
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:16:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl9Da-0007As-Kc
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:16:07 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48382 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198126AblBTQQF (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Feb 2025 17:16:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Feb 2025 17:16:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leo Sandoval <lsandova@redhat.com>
Cc: grub-devel@gnu.org, benh@kernel.crashing.org
Subject: Re: [PATCH] term/nns8250-spcr: return if redirection is disabled
Message-ID: <20250220161604.nkzque5bpay6km3j@tomti.i.net-space.pl>
References: <20250121170126.295745-1-lsandova@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250121170126.295745-1-lsandova@redhat.com>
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

T24gVHVlLCBKYW4gMjEsIDIwMjUgYXQgMTE6MDE6MjZBTSAtMDYwMCwgTGVvIFNhbmRvdmFsIHdy
b3RlOgo+IEZyb206IEJlbmphbWluIEhlcnJlbnNjaG1pZHQgPGJlbmhAa2VybmVsLmNyYXNoaW5n
Lm9yZz4KPgo+IFRoZSBNaWNyb3NvZnQgc3BlYyBmb3IgU1BDUiBzYXlzICJUaGUgYmFzZSBhZGRy
ZXNzIG9mIHRoZSBTZXJpYWwgUG9ydCByZWdpc3Rlcgo+IHNldCBkZXNjcmliZWQgdXNpbmcgdGhl
IEFDUEkgR2VuZXJpYyBBZGRyZXNzIFN0cnVjdHVyZSwgb3IgMCBpZiBjb25zb2xlCj4gcmVkaXJl
Y3Rpb24gaXMgZGlzYWJsZWQuIiBzbyByZXR1cm4gaWYgZGlzYWJsZSAoYmFzZSBhZGRyZXNzID0g
MCkuIElmIHRoaXMgY2hlY2sKPiBpcyBub3QgZG9uZSwgd2UgbWF5IGdldCBpbnZhbGlkIHBvcnRz
IGZvciB0aG9zZSBwYXJ0aWN1bGFyIG1hY2hpbmVzIHRoYXQKPiByZWRpcmVjdGlvbiBpcyBkaXNh
YmxlZCBhbmQgYXQgc29tZSBwb2ludCBoYW5naW5nIHRoZSBib290aW5nIGV4ZWN1dGlvbiB3aGVu
Cj4gcmVhZGluZyB0aGUgZ3J1Yi5jZmcgY29uZmlndXJhdGlvbiBmaWxlLgo+Cj4gU2lnbmVkLW9m
Zi1ieTogQmVuamFtaW4gSGVycmVuc2NobWlkdCA8YmVuaEBrZXJuZWwuY3Jhc2hpbmcub3JnPgo+
IFJldmlld2VkLWJ5OiBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhhdC5jb20+CgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
