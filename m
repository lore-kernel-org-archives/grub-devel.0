Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67D26C3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 14:52:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0LvZ-0001Xb-HB; Thu, 03 Apr 2025 10:52:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0Lus-0001Tj-O7
 for grub-devel@gnu.org; Thu, 03 Apr 2025 10:51:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0Luo-0003jI-RL
 for grub-devel@gnu.org; Thu, 03 Apr 2025 10:51:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33248 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1915150AblDCOv1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Apr 2025 16:51:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Apr 2025 16:51:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 3/7] Adjust import script, definitions and API users for
 libgcrypt 1.10
Message-ID: <20250403145126.n4clbdyjriroqf2i@tomti.i.net-space.pl>
References: <20250401125921.2794962-1-phcoder@gmail.com>
 <20250401125921.2794962-3-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250401125921.2794962-3-phcoder@gmail.com>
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

T24gVHVlLCBBcHIgMDEsIDIwMjUgYXQgMDM6NTg6NTRQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKCk1pc3NpbmcgY29tbWl0IG1lc3NhZ2UuLi4KCklzIGl0IHBvc3NpYmxlIHRv
IHNwbGl0IHRoaXMgcGF0Y2ggaW50byBzbWFsbGVyIG9uZXM/CgpBbmQgc2hvdWxkIG5vdCB0aGVz
ZSBjaGFuZ2VzIGdvIHRvIHNlcGFyYXRlIHBhdGNoZXMgaW4KZ3J1Yi1jb3JlL2xpYi9saWJnY3J5
cHQtcGF0Y2hlcz8KCkFkZGl0aW9uYWxseSwgZ2l0IGNvbXBsYWlucyBpbiB0aGF0IHdheToKCiAg
QXBwbHlpbmc6IEFkanVzdCBpbXBvcnQgc2NyaXB0LCBkZWZpbml0aW9ucyBhbmQgQVBJIHVzZXJz
IGZvciBsaWJnY3J5cHQgMS4xMAogIC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjg3ODogdHJhaWxp
bmcgd2hpdGVzcGFjZS4KCiAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6ODc5OiB0cmFpbGluZyB3
aGl0ZXNwYWNlLgoKICAuZ2l0L3JlYmFzZS1hcHBseS9wYXRjaDo4ODI6IHRyYWlsaW5nIHdoaXRl
c3BhY2UuCgogIC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjg5MjogdHJhaWxpbmcgd2hpdGVzcGFj
ZS4KCiAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6OTA0OiB0cmFpbGluZyB3aGl0ZXNwYWNlLgoK
ICB3YXJuaW5nOiBzcXVlbGNoZWQgMTUgd2hpdGVzcGFjZSBlcnJvcnMKICB3YXJuaW5nOiAyMCBs
aW5lcyBhZGQgd2hpdGVzcGFjZSBlcnJvcnMuCgpQcm9iYWJseSBhdCBsZWFzdCBzb21lIG9mIHRo
ZXNlIGlzc3VlcyBjb3VsZCBiZSBmaXhlZC4gSWYgbm90IGFsbC4uLgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
