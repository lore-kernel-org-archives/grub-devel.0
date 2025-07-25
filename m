Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B737C87FCE
	for <grub-devel@archiver.kernel.org>; Fri, 25 Jul 2025 13:02:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufI3G-0005ox-Ok; Fri, 25 Jul 2025 09:01:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ufHz0-0000jz-B4
 for grub-devel@gnu.org; Fri, 25 Jul 2025 08:57:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ufHyX-00005d-C4
 for grub-devel@gnu.org; Fri, 25 Jul 2025 08:56:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55588 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78589AblGYM4e (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 25 Jul 2025 14:56:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 25 Jul 2025 14:56:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] arm64/xen: Set correctly bootargs property for modules
Message-ID: <20250725125633.zajiuzv3jvgyweed@tomti.i.net-space.pl>
References: <20250721162559.460454-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250721162559.460454-1-frediano.ziglio@cloud.com>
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

TmV4dCB0aW1lIHdoZW4geW91IHBvc3QgWGVuIHBhdGNoZXMgcGxlYXNlIENDIFhlbi1kZXZlbCB0
b28uCgpPbiBNb24sIEp1bCAyMSwgMjAyNSBhdCAwNToyNTo1N1BNICswMTAwLCBGcmVkaWFubyBa
aWdsaW8gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gImNtZGxpbmVfc2l6ZSIgYWxyZWFkeSBhY2Nv
dW50IGZvciBOVUwgdGVybWluYXRvciwgeW91IGNhbiBzZWUKCllvdSBjYW4gZHJvcCBxdW90ZXMg
ZnJvbSBoZXJlLgoKPiB0aGlzIGluICJ4ZW5fYm9vdF9iaW5hcnlfbG9hZCIuCgp4ZW5fYm9vdF9i
aW5hcnlfbG9hZCgpIHdpdGhvdXQgcXVvdGVzIGluc3RlYWQuLi4KCj4gVGhlIHNhbWUgcHJvcGVy
dHkgaXMgc2V0IGNvcnJlY3RseSBmb3IgWGVuIGNvbW1hbmQgbGluZS4KPgo+IFNpZ25lZC1vZmYt
Ynk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KCkkgd2lsbCBm
aXggdGhlc2UgdHdvIG1pbm9yIGlzc3VlcyBmb3IgeW91LgoKU28sIFJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4uLgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
