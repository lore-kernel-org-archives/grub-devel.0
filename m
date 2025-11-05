Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 245B7CCF9F8
	for <grub-devel@archiver.kernel.org>; Wed,  5 Nov 2025 19:12:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGivI-0003gM-Lc; Wed, 05 Nov 2025 14:12:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGivG-0003gA-0K
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:11:58 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGivE-0006gQ-IL
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:11:57 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39656 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206651AblKETLy (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Nov 2025 20:11:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Nov 2025 20:11:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Adding a failure check after grub_malloc()
Message-ID: <20251105191153.zguc7jtnnyfxfjg3@tomti.i.net-space.pl>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251028163202.63905-1-avnish@linux.ibm.com>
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

T24gVHVlLCBPY3QgMjgsIDIwMjUgYXQgMTA6MDE6NThQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gVGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBhIE5VTEwgY2hlY2sgYWZ0ZXIgY2FsbGlu
ZyBncnViX21hbGxvYygpLgo+IE1pc3NpbmcgYSBmYWlsdXJlIGNoZWNrIGFmdGVyIGNhbGxpbmcg
Z3J1Yl9tYWxsb2MoKSBjYW4gbGVhZCB0byB1bmRlZmluZWQKPiBiZWhhdmlvci4gSWYgdGhlIGFs
bG9jYXRpb24gZmFpbHMgYW5kIHJldHVybnMgTlVMTCwgc3Vic2VxdWVudCBkZXJlZmVyZW5jaW5n
Cj4gb3Igd3JpdGluZyB0byB0aGUgcG9pbnRlciB3aWxsIGxpa2VseSByZXN1bHQgaW4gYSBydW50
aW1lIGVycm9yIHN1Y2ggYXMKPiBhIHNlZ21lbnRhdGlvbiBmYXVsdC4KPgo+IFBhdGNoIDEvNCAo
MDAwMS1ub3JtYWwtQWRkaW5nLWEtZ3J1Yl9tYWxsb2MtZmFpbHVyZS1jaGVjay1pbi1jb21wbGV0
aW9uLWMucGF0Y2gpCj4gUGF0Y2ggMi80ICgwMDAyLUFkZGluZy1hLWdydWJfbWFsbG9jLWZhaWx1
cmUtY2hlY2staW4tbXNkb3MtYy5wYXRjaCkKPiBQYXRjaCAzLzQgKDAwMDMtQWRkaW5nLWEtZ3J1
Yl9tYWxsb2MtZmFpbHVyZS1jaGVjay1pbi1tbWFwLWMucGF0Y2gpCj4gUGF0Y2ggNC80ICgwMDA0
LUFkZGluZy1hLWdydWJfbWFsbG9jLWZhaWx1cmUtY2hlY2staW4tbGVnYWN5X3BhcnNlLWMucGF0
Y2gpCj4KPiBBdm5pc2ggQ2hvdWhhbiAoNCk6Cj4gIG5vcm1hbDogQWRkaW5nIGEgZ3J1Yl9tYWxs
b2MgZmFpbHVyZSBjaGVjayBpbiBjb21wbGV0aW9uLmMKPiAgQWRkaW5nIGEgZ3J1Yl9tYWxsb2Mg
ZmFpbHVyZSBjaGVjayBpbiBtc2Rvcy5jCj4gIEFkZGluZyBhIGdydWJfbWFsbG9jIGZhaWx1cmUg
Y2hlY2sgaW4gbW1hcC5jCj4gIEFkZGluZyBhIGdydWJfbWFsbG9jIGZhaWx1cmUgY2hlY2sgaW4g
bGVnYWN5X3BhcnNlLmMKCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KClRoYW5rIHlvdSBmb3IgZml4aW5nIHRoZXNl
IGlzc3VlcyEKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
