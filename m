Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A034C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:28:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQpB-0001d6-9J; Wed, 12 Jun 2024 12:27:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQpA-0001cl-95
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:27:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQp8-0006tX-Rn
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:27:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48658 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2227548AbkFLQ1o (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:27:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:27:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Better UEFI firmware handling in tests
Message-ID: <20240612162743.ubgu5puvp2yycbqk@tomti.i.net-space.pl>
References: <cover.1717900563.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1717900563.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gU2F0LCBKdW4gMDgsIDIwMjQgYXQgMDk6NDI6MzNQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIGZpcnN0IHBhdGNoIG1vdmVzIGF3YXkgZnJvbSB1c2luZyAtYmlvcyB3aGlj
aCBhcHBlYXJzIHRvIGJlIGEgYmVzdAo+IHByYWN0aWNlLiBBbmQgdGhlIHNlY29uZCBwYXRjaCBh
bGxvd3MgdGhlIGZpcm13YXJlIHRvIGJlIGZvdW5kIGluIHRoZQo+IHNvdXJjZSBkaXJlY3Rvcnkg
b3Igc3lzdGVtIGRpcmVjdG9yeSwgaW4gY2FzZSB0aGUgdGVzdGVyIGRvZXMgbm90IHdhbnQKPiB0
byB1c2Ugc3lzdGVtIGZpcm13YXJlcyBvciBpcyBub3Qgb24gYSBEZWJpYW4gc3lzdGVtLgo+Cj4g
R2xlbm4KPgo+IEdsZW5uIFdhc2hidXJuICgyKToKPiAgIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbDog
VXNlIHBmbGFzaCBpbnN0ZWFkIG9mIC1iaW9zIHRvIGxvYWQgVUVGSQo+ICAgICBmaXJtd2FyZQo+
ICAgdGVzdHMvdXRpbC9ncnViLXNoZWxsOiBBZGQgZmxleGliaWxpdHkgaW4gUUVNVSBmaXJtd2Fy
ZSBoYW5kbGluZwoKRm9yIGJvdGggcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
