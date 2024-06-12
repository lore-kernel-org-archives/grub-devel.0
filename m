Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C46EC27C7B
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:03:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQRE-0008AD-0p; Wed, 12 Jun 2024 12:03:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQRC-00089X-MB
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:03:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQRB-0001Ss-90
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:03:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48478 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2227548AbkFLQDA (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:03:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:02:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/3] kern/efi/mm: Change grub_efi_allocate_pages_real()
 to call semantically correct free function
Message-ID: <20240612160259.5h4iqazlhu56odl4@tomti.i.net-space.pl>
References: <20240612151051.1897689-1-mate.kukri@canonical.com>
 <20240612151051.1897689-2-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612151051.1897689-2-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6MTA6NTBQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBJZiB0aGUgZmlybXdhcmUgaGFwcGVucyB0byByZXR1cm4gMCBhcyBhbiBhZGRyZXNzIG9m
IGFsbG9jYXRlZCBwYWdlcywKPiBncnViX2VmaV9hbGxvY2F0ZV9wYWdlc19yZWFsKCkgdHJpZXMg
dG8gYWxsb2NhdGUgYSBuZXcgc2V0IG9mIHBhZ2VzLAo+IGFuZCB0aGVuIGZyZWUgdGhlIG9uZXMg
YXQgYWRkcmVzcyAwLgo+Cj4gSG93ZXZlciBhdCB0aGF0IHBvaW50IGdydWJfZWZpX3N0b3JlX2Fs
bG9jKCkgd2Fzbid0IHlldCBjYWxsZWQsIHNvCj4gZnJlZWluZyB0aGUgcGFnZXMgYXQgMCB1c2lu
ZyBncnViX2VmaV9mcmVlX3BhZ2VzKCkgd2hpY2ggY2FsbHMKPiBncnViX2VmaV9kcm9wX2FsbG9j
KCkgaXNuJ3QgbmVjZXNzYXJ5LCBzbyBsZXQncyBjYWxsIGItPmZyZWVfcGFnZXMoKQo+IGluc3Rl
YWQuCj4KPiBUaGUgY2FsbCB0byBncnViX2VmaV9kcm9wX2FsbG9jKCkgZG9lc24ndCBzZWVtIHBh
cnRpY3VsYXJseSBoYXJtZnVsLAo+IGJlY2F1c2UgaXQgc2VlbXMgdG8gZG8gbm90aGluZyBpZiB0
aGUgYWxsb2NhdGlvbiBpdCBpcyBhc2tlZCB0byBkcm9wCj4gaXNuJ3Qgb24gdGhlIGxpc3QsIGJ1
dCB0aGUgY2FsbCB0byBpdCBpcyBvYnZpb3VzbHkgdW5uZWNlc3NhcnkgaGVyZS4KPgo+IFNpZ25l
ZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
