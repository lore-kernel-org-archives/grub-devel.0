Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 783ECCCA476
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 12:14:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8Gk4-0000p7-BM; Mon, 13 Oct 2025 07:29:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8Gk2-0000os-B1
 for grub-devel@gnu.org; Mon, 13 Oct 2025 07:29:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8Gjy-0006S3-BE
 for grub-devel@gnu.org; Mon, 13 Oct 2025 07:29:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56196 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278569AblJML3O (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Oct 2025 13:29:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Oct 2025 13:29:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v4 01/12] misc: add z length modifier support
Message-ID: <20251013112913.ndymsmgtj4hg2hze@tomti.i.net-space.pl>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-2-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251009071845.318828-2-mchang@suse.com>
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

T24gVGh1LCBPY3QgMDksIDIwMjUgYXQgMDM6MTg6MzRQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBBZGQgc3VwcG9ydCBmb3IgdGhlICd6JyBsZW5ndGggbW9k
aWZpZXIgaW4gdGhlIHByaW50ZiBjb2RlLiBUaGlzIGFsbG93cwo+IHByaW50aW5nIG9mIHNpemVf
dCBhbmQgc3NpemVfdCB2YWx1ZXMgdXNpbmcgJXp1LCAlemQgYW5kIHJlbGF0ZWQKPiBmb3JtYXRz
LiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRoZSBjb3JyZWN0IGludGVnZXIgd2lkdGggYmFzZWQg
b24KPiBzaXplb2YgKHNpemVfdCkuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxt
Y2hhbmdAc3VzZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KCkJ1dC4uLgoKPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMjAg
KysrKysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykK
Pgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9t
aXNjLmMKPiBpbmRleCAyYjc5MjIzOTMuLmZmNjE0YWRkNSAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUva2Vybi9taXNjLmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKPiBAQCAtMjYsNiAr
MjYsNyBAQAo+ICAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+Cj4gICNpbmNsdWRlIDxncnViL3R5cGVz
Lmg+Cj4gICNpbmNsdWRlIDxncnViL2NoYXJzZXQuaD4KPiArI2luY2x1ZGUgPHN0ZGRlZi5oPgoK
SXMgdGhpcyBjaGFuZ2UgcmVhbGx5IG5lZWRlZD8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
