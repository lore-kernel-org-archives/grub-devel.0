Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01DE0C28B30
	for <grub-devel@archiver.kernel.org>; Thu, 20 Mar 2025 16:46:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvJ2O-0003TC-QJ; Thu, 20 Mar 2025 12:46:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tvJ1r-0003JK-Vt
 for grub-devel@gnu.org; Thu, 20 Mar 2025 12:46:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tvJ1q-0008O1-Cg
 for grub-devel@gnu.org; Thu, 20 Mar 2025 12:45:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40524 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2221601AblCTQpy (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Mar 2025 17:45:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Mar 2025 17:45:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: [PATCH] fs/ntfs: Check at->attr_cur after calling next_attribute()
Message-ID: <20250320164553.qgpt3msgworptzz5@tomti.i.net-space.pl>
References: <20250228130739.84606-2-b@horn.uk>
 <CAEaD8JOed3Sr2_MQAhnoWkHLFao-y8UyVBc8WK-WzA1F8Kvpaw@mail.gmail.com>
 <84ec51e6-1bf8-4658-8c40-50d54951af47@horn.uk>
 <CA+04=DaTj5yZ9wD7HY1ac6wtGDobjys1UwLVS9-cmvW3M1QR8A@mail.gmail.com>
 <CA+04=DY_9fPM_qxxK=fu9eFQvJG-wniLBB7A6Z_XbaNxBjSWdg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+04=DY_9fPM_qxxK=fu9eFQvJG-wniLBB7A6Z_XbaNxBjSWdg@mail.gmail.com>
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

T24gVHVlLCBNYXIgMTgsIDIwMjUgYXQgMDk6MjI6NDZBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFVubGVzcyBzb21lb25lIGVsc2UgaXMgYWxyZWFkeSB3b3JraW5nIG9uIHRoaXMs
IEkgc3RhcnRlZCB3b3JraW5nIG9uIGEgcGF0Y2gKPiBmb3IgdGhpcyBhcyB3ZWxsIGFzIGZpeGVz
IHRvIGNvcnJlY3QgdGhlIE5URlMgR3J1YiB0ZXN0IGZhaWx1cmVzIC0gSeKAmWxsCj4gaG9wZWZ1
bGx5IHN1Ym1pdCBzb21ldGhpbmcgZm9yIHJldmlldyBpbiBhIGZldyBkYXlzLgo+Cj4gT25jZSBp
dCBpcyBhdmFpbGFibGUgLSBhbnkgYWRkaXRpb25hbCB0ZXN0aW5nIHRoYXQgY2FuIGJlIGRvbmUg
d291bGQgYmUKPiBhcHByZWNpYXRlZC4KCkFuZHJldywgcGxlYXNlIHBvc3QgQiBIb3JuJ3MgdXBk
YXRlZCBwYXRjaCB0YWtpbmcgaW50byBhY2NvdW50IFZsYWRpbWlyJ3MKc3VnZ2VzdGlvbi4gSXQg
bG9va3MgdGhlIGlzc3VlIGlzIGhpdHRpbmcgbW9yZSBhbmQgbW9yZSBwZW9wbGUuCgpJdCB3b3Vs
ZCBiZSBuaWNlIGlmIHlvdSBDQyBmb2xrcyB3aG8gYXJlIGludm9sdmVkIGluIHRoZSBkaXNjdXNz
aW9uIGhlcmUKYW5kIGluIGFub3RoZXIgdGhyZWFkIFsxXS4KCkRhbmllbAoKWzFdIGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvYmUwNTRkNWNhY2E3OTU2ZDViMzUyZDI1MjZiOTQ3
YjYzNjhjY2E2Ny5jYW1lbEB6LTUxLmRlL1QvI21iYzNiMjJkMjBkMzFkMjc2NWZiYzRhMmFjMjA1
MTk0MDQxZGZkNmI3CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
