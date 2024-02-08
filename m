Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDF01C4828F
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 18:31:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rY9BC-00026K-Si; Thu, 08 Feb 2024 13:31:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY9B9-000217-Em
 for grub-devel@gnu.org; Thu, 08 Feb 2024 13:31:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY9B6-0001xT-La
 for grub-devel@gnu.org; Thu, 08 Feb 2024 13:31:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47692 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2212898AbkBHSbN (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Feb 2024 19:31:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Feb 2024 19:31:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: Use `GRUB_DISTRIBUTOR` value as EFI boot
 option title
Message-ID: <20240208183112.zgxf2mhaxeo3jwt7@tomti.i.net-space.pl>
References: <20240201092916.53774-1-mate.kukri@canonical.com>
 <CAAfJHtoBKN2dGEFC_nd_wAJgFXUQ5OkTKBj6SXyzpOSeqEN8TQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAfJHtoBKN2dGEFC_nd_wAJgFXUQ5OkTKBj6SXyzpOSeqEN8TQ@mail.gmail.com>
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

T24gVGh1LCBGZWIgMDEsIDIwMjQgYXQgMTA6MDk6MDRBTSArMDAwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBXZSBhcmUgZ29pbmcgdG8gYmUgc2hpcHBpbmcgc29tZXRoaW5nIGxpa2UgdGhpcyBpbiBV
YnVudHUgYXMgd2Ugd291bGQKPiBsaWtlIG91ciBib290IGVudHJpZXMgdG8gYmUgY2FsbGVkICJV
YnVudHUiIGluc3RlYWQgb2YgInVidW50dSIuCj4KPiBJIHdvbmRlciBpZiBvdGhlciB1c2VycyBv
ZiBHUlVCIHdvdWxkIGZpbmQgdGhpcyBuYW1pbmcgYXBwcm9hY2gKPiBiZXR0ZXIsIEkgY291bGQg
Z2F0ZSB0aGlzIGJlaGluZCBhIGNvbW1hbmQgbGluZSBvcHRpb24gaWYgdGhlIHBhdGNoCj4gaXMg
ZWFzaWVyIHRvIGFjY2VwdCB0aGF0IHdheS4KPgo+IEEgbm90ZSBoZXJlIGlzIHRoYXQsIHRoZSBX
aW5kb3dzIHBsYXRmb3JtIGVmaXZhciBjb2RlIHNob3VsZCBiZSBmaXhlZAo+IGlmIHRoaXMgZ2V0
dGluZyBtZXJnZWQsIGJ1dCBteSBmaXJzdCBhdHRlbXB0IHRvIGRvIHNvIGVuZGVkIGluCj4gZnJ1
c3RyYXRpb24sCj4gYmVjYXVzZSBpdCBkZWZpbml0ZWx5IGRvZXMgbm90IGJlaGF2ZSB0aGUgc2Ft
ZSB3YXkgYXMgVW5peCwgbmFtZWx5Ogo+IC0gV2hlbiBsb29raW5nIGZvciBhbiBlbnRyeSB0byBy
ZS11c2UsIHRoZSBuYW1lIGNvbXBhcmlzb24gaXMKPiBjYXNlLXNlbnNpdGl2ZSBwcmVmaXggbWF0
Y2ggYXMgb3Bwb3NlZCB0byBhIGNhc2UtaW5zZW5zaXRpdmUgc3Vic3RyaW5nCj4gc2VhcmNoLgo+
IC0gVGhlIFdpbmRvd3MgY29kZSBqdXN0IHNlYXJjaGVzIGZvciBhbiBlbnRyeSB0byByZS11c2Us
IG9yIGFuIGVtcHR5Cj4gZW50cnkgdG8gZmlsbCwgYnV0IHVubGlrZSBVbml4LCB0aGUgZXhpc3Rp
bmcgZW50cmllcyB3aXRoIGEgbWF0Y2hpbmcKPiBuYW1lIGFyZSBub3QgZGVsZXRlZC4KCkkgd291
bGQgYmUgbW9yZSB0aGFuIGhhcHB5IGlmIHlvdSBwb3N0IHRoaXMgcGF0Y2ggdG9nZXRoZXIgd2l0
aCBXaW5kb3dzCmNvZGUgZml4LiBDb3VsZCB5b3UgZG8gdGhhdD8KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
