Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F3D75C282EC
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 14:02:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsj8l-000500-Af; Thu, 13 Mar 2025 10:02:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsj8i-0004xh-WD
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:02:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsj8h-0004h6-EQ
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:02:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57526 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2240908AblCMOCW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 15:02:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 15:02:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Subject: Re: [PATCH v3 07/10] tpm2_key_protector: Support NV index handles
Message-ID: <20250313140220.luzj4kfxm5trdt3z@tomti.i.net-space.pl>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-8-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250113030713.2119-8-glin@suse.com>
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

T24gTW9uLCBKYW4gMTMsIDIwMjUgYXQgMTE6MDc6MTBBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gUHJldmlvdXNseSwgTlYgaW5kZXggbW9kZSBvbmx5IHN1cHBvcnRl
ZCBwZXJzaXN0ZW50IGhhbmRsZXMgd2hpY2ggYXJlCj4gb25seSBmb3IgVFBNIG9iamVjdHMuCj4K
PiBPbiB0aGUgb3RoZXIgaGFuZCwgdGhlICJOViBpbmRleCIgaGFuZGxlIGFsbG93cyB0aGUgdXNl
ci1kZWZpbmVkIGRhdGEsCj4gc28gaXQgY2FuIGJlIGFuIGFsdGVybmF0aXZlIHRvIHRoZSBrZXkg
ZmlsZSBhbmQgc3VwcG9ydCBUUE0gMi4wIEtleQo+IEZpbGUgZm9ybWF0IGltbWVkaWF0ZWx5Lgo+
Cj4gVGhlIGZvbGxvd2luZyB0cG0yLXRvb2xzIGNvbW1hbmRzIHN0b3JlIHRoZSBnaXZlbiBrZXkg
ZmlsZSwgc2VhbGVkLnRwbSwKPiBpbiBlaXRoZXIgVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQgb3Ig
dGhlIHJhdyBmb3JtYXQgaW50byB0aGUgTlYgaW5kZXgKPiBoYW5kbGUgMHgxMDAwMDAwLgo+Cj4g
ICAjIHRwbTJfbnZkZWZpbmUgLUMgbyBcCj4gICAgICAgLWEgIm93bmVycmVhZHxvd25lcndyaXRl
IiBcCj4gICAgICAgLXMgJChzdGF0IC1jICVzIHNlYWxlZC50cG0pIFwKPiAgICAgICAweDEwMDAw
MDAKPiAgICMgdHBtMl9udndyaXRlIC1DIG8gLWkgc2VhbGVkLnRwbSAweDEwMDAwMDAKPgo+IFRv
IHVuc2VhbCB0aGUga2V5IGluIEdSVUIsIGFkZCB0aGUgJ3RwbTJfa2V5X3Byb3RlY3Rvcl9pbml0
JyBjb21tYW5kIHRvCj4gZ3J1Yi5jZmc6Cj4KPiAgIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0t
bW9kZT1udiAtLW52aW5kZXg9MHgxMDAwMDAwCj4gICBjcnlwdG9tb3VudCAtdSA8VVVJRD4gLS1w
cm90ZWN0b3IgdHBtMgo+Cj4gVG8gcmVtb3ZlIHRoZSBOViBpbmRleCBoYW5kbGU6Cj4KPiAgICMg
dHBtMl9udnVuZGVmaW5lIC1DIG8gMHgxMDAwMDAwCj4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
