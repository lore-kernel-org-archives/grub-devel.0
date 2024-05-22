Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12766C25B7A
	for <grub-devel@archiver.kernel.org>; Wed, 22 May 2024 13:43:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s9mF9-0000n1-Kl; Wed, 22 May 2024 09:42:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s9mF7-0000lu-Dh
 for grub-devel@gnu.org; Wed, 22 May 2024 09:42:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s9mF5-0002VA-Ri
 for grub-devel@gnu.org; Wed, 22 May 2024 09:42:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55118 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2110348AbkEVNmy (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 May 2024 15:42:54 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 May 2024 15:42:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2 v2] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20240522134253.3ccf6ssxtx3d7z6x@tomti.i.net-space.pl>
References: <CAOCpoWcpGzR6EdWkaSq0bQoS=hUnNfjdOxSR4F2C7Dfa3LTbrw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWcpGzR6EdWkaSq0bQoS=hUnNfjdOxSR4F2C7Dfa3LTbrw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gRnJpLCBBcHIgMjYsIDIwMjQgYXQgMDg6NTk6MjFQTSAtMDQwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IEZyb20gNDIyNTJmMjUzYWM2ODViYmM3Y2VhMWY1Yzg5MTQ2ZWVlYWEzNjRm
MCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKPiBGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNp
bW9ucGF0cEBnbWFpbC5jb20+Cj4gRGF0ZTogU3VuLCAxOCBGZWIgMjAyNCAxODoyOTo0MyAtMDUw
MAo+IFN1YmplY3Q6IFtQQVRDSCAxLzJdIGRpc2svbHZtOiBNYWtlIGNhY2hlX2x2IG1vcmUgZ2Vu
ZXJpYyBhcwo+ICBpZ25vcmVkX2ZlYXR1cmVfbHYKClBsZWFzZSBleHBsYWluIGluIHRoZSBjb21t
aXQgbWVzc2FnZSB3aHkgdGhpcyBwYXRjaCBpcyBuZWVkZWQuCgpBZGRpdGlvbmFsbHksIHBhdGNo
IHNldCBtaXNzZXMgY292ZXIgbGV0dGVyLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
