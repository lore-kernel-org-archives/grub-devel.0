Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C396CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 16:18:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4M00-0001zg-Fb; Thu, 02 Oct 2025 12:17:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4Lzx-0001zG-Mi
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:17:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4Lzk-0001Xx-8U
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:17:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33352 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278106AblJBQRW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 18:17:22 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 18:17:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3 9/9] docs: add Btrfs env block and special env vars
Message-ID: <20251002161710.nywfcnklpadfonpu@tomti.i.net-space.pl>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-10-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002064622.154952-10-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 T_SPF_HELO_TEMPERROR=0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDI6NDY6MjJQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBVcGRhdGUgZ3J1Yi50ZXhpIHRvIGRlc2NyaWJlIHRoZSBl
eHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayBpbiB0aGUKPiByZXNlcnZlZCBhcmVhIG9mIEJ0cmZz
IGhlYWRlciB1c2VkIGZvciBncnViLXJlYm9vdCBhbmQgc2F2ZWRlZmF1bHQsIGFuZAo+IGFkZCBh
IHNlY3Rpb24gZG9jdW1lbnRpbmcgdGhlIHNhdmVkX2VudHJ5LCBuZXh0X2VudHJ5LCBhbmQgZW52
X2Jsb2NrCj4gdmFyaWFibGVzLgo+Cj4gU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNo
YW5nQHN1c2UuY29tPgo+IFJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5j
b20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
