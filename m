Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 903E4CCF9F8
	for <grub-devel@archiver.kernel.org>; Wed,  5 Nov 2025 19:20:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGj2x-00070k-Tu; Wed, 05 Nov 2025 14:19:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGj2j-0006wK-Hh
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:19:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGj2i-0007pA-6q
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:19:41 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39672 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198106AblKETTh (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Nov 2025 20:19:37 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Nov 2025 20:19:36 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Srish Srinivasan <ssrish@linux.ibm.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com, adhamilt@gmail.com,
 sudhakar@linux.ibm.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 sridharm@linux.ibm.com
Subject: Re: [PATCH v2] tests: Extend pbkdf2_test to cover HMAC-SHA{256, 512}
Message-ID: <20251105191936.jbtxhy6q7rg7cit5@tomti.i.net-space.pl>
References: <20250929112934.554725-1-ssrish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250929112934.554725-1-ssrish@linux.ibm.com>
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

T24gTW9uLCBTZXAgMjksIDIwMjUgYXQgMDQ6NTk6MzRQTSArMDUzMCwgU3Jpc2ggU3Jpbml2YXNh
biB3cm90ZToKPiBITUFDLVNIQTEgaXMgdGhlIG9ubHkgSE1BQyB2YXJpYW50IHRlc3RlZCBpbiB0
aGUgZXhpc3RpbmcgdmVjdG9ycy4KPiBBZGQgdmVjdG9ycyB0byB0ZXN0IEhNQUMtU0hBezI1Niwg
NTEyfSBhcyB3ZWxsLgo+Cj4gU2lnbmVkLW9mZi1ieTogU3Jpc2ggU3Jpbml2YXNhbiA8c3NyaXNo
QGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGlu
dXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
