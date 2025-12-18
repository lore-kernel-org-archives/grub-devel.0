Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5CFA2D6E2B1
	for <grub-devel@archiver.kernel.org>; Thu, 18 Dec 2025 17:29:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWHoH-0002Kt-9H; Thu, 18 Dec 2025 12:29:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWHoF-0002KS-QL
 for grub-devel@gnu.org; Thu, 18 Dec 2025 12:29:03 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWHoE-0002zp-Eh
 for grub-devel@gnu.org; Thu, 18 Dec 2025 12:29:03 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43926 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2283439AblLRR3A (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 18 Dec 2025 18:29:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 18 Dec 2025 18:28:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: George Hu <integral@archlinux.org>
Cc: grub-devel@gnu.org, Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH RESEND] lib/x86_64/setjmp: Use 32-bit zero idiom for
 shorter encoding
Message-ID: <20251218172859.mkvlqiiwt5ipgflq@tomti.i.net-space.pl>
References: <20251126084545.163625-2-integral@archlinux.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251126084545.163625-2-integral@archlinux.org>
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

T24gV2VkLCBOb3YgMjYsIDIwMjUgYXQgMDQ6NDU6NDZQTSArMDgwMCwgR2VvcmdlIEh1IHdyb3Rl
Ogo+IFN3aXRjaCBmcm9tIGB4b3JxICVyYXgsICVyYXhgIHRvIGB4b3JsICVlYXgsICVlYXhgLiBJ
biA2NC1iaXQgbW9kZSwKPiB6ZXJvaW5nIEVBWCBpbXBsaWNpdGx5IGNsZWFycyBSQVgsIGFuZCB0
aGUgMzItYml0IGZvcm0gZW5jb2RlcyBvbmUKPiBieXRlIHNtYWxsZXIgd2hpbGUga2VlcGluZyBp
ZGVudGljYWwgc2VtYW50aWNzLgo+Cj4gU2lnbmVkLW9mZi1ieTogR2VvcmdlIEh1IDxpbnRlZ3Jh
bEBhcmNobGludXgub3JnPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
