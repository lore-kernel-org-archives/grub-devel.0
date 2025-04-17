Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A353C369C9
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 18:35:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5U4o-0007sQ-FR; Thu, 17 Apr 2025 14:35:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u5U4l-0007ok-Em
 for grub-devel@gnu.org; Thu, 17 Apr 2025 14:35:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u5U4j-0008UM-NJ
 for grub-devel@gnu.org; Thu, 17 Apr 2025 14:35:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41638 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2261973AblDQSe4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Apr 2025 20:34:56 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Apr 2025 20:34:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric Sandeen <sandeen@redhat.com>
Cc: grub-devel@gnu.org, linux-xfs@vger.kernel.org,
 Anthony Iliopoulos <ailiop@suse.com>,
 Marta Lewandowska <mlewando@redhat.com>, Jon DeVree <nuxi@vault24.org>
Subject: Re: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
Message-ID: <20250417183453.75qm4nt6otdktjij@tomti.i.net-space.pl>
References: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
 <0e47cb04-542c-460a-a5b9-e9b0f3ef6c1f@redhat.com>
 <5c60155e-baa6-4a6c-a872-587397cf677a@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5c60155e-baa6-4a6c-a872-587397cf677a@redhat.com>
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

T24gVHVlLCBBcHIgMTUsIDIwMjUgYXQgMDg6MDg6MTJQTSAtMDUwMCwgRXJpYyBTYW5kZWVuIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IENhbiBJIGJyaWJlIHNvbWVvbmUgdG8gbWVyZ2UgdGhpcyBm
aXgsIHBlcmhhcHM/IDspCj4KPiBPbiAzLzI3LzI1IDI6NDggUE0sIEVyaWMgU2FuZGVlbiB3cm90
ZToKPiA+IEdydWIgZm9sa3MsIHBpbmcgb24gdGhpcz8gSXQgaGFzIDIgcmV2aWV3cyBhbmQgdGVz
dGluZyBidXQgSSBkb24ndCBzZWUgaXQKPiA+IG1lcmdlZCB5ZXQuCgpIdWghIFRoaXMgc29tZWhv
dyBmYWxsZW4gdGhyb3VnaCB0aGUgY3JhY2tzLiBTb3JyeSBhYm91dCB0aGF0Li4uCgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
