Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BAFD9D6ACF9
	for <grub-devel@archiver.kernel.org>; Thu, 18 Dec 2025 16:52:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWHEN-0002Af-OY; Thu, 18 Dec 2025 11:51:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWHEJ-0002A5-54
 for grub-devel@gnu.org; Thu, 18 Dec 2025 11:51:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWHEH-00082D-OY
 for grub-devel@gnu.org; Thu, 18 Dec 2025 11:51:54 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43846 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998669AblLRQvt (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 18 Dec 2025 17:51:49 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 18 Dec 2025 17:51:46 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: John Lane <john@lane.uk.net>,
 Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Patrick Steinhardt <ps@pks.im>
Subject: Re: bug #65889: cryptomount with keyfile fails because of shim lock
 verifier
Message-ID: <20251218165146.inpoojqztzpxaxf4@tomti.i.net-space.pl>
References: <d72bf438-2da6-4891-9204-f2dc0c649b73@ingobressler.net>
 <20251124103052.cffv43b4eavqscsu@tomti.i.net-space.pl>
 <12415d99-03ab-4d41-aa3d-b40b7f646120@ingobressler.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <12415d99-03ab-4d41-aa3d-b40b7f646120@ingobressler.net>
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

T24gVHVlLCBOb3YgMjUsIDIwMjUgYXQgMDY6MzQ6MjlQTSArMDEwMCwgSW5nbyBCcmXDn2xlciB3
cm90ZToKPiBIaSwKPgo+IHRoYW5rcyBmb3IgeW91ciBmZWVkYmFjayBzbyBmYXIhCj4gQXR0YWNo
ZWQgaXMgdGhlIHBhdGNoIGZpbGUgLSBJdCdzIGp1c3QgdGhlIHVuaWZpZWQgZGlmZiBvdXRwdXQg
aW4gYSBmaWxlLCByaWdodD8KCk1heSBJIGFzayB5b3UgdG8gdXNlICJnaXQgZm9ybWF0LXBhdGNo
IiBhbmQgImdpdCBzZW5kLWVtYWlsIiB0byBnZW5lcmF0ZQphbmQgc2VuZCBwYXRjaGVzPwoKQWRk
aXRpb25hbGx5LCBlYWNoIHBhdGNoIHNob3VsZCBoYXZlIHByb3BlciBjb21taXQgbWVzc2FnZSBh
bmQKU2lnbmVkLW9mZi1ieSB0YWcuIFlvdSBjYW4gZmluZCBnb29kIGV4YW1wbGVzIGluIHRoZSBH
UlVCIGdpdApyZXBvc2l0b3J5LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
