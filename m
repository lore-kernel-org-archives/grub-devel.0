Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E577CA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 13:40:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up5Vw-0007t5-Ow; Thu, 21 Aug 2025 09:39:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1up5Vu-0007sJ-56
 for grub-devel@gnu.org; Thu, 21 Aug 2025 09:39:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1up5Vl-0000Ic-5Q
 for grub-devel@gnu.org; Thu, 21 Aug 2025 09:39:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43436 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2273207AblHUNjR (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 21 Aug 2025 15:39:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 21 Aug 2025 15:39:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: km@mkukri.xyz
Cc: grub-devel@gnu.org, Mate Kukri <mate.kukri@canonical.com>
Subject: Re: [PATCH] util/bash-completion.d/Makefile.am: s/mkrescure/mkrescue/g
Message-ID: <20250821133916.x27qgaxkpp7kebcw@tomti.i.net-space.pl>
References: <20250819131310.1256994-1-km@mkukri.xyz>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250819131310.1256994-1-km@mkukri.xyz>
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

T24gVHVlLCBBdWcgMTksIDIwMjUgYXQgMDI6MTM6MTBQTSArMDEwMCwga21AbWt1a3JpLnh5eiB3
cm90ZToKPiBGcm9tOiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Cj4KPiBU
aGlzIGlzIGEgdHlwbyB0aGF0IHdhcyBzdG9wcGluZyB0aGlzIGJhc2gtY29tcGxldGlvbiBmcm9t
IGJlaW5nCj4gaW5zdGFsbGVkLgo+Cj4gU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5r
dWtyaUBjYW5vbmljYWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
