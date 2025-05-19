Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D6A3C2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 16:56:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH3ms-0005oF-Cl; Mon, 19 May 2025 12:56:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uH3mq-0005nv-9q
 for grub-devel@gnu.org; Mon, 19 May 2025 12:56:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uH3mo-00089L-LD
 for grub-devel@gnu.org; Mon, 19 May 2025 12:56:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60046 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999101AblESQ4R (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 19 May 2025 18:56:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 19 May 2025 18:56:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 development@efficientek.com
Subject: Re: [PATCH 1/3] fs/ntfs: Correct some NTFS regressions
Message-ID: <20250519165615.7fwgmhgiyy4xi2tv@tomti.i.net-space.pl>
References: <20250517012646.73523-1-adhamilt@gmail.com>
 <20250517012646.73523-2-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250517012646.73523-2-adhamilt@gmail.com>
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

T24gRnJpLCBNYXkgMTYsIDIwMjUgYXQgMDg6MjY6NDRQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IDEuIENvcnJlY3QgbnRmc190ZXN0IHRlc3QgZmFpbHVyZXMgYXJvdW5kIGF0dGVt
cHRpbmcgdG8gdmFsaWRhdGUgYXR0cmlidXRlIGxpc3QgZW50cmllcyBhcyBhdHRyaWJ1dGVzLiBU
aGUgTlRGUyBjb2RlIHVzZXMgY29tbW9uIGxvZ2ljIGluIHNvbWUgcGxhY2VzIHRvIHBhcnNlIGJv
dGggYXR0cmlidXRlcyBhbmQgYXR0cmlidXRlX2xpc3RzIHdoaWNoIGNvbXBsaWNhdGVzIHZhbGlk
YXRpb24uCj4gMi4gQ29ycmVjdCBudGZzX3Rlc3QgdGVzdCBmYWlsdXJlcyBhcm91bmQgYXR0ZW1w
dGluZyB0byB2YWxpZGF0ZSBhdHRyaWJ1dGUgcnVuIGxpc3QgdmFsdWVzLiBUaGUgY2FsY3VsYXRp
b24gd2FzIGluY29ycmVjdCBmb3IgdGhlICdjdXJyJyB2YXJpYWJsZS4KClBsZWFzZSBzcGxpdCB0
aGlzIHBhdGNoIGludG8gMi4gRWFjaCBwYXRjaCBzaG91bGQgZG8gb25lIGxvZ2ljYWwgdGhpbmcK
YW5kIGhhdmUgcHJvcGVyIGRlc2NyaXB0aW9uIG9mIGEgcHJvYmxlbSBhbmQgZml4LiBBbmQgcGxl
YXNlIHdyYXAgbGluZXMKaW4gdGhlIGNvbW1pdCBtZXNzYWdlIGF0IGFyb3VuZCA4MCBjaGFyYWN0
ZXJzLgoKU2ltaWxhciBjb21tZW50IGFwcGxpZXMgdG8gdGhlIG90aGVyIHBhdGNoZXMuCgo+IEZp
eGVzOiAwNjdiNmQyMjVkNDgyMjgwYWJhZDAzOTQ0ZjA0ZTMwYWJjYmRhZmExCgpGaXhlczogMDY3
YjZkMjI1IChmcy9udGZzOiBJbXBsZW1lbnQgYXR0cmlidXRlIHZlcmlmaWNhdGlvbikKCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
