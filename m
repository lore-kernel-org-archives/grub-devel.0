Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 11830C36002
	for <grub-devel@archiver.kernel.org>; Wed,  9 Apr 2025 14:29:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2WQU-0005Wh-Pd; Wed, 09 Apr 2025 10:29:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u2WQS-0005Vy-Sy
 for grub-devel@gnu.org; Wed, 09 Apr 2025 10:29:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u2WQR-0003gk-I9
 for grub-devel@gnu.org; Wed, 09 Apr 2025 10:29:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43230 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1943409AblDIO3F (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 9 Apr 2025 16:29:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 9 Apr 2025 16:29:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v10 01/12] Import libgcrypt 1.11
Message-ID: <20250409142902.6rsticmjuavh2etw@tomti.i.net-space.pl>
References: <20250408184800.3517114-1-phcoder@gmail.com>
 <20250408184800.3517114-2-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250408184800.3517114-2-phcoder@gmail.com>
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

T24gVHVlLCBBcHIgMDgsIDIwMjUgYXQgMDY6NDY6MThQTSArMDAwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBXZSBjdXJyZW50bHkgdXNlIGFuIG9sZCB2ZXJzaW9uIG9mIGxpYmNyeXB0
IHdoaWNoCj4gcmVzdWx0cyBpbiB1cyBoYXZpbmcgZmV3ZXIgY2lwaGVycyBhbmQgbWlzc2luZyBv
biBtYW55Cj4gb3RoZXIgaW1wcm92ZW1lbnRzLgoKUHl0aG9uIGNvbXBsYWlucy4uLgoKICBJbXBv
cnRpbmcgbGliZ2NyeXB0Li4uCiAgICBGaWxlICJ1dGlsL2ltcG9ydF9nY3J5LnB5IiwgbGluZSAy
NTIKICAgICAgZncud3JpdGUgKGYiICAgICx7ZXNjYXBlbmx9XG4iKQogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIF4KICBTeW50YXhFcnJvcjogaW52YWxpZCBzeW50YXgKCkl0IGxv
b2tzIG9sZGVyIHZlcnNpb25zIG9mIFB5dGhvbiBkbyBub3Qgc3VwcG9ydCBmLXN0cmluZ3MuCkkg
Y2FuIHNlZSBhIGZldyBpbnN0YW5jZXMgb2YgdGhlbS4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
