Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA072C4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 19:27:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8QDW-0005KZ-TJ; Wed, 29 Nov 2023 14:27:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8QDV-0005KH-4B
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:27:25 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8QDT-0006Zn-PS
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:27:24 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46312 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2209459AbjK2T1X (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 Nov 2023 20:27:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 Nov 2023 20:27:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4] grub-install: Delay copying files to {grubdir,
 platdir} after install_device was validated.
Message-ID: <20231129192721.jam4kuzzbdu4jaf7@tomti.i.net-space.pl>
References: <20231124083256.4140789-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231124083256.4140789-1-mate.kukri@canonical.com>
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

T24gRnJpLCBOb3YgMjQsIDIwMjMgYXQgMDg6MzI6NTdBTSArMDAwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBQcmV2aW91c2x5IGdydWItaW5zdGFsbCBjb3BpZWQgbW9kdWxlcyB0byBncnViZGlyIGJl
Zm9yZSBkb2luZyBhbnkgdmFsaWRhdGlvbiBvbgo+IHRoZSBpbnN0YWxsX2RldmljZS4KPgo+IFdo
ZW4gZ3J1Yi1pbnN0YWxsIHdhcyBjYWxsZWQgd2l0aCBhbiBpbnZhbGlkIGluc3RhbGxfZGV2aWNl
LCBtb2R1bGVzCj4gd2VyZSBhbHJlYWR5IGNvcGllZCB0byAvYm9vdCBiZWZvcmUgaXQgZm91bmQg
b3V0IGFuZCB3YXMgZm9yY2VkIHRvIHJlbHkKPiBvbiBhdGV4aXQgcm9sbGJhY2suCj4KPiBUaGlz
IHBhdGNoIGRlbGF5cyBjb3B5aW5nIHRoZSBtb2R1bGVzIGFmdGVyIGF0IGxlYXN0IHNvbWUgaW5z
dGFsbF9kZXZpY2UKPiB2YWxpZGF0aW9uIHdhcyBkb25lLCBhbmQgdGh1cyByZWR1Y2VzIHJlbGlh
bmNlIG9uIHN1Y2Nlc3NmdWwgcm9sbGJhY2suCj4KPiBTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3Jp
IDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
