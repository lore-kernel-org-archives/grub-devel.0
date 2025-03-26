Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8378C36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 16:28:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txTbj-0006Jc-7w; Wed, 26 Mar 2025 12:27:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1txTbg-0006JF-3D
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:27:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1txTba-0004lB-J7
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:27:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49612 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2253600AblCZQ1o (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 26 Mar 2025 17:27:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 26 Mar 2025 17:27:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v6 1/2] lsefi: fixed memory leaks
Message-ID: <20250326162743.ue6k7hrpbkvnctgy@tomti.i.net-space.pl>
References: <20250319124757.1805528-1-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250319124757.1805528-1-rmetrich@redhat.com>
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

T24gV2VkLCBNYXIgMTksIDIwMjUgYXQgMDE6NDc6NTZQTSArMDEwMCwgUmVuYXVkIE3DqXRyaWNo
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFNpZ25lZC1vZmYtYnk6IFJlbmF1ZCBNw6l0cmljaCA8
cm1ldHJpY2hAcmVkaGF0LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2Vm
aS5jIHwgNCArKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKPgo+IGRpZmYg
LS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgYi9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMKPiBpbmRleCA3YjgzMTZkNDEuLmJkYTI1YTNhOSAxMDA2NDQKPiAtLS0g
YS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMKPiBAQCAtMTI3LDggKzEyNywxMiBAQCBncnViX2NtZF9sc2VmaSAoZ3J1
Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgCSAgICBncnViX3By
aW50ZiAoIiAgJXBHXG4iLCBwcm90b2NvbHNbal0pOwo+ICAJfQo+Cj4gKyAgICAgIGlmIChwcm90
b2NvbHMpCj4gKwlncnViX2VmaV9mcmVlX3Bvb2wgKHByb3RvY29scyk7CgpBZ2FpbiwgdGhlIGdy
dWJfZWZpX2ZyZWVfcG9vbCgpIGRvZXMgbm90IGV4aXN0IGluIHVwc3RyZWFtLiBJIHBvaW50ZWQK
b3V0IHRoaXMgaXNzdWUgaW4gdjMgYW5kIGl0IGlzIHN0aWxsIG5vdCBmaXhlZC4uLiA6LSgKCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
