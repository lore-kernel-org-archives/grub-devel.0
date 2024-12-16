Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0ED4AE77180
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 16:38:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNE6y-0005ug-AF; Mon, 16 Dec 2024 11:38:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tNE6w-0005uK-LB
 for grub-devel@gnu.org; Mon, 16 Dec 2024 11:38:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tNE6v-00023Q-71
 for grub-devel@gnu.org; Mon, 16 Dec 2024 11:38:22 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60900 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2247791AbkLPQiQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Dec 2024 17:38:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Dec 2024 17:38:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: Scottie Shore <scottie.shore@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/6 v12] lvm: Match all lvm segments before validation
Message-ID: <20241216163813.fi4z5mxdmmliw5iy@tomti.i.net-space.pl>
References: <CAOCpoWdWpJH4tLd7dxQ1UHPbEQpL-ijcthD9E=UnOZa7exaQFA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWdWpJH4tLd7dxQ1UHPbEQpL-ijcthD9E=UnOZa7exaQFA@mail.gmail.com>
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

T24gU2F0LCBEZWMgMDcsIDIwMjQgYXQgMDk6Mzc6NTlQTSAtMDUwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IHB2IG1hdGNoaW5nIG11c3QgYmUgY29tcGxldGVseSBmaW5pc2hlZCBiZWZv
cmUgdmFsaWRhdGluZyBhCj4gdm9sdW1lLCBvdGhlcndpc2UgcmVmZXJlbmNlZCByYWlkIHN0cmlw
ZXMgbWF5IG5vdCBoYXZlIHB2Cj4gZGF0YSBhcHBsaWVkIHlldAo+Cj4gVGhpcyBjaGFuZ2UgaXMg
cmVxdWlyZWQgZm9yIGludGVncml0eSAmIGNhY2hldm9sIHN1cHBvcnQKPgo+IFNpZ25lZC1vZmYt
Ynk6IFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4KClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
