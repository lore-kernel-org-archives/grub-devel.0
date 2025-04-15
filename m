Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE417C369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 15:01:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4hmp-0005v9-Fz; Tue, 15 Apr 2025 11:01:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4hmn-0005tR-B5
 for grub-devel@gnu.org; Tue, 15 Apr 2025 11:01:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4hml-0001zg-7N
 for grub-devel@gnu.org; Tue, 15 Apr 2025 11:01:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2269054AblDOPBO (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Apr 2025 17:01:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Apr 2025 17:01:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 5/5] loader/efi/linux: Use shim loader image handle
 where available
Message-ID: <20250415150113.qvcyq63wijcw4aul@tomti.i.net-space.pl>
References: <20250401102645.126390-1-mate.kukri@canonical.com>
 <20250401102645.126390-6-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250401102645.126390-6-mate.kukri@canonical.com>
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

T24gVHVlLCBBcHIgMDEsIDIwMjUgYXQgMTE6MjY6NDVBTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKCkkgdGhpbmsgeW91IHNob3VsZCBzaG9ydGx5IGV4cGxhaW4gaGVyZSB3aHkgdGhpcyBwYXRj
aCBpcyBuZWVkZWQuCgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fu
b25pY2FsLmNvbT4KCk90aGVyd2lzZSBwYXRjaCBMR1RNLi4uCgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
