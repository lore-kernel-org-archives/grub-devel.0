Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80BFDD6B6AD
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 16:40:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6Bjr-0000eE-K7; Wed, 30 Oct 2024 12:40:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6Bjo-0000dg-FC
 for grub-devel@gnu.org; Wed, 30 Oct 2024 12:40:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6Bjk-0005rs-PF
 for grub-devel@gnu.org; Wed, 30 Oct 2024 12:40:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53430 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2241538AbkJ3Qj6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Oct 2024 17:39:58 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Oct 2024 17:39:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leo Sandoval <lsandova@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 00/16] First Distro-agnostic series taken from Fedora
 Rawhide
Message-ID: <20241030163957.4hydi57jagra7nag@tomti.i.net-space.pl>
References: <20241010214334.1749167-1-lsandova@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241010214334.1749167-1-lsandova@redhat.com>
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

TGVvLAoKT24gVGh1LCBPY3QgMTAsIDIwMjQgYXQgMDM6NDM6MThQTSAtMDYwMCwgTGVvIFNhbmRv
dmFsIHdyb3RlOgo+IFRoaXMgaXMgdGhlIGZpcnN0IHBhdGNoIHNlcmllcywgdGFrZW4gZnJvbSBG
ZWRvcmEgUmF3aGlkZSBzcGVjIFsxXSB0aGF0Cj4gaXMgZGlzdHJvLWFnbm9zdGljLiBUaGUgZ29h
bCBpcyB0byBtZXJnZSBtb3N0IG9mIHRoZW0gc28gYWxsIHRoZSBjb21tdW5pdHkvZGlzdHJvcwo+
IHdvdWxkIGJlbmVmaXQuCgpJIHRoaW5rIGl0IHdpbGwgYmUgbXVjaCBlYXNpZXIgdG8gZGVhbCB3
aXRoIHBhdGNoZXMgaWYgc2VyaWVzIGNvbnRhaW4KanVzdCBzb21laG93IHJlbGF0ZWQgb25lcy4g
U28sIEkgdGhpbmsgd2Ugc2hvdWxkIGZvY3VzIG9uIEVGSSBhbmQgQnRyZnMKY2hhbmdlcyBmaXJz
dC4gSnVzdCBwb3N0IHR3byBzZXJpZXMgY29udGFpbmluZyB0aGVzZSB0d28gdGhpbmdzIG9ubHku
IFdlCmNhbiBnZXQgYmFjayB0byBvdGhlciBwYXRjaGVzIGZyb20gc2VyaWVzIHlvdSBzZW50IHdo
ZW4gd2UgbWVyZ2UgdGhlIEVGSQphbmQgQnRyZnMgc3R1ZmYuCgpBbnl3YXksIHRoYW5rIHlvdSBm
b3IgdGFraW5nIGEgc3RhYiBhdCB0aGlzLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
