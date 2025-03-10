Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 950E4C282DE
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 15:29:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1trf3m-0002QP-Tr; Mon, 10 Mar 2025 11:28:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1trf3f-0002Bd-4e
 for grub-devel@gnu.org; Mon, 10 Mar 2025 11:28:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1trf3Y-0001oc-Hc
 for grub-devel@gnu.org; Mon, 10 Mar 2025 11:28:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52072 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2230898AblCJP2f (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 Mar 2025 16:28:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 Mar 2025 16:28:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Thomas Schmitt <scdbackup@gmx.net>
Subject: Re: [PATCH v2 0/6] Various test fixes proposed by Thomas Schmitt
Message-ID: <20250310152834.exv6ldgrk37h2m2t@tomti.i.net-space.pl>
References: <cover.1740988397.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1740988397.git.development@efficientek.com>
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

T24gTW9uLCBNYXIgMDMsIDIwMjUgYXQgMDI6MTI6MDBBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhvbWFzIFNjaG1pdHQgcHJvcG9zZWQgdmFyaWF0aW9ucyBvbiB0aGVzZSBmaXhl
c1sxXS4gSSd2ZSBicm9rZW4gaGlzCj4gcGF0Y2ggaW50byBzZXZlcmFsIHBhdGNoZXMgd2l0aCBp
bXByb3ZlbWVudHMuCj4KPiBHbGVubgo+Cj4gWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2Fs
bC85OTU2MzA4NzU2ODAwNDc5MzQzQHNjZGJhY2t1cC53ZWJmcmFtZS5vcmcvCj4KPiB2MjoKPiAg
KiBBZGQgcGF0Y2ggIzIgdG8gYWxsb3cgZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciB0byBjbGVhbnVw
IHByb3Blcmx5IG9uIGV4cGVjdGVkCj4gICAgZmFpbHVyZS4KPiAgKiBBZGQgcGF0Y2ggIzUgdG8g
cmVtb3ZlIGVtcHR5IGRpcmVjdG9yaWVzIGxlZnQgYnkgdGhlIGNyeXB0b21vdW50IHRlc3RzLgo+
Cj4gR2xlbm4gV2FzaGJ1cm4gKDUpOgo+ICAgdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVz
dGVyOiBBZGQgbWlzc2luZyBsaW5lIHRvIGNyZWF0ZSBSRVQKPiAgICAgdmFyaWFibGUgaW4gY2xl
YW51cAo+ICAgdGVzdHM6IENsZWFudXAgZ2VuZXJhdGVkIGZpbGVzIG9uIGV4cGVjdGVkIGZhaWx1
cmUgaW4KPiAgICAgZ3J1Yl9jbWRfY3J5cHRvbW91bnQKPiAgIHRlc3RzL2dydWJfY21kX2NyeXB0
b21vdW50OiBDbGVhbnVwIHRoZSBjcnlwdHNldHVwIHNjcmlwdCB1bmxlc3MgZGVidWcKPiAgICAg
aXMgZW5hYmxlZAo+ICAgdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQ6IERlZmF1bHQgVE1QRElS
IHRvIC90bXAKPiAgIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbDogUmVtb3ZlIHRoZSB3b3JrIGRpcmVj
dG9yeSBvbiBzdWNjZXNzZnVsIHJ1biBhbmQKPiAgICAgZGVidWcgaXMgbm90IG9uCj4KPiBUaG9t
YXMgU2NobWl0dCAoMSk6Cj4gICB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudDogUmVtb3ZlIHRl
bXBvcmFyeSBkaXJlY3RvcmllcyBpZiBzdWNjZXNzZnVsCj4gICAgIGFuZCBkZWJ1ZyBpcyBub3Qg
b24KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPiBm
b3IgYWxsIHBhdGNoZXMuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
