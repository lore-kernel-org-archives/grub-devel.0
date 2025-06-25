Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 39981C7115C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 12:28:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUPEA-00017o-SG; Wed, 25 Jun 2025 08:27:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUPE5-00016l-Sm
 for grub-devel@gnu.org; Wed, 25 Jun 2025 08:27:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUPE0-0001Zd-Ts
 for grub-devel@gnu.org; Wed, 25 Jun 2025 08:27:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46210 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1842551AblFYM1a (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Jun 2025 14:27:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Jun 2025 14:27:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 3/6] loader/efi/linux: Do not pass excessive size for
 source string
Message-ID: <20250625122729.mnsorcgil3l7homj@tomti.i.net-space.pl>
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
 <20250625064229.17960-3-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250625064229.17960-3-frediano.ziglio@cloud.com>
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

T24gV2VkLCBKdW4gMjUsIDIwMjUgYXQgMDc6NDI6MjRBTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFRoZSBzaXplIHBhc3NlZCB0byBncnViX3V0ZjhfdG9f
dXRmMTYgZm9yIHRoZSBzb3VyY2Ugc3RyaW5nIGlzCj4gdXNlZCBhcyBhIGxpbWl0IGZvciB0aGUg
c3RyaW5nIGlmIE5VTCBjaGFyYWN0ZXIgaXMgbm90IGVuY291bnRlcmVkCj4gaG93ZXZlciBsZW4s
IHdoaWNoIGlzIHN0cmxlbihzcmMpKjIrMiBpcyBzdXJlbHkgZ3JlYXRlciB0aGFuCj4gc3RybGVu
KHNyYykuCj4gUGFzcyAoZ3J1Yl9zaXplX3QpIC0xIHRvIGNvbnNpZGVyIG9ubHkgTlVMIHRlcm1p
bmF0b3IuCgpXZSBzaG91bGQgbm90IGJsaW5kbHkgYXNzdW1lIHRoZSBOVUwgaXMgaW5zZXJ0ZWQg
YnkgdGhlIGxvYWRlci4KU28sIHN0aWxsIGxlbiBzaG91bGQgYmUgdXNlZCBhcyBhIHNhZmV0eSBu
ZXQuIE9yIHNvbWV0aGluZyBlbHNlCmlmIHlvdSB0aGluayBsZW4gaXMgd3JvbmcuLi4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
