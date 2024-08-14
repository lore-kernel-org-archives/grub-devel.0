Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8434AC52D7D
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 15:40:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seG6k-0004ow-5v; Wed, 14 Aug 2024 11:40:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seG6g-0004oh-Nz
 for grub-devel@gnu.org; Wed, 14 Aug 2024 11:40:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seG6f-0000a8-4L
 for grub-devel@gnu.org; Wed, 14 Aug 2024 11:40:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33874 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2239816AbkHNPkK (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Aug 2024 17:40:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Aug 2024 17:40:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 04/25] libtasn1: use bound-checked _asn1_str_cat()
Message-ID: <20240814154008.biwulzoz6swvz4dz@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-5-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-5-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTg6NDdQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gUmVtb3ZlIF9hc24xX3N0cmNhdCgpIGFuZCByZXBsYWNlIHN0cmNh
dCgpIHdpdGggdGhlIGJvdW5kLWNoZWNrZWQKPiBfYXNuMV9zdHJfY2F0KCkgZXhjZXB0IHRoZSBv
bmUgaW5zaWRlIF9hc24xX3N0cl9jYXQoKS4gVGhhdCBzdHJjYXQKCnMvc3RyY2F0L3N0cmNhdCgp
LwoKPiBpcyByZXBsYWNlZCB3aXRoIHN0cmNweS4KCnMvc3RyY3B5L3N0cmNweSgpLwoKVGhpcyBj
b21taXQgbWVzc2FnZSBhbmQgb25lIGJlbG93IG1pc3MgZXhwbGFuYXRpb24gd2h5IHRoZXNlIGNo
YW5nZXMgYXJlCm5lZWRlZC4gQW5kIEkgdGhpbmsgdGhpcyBwYXRjaCBzaG91bGQgYmUgc3BsaXQg
aW50byB0d28uLi4KCj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5u
ZXQ+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gIC4u
LmFzbjEtdXNlLWJvdW5kLWNoZWNrZWQtX2FzbjFfc3RyX2NhdC5wYXRjaCB8IDg1ICsrKysrKysr
KysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDg1IGluc2VydGlvbnMoKykKPiAgY3JlYXRl
IG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24x
LXVzZS1ib3VuZC1jaGVja2VkLV9hc24xX3N0cl9jYXQucGF0Y2gKPgo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS11c2UtYm91bmQtY2hl
Y2tlZC1fYXNuMV9zdHJfY2F0LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVz
LzAwMDItbGlidGFzbjEtdXNlLWJvdW5kLWNoZWNrZWQtX2FzbjFfc3RyX2NhdC5wYXRjaAo+IG5l
dyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi44N2JiMTNlMDYKPiAtLS0gL2Rl
di9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDItbGlidGFz
bjEtdXNlLWJvdW5kLWNoZWNrZWQtX2FzbjFfc3RyX2NhdC5wYXRjaAo+IEBAIC0wLDAgKzEsODUg
QEAKPiArRnJvbSBkODdkOGU3ODM3MWUzYWZiZGQ4NzYxOTMyOTVhYjllM2Y2MGMxNDBiIE1vbiBT
ZXAgMTcgMDA6MDA6MDAgMjAwMQo+ICtGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiAr
RGF0ZTogVHVlLCAyNSBKdW4gMjAyNCAxNjoyNzo1NyArMDgwMAo+ICtTdWJqZWN0OiBbUEFUQ0gg
Mi82XSBsaWJ0YXNuMTogdXNlIGJvdW5kLWNoZWNrZWQgX2FzbjFfc3RyX2NhdCgpCj4gKwo+ICtS
ZW1vdmUgX2FzbjFfc3RyY2F0KCkgYW5kIHJlcGxhY2Ugc3RyY2F0KCkgd2l0aCB0aGUgYm91bmQt
Y2hlY2tlZAo+ICtfYXNuMV9zdHJfY2F0KCkgZXhjZXB0IHRoZSBvbmUgaW5zaWRlIF9hc24xX3N0
cl9jYXQoKS4gVGhhdCBzdHJjYXQKPiAraXMgcmVwbGFjZWQgd2l0aCBzdHJjcHkuCj4gKwo+ICtT
aWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiArU2lnbmVkLW9m
Zi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
