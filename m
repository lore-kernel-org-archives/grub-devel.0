Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A2D1C27C77
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:03:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQQn-00082m-R1; Wed, 12 Jun 2024 12:02:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQQl-00081y-2D
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:02:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQQj-0001Ss-DH
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:02:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48474 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2227548AbkFLQC3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:02:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:02:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/3] kern/efi/mm: Change grub_efi_mm_add_regions() to
 keep track of map allocation size
Message-ID: <20240612160224.mcr3sb7zddxsr442@tomti.i.net-space.pl>
References: <20240612151051.1897689-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612151051.1897689-1-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6MTA6NDlQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBJZiB0aGUgbWFwIHdhcyB0b28gYmlnIGZvciB0aGUgaW5pdGlhbCBhbGxvY2F0aW9uLCBp
dCB3YXMgZnJlZWQgYW5kIHJlcGxhY2VkCj4gd2l0aCBhIGJpZ2dlciBvbmUsIGJ1dCB0aGUgZnJl
ZSBjYWxsIHN0aWxsIHVzZWQgdGhlIGhhcmQtY29kZWQgc2l6ZS4KPgo+IFNlZW1zIGxpa2UgdGhp
cyB3YXNuJ3QgaGl0IGZvciBhIGxvbmcgdGltZSwgYmVjYXVzZSBtb3N0IGZpcm13YXJlIG1hcHMK
PiBmaXQgaW50byAxMksuCj4KPiBUaGlzIGJ1ZyB3YXMgdHJpZ2VycmVkIG9uIFByb2plY3QgTXUg
ZmlybXdhcmUgd2l0aCBhIGJpZyBtZW1vcnkgbWFwLCBhbmQKPiByZXN1bHRzIGluIHRoZSBoZWFw
IGdldHRpbmcgdHJhc2hlZCBhbmQgdGhlIGZpcm13YXJlIEFTU0VSVElORyBvbgo+IGNvcnJ1cHRl
ZCBoZWFwIGd1YXJkIHZhbHVlcyB3aGVuIEdSVUIgZXhpdHMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBN
YXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
