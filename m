Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20CBDE668AE
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 14:19:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWxnJ-0006AO-VD; Sat, 20 Dec 2025 09:18:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxmw-00067t-0J
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:18:42 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxmq-0007jr-Ab
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:18:26 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47866 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2283384AblLTOSV (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 15:18:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 15:18:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Khalid Ali <khaliidcaliy@gmail.com>
Subject: Re: [RESEND PATCH] UEFI: Fix several memory leaks of UEFI handles
Message-ID: <20251220141819.iq42thdqiidmqz3l@tomti.i.net-space.pl>
References: <20251215165956.240152-1-khaliidcaliy@gmail.com>
 <9F0B0DE9-AE81-4AB9-9AE6-D2058B35D323@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9F0B0DE9-AE81-4AB9-9AE6-D2058B35D323@linux.ibm.com>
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

T24gRnJpLCBEZWMgMTksIDIwMjUgYXQgMTI6MzU6MzdQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMTUgRGVjIDIwMjUsIGF0IDEwOjI54oCvUE0sIEtoYWxpZCBBbGkg
PGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+IHdyb3RlOgo+ID4gRml4IHBvc3NpYmxlIGFuZCBhYnNv
bHV0ZSBtZW1vcnkgbGVha3Mgb2YgImhhbmRsZXMiCj4gPiByZXR1cm5lZCBieSBncnViX2VmaV9s
b2NhdGVfaGFuZGxlKCkgdXNpbmcgZ3J1Yl9tYWxsb2MoKS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5
OiBLaGFsaWQgQWxpIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgo+Cj4gUmV2aWV3ZWQtYnk6IFN1
ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClJldmlld2VkLWJ5OiBE
YW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
