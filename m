Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D7FF9C5AD49
	for <grub-devel@archiver.kernel.org>; Wed, 28 May 2025 14:02:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKHLP-0005V4-Us; Wed, 28 May 2025 10:01:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKHLJ-0005Tf-4t
 for grub-devel@gnu.org; Wed, 28 May 2025 10:01:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKHLH-0004GO-Nc
 for grub-devel@gnu.org; Wed, 28 May 2025 10:01:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55748 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843058AblE1OBL (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 May 2025 16:01:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 May 2025 16:01:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "Sumeet R.P." <sumeet4linux@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: Load single binary under grub
Message-ID: <20250528140108.3g66izktifg4nqt4@tomti.i.net-space.pl>
References: <CAJ9orWSDc+VVEcWwZ0TFBJToXQErPdQXhkHGpcibn0UmJZCcpQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAJ9orWSDc+VVEcWwZ0TFBJToXQErPdQXhkHGpcibn0UmJZCcpQ@mail.gmail.com>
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

T24gV2VkLCBNYXkgMjgsIDIwMjUgYXQgMDk6MTY6MjFBTSArMDUzMCwgU3VtZWV0IFIuUC4gd3Jv
dGU6Cj4gSGksCj4KPiBDYW4gd2UgcGFzcyBhbmQgbG9hZCB0aGUgc2luZ2xlIGJpbmFyeSB1bmRl
ciBncnViIHdpdGggVUVGSSBzdXBwb3J0P8KgCj4gVGhpcyBzaW5nbGUgYmluYXJ5IGNvbnRhaW5z
IHRoZSB2bWxpbnV6IGFuZCBpbml0cmQgaW1hZ2VzLsKgCgpBcmUgeW91IGFza2luZyBhYm91dCBV
S0kgc3VwcG9ydD8gVGhpcyBpcyBXSVAuLi4KT3IgeW91IGNhbiB1c2UgY2hhaW5sb2FkZXIgZm9y
IHRpbWUgYmVpbmcuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
