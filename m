Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41E5AC27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:04:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQS0-0000OR-88; Wed, 12 Jun 2024 12:03:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQRv-0000Je-To
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:03:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQRs-0001Ss-2S
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:03:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48484 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2227548AbkFLQDn (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:03:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:03:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 3/3] kern/efi/mm: Detect calls to grub_efi_drop_alloc()
 with wrong page counts
Message-ID: <20240612160342.qqhx4snfex35f6op@tomti.i.net-space.pl>
References: <20240612151421.1899178-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612151421.1899178-1-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6MTQ6MjFQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBTaWxlbnRseSBrZWVwaW5nIGVudHJpZXMgaW4gdGhlIGxpc3QgaWYgdGhlIGFkZHJlc3Mg
bWF0Y2hlcywgYnV0IHRoZQo+IHBhZ2UgY291bnQgZG9lc24ndCBpcyBhIGJhZCBpZGVhLCBhbmQg
Y2FuIGxlYWQgdG8gZG91YmxlIGZyZWVzLgo+Cj4gZ3J1Yl9lZmlfZnJlZV9wYWdlcygpIGhhdmUg
YWxyZWFkeSBmcmVlZCBwYXJ0cyBvZiB0aGlzIGJsb2NrIGJ5IHRoaXMKPiBwb2ludCwgYW5kIHRo
dXMga2VlcGluZyB0aGUgd2hvbGUgYmxvY2sgaW4gdGhlIGxpc3QgYW5kIGZyZWVpbmcgaXQgYWdh
aW4KPiBhdCBleGl0IGNhbiBsZWFkIHRvIGRvdWJsZSBmcmVlcy4KPgo+IFNpZ25lZC1vZmYtYnk6
IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
