Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD6B1CCD185
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 13:12:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6qRO-0004Gq-NO; Thu, 09 Oct 2025 09:12:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v6qRM-0004GB-1C
 for grub-devel@gnu.org; Thu, 09 Oct 2025 09:12:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v6qRA-0000kk-IA
 for grub-devel@gnu.org; Thu, 09 Oct 2025 09:12:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35600 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2275023AblJINLx (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 9 Oct 2025 15:11:53 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 9 Oct 2025 15:11:52 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com
Subject: Re: [PATCH] menuentry: Fix for out of bound issue
Message-ID: <20251009131152.sjhpay3eu2piokwa@tomti.i.net-space.pl>
References: <20251009091939.33266-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251009091939.33266-1-sudhakar@linux.ibm.com>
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

T24gVGh1LCBPY3QgMDksIDIwMjUgYXQgMDI6NDk6MzlQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgoKTWlzc2luZyAiRnJvbTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1AbGlu
dXguaWJtLmNvbT4iLi4uCgpJIHdpbGwgYWRkIGl0IGZvciB5b3UuLi4KCj4gQSBtZW51IGVudHJ5
IHdpdGggYW4gZW1wdHkgdGl0bGUgbGVhZHMgdG8gYW4gb3V0LW9mLWJvdW5kcyBhY2Nlc3MgYXQK
PiBjaCA9IHNyY1tsZW4gLSAxXSAoaS5lLiwgYHNyY2AgaXMgZW1wdHkgYW5kIGBsZW5gIGlzIHpl
cm8pLiBTbywgZml4aW5nCj4gdGhpcyBieSBjaGVja2luZyB0aGUgbWVudSBlbnRyeSB0aXRsZSBs
ZW5ndGggYW5kIHRocm93aW5nIGFuIGVycm9yIGlmCj4gdGhlIGxlbmd0aCBpcyB6ZXJvLgo+Cj4g
U2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1AbGludXguaWJtLmNvbT4K
PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
