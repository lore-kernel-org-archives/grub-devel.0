Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4A22D78797
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 13:12:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWwkl-0000wv-QZ; Sat, 20 Dec 2025 08:12:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWwkV-0000wT-8V
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:11:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWwkT-0002HI-RH
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:11:54 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47582 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S997990AblLTNLq (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 14:11:46 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 14:11:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sridhar Markonda <sridharm@linux.ibm.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH] script/execute: Add NULL check for grub_calloc in
 gettext_append
Message-ID: <20251220131145.xxxig2wm3jse277m@tomti.i.net-space.pl>
References: <20251202070845.35256-1-sridharm@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251202070845.35256-1-sridharm@linux.ibm.com>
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

T24gVHVlLCBEZWMgMDIsIDIwMjUgYXQgMTI6Mzg6NDVQTSArMDUzMCwgU3JpZGhhciBNYXJrb25k
YSB3cm90ZToKPiBBZGQgYSBOVUxMIGNoZWNrIGFmdGVyIGdydWJfY2FsbG9jIGluIGdldHRleHRf
YXBwZW5kIHRvIGhhbmRsZSBhbGxvY2F0aW9uIGVycm9ycy4KPiBUaGlzIHByZXZlbnRzIHVzaW5n
IGEgTlVMTCBwb2ludGVyIGFuZCBzdG9wcyBjcmFzaGVzIGR1cmluZyBzdHJpbmcgdHJhbnNsYXRp
b24uCj4KPiBTaWduZWQtb2ZmLWJ5OiBTcmlkaGFyIE1hcmtvbmRhIDxzcmlkaGFybUBsaW51eC5p
Ym0uY29tPgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGlu
dXguaWJtLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
