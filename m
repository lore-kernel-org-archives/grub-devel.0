Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7B73C3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 14:41:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0Lke-000051-QA; Thu, 03 Apr 2025 10:41:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0Lkd-0008WT-22
 for grub-devel@gnu.org; Thu, 03 Apr 2025 10:41:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0Lkb-0001ZR-G3
 for grub-devel@gnu.org; Thu, 03 Apr 2025 10:41:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33240 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1067369AblDCOky (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Apr 2025 16:40:54 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Apr 2025 16:40:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/7] Import libgcrypt 1.10.3
Message-ID: <20250403144053.d4bql4ez3r75fjap@tomti.i.net-space.pl>
References: <20250401125921.2794962-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250401125921.2794962-1-phcoder@gmail.com>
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

T24gVHVlLCBBcHIgMDEsIDIwMjUgYXQgMDM6NTg6NTJQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBXZSBjdXJyZW50bHkgdXNlIGFuIG9sZCB2ZXJzaW9uIG9mIGxpYmNyeXB0
IHdoaWNoCj4gcmVzdWx0cyBpbiB1cyBoYXZpbmcgZmV3ZXIgY2lwaGVycyBhbmQgbWlzc2luZyBv
biBtYW55Cj4gb3RoZXIgaW1wcm92ZW1lbnRzLgoKQ291bGQgeW91IHVwZ3JhZGUgdGhlIGxpYmdj
cnlwdCB0byB0aGUgbGF0ZXN0IHZlcnNpb24sIGkuZS4gMS4xMS4wPwoKQWRkaXRpb25hbGx5LCBj
b3VsZCB5b3UgZG9jdW1lbnQgaG93IHRvIHByZXBhcmUgdGhlIGxpYiBmb3IgaW1wb3J0IGluCnRo
ZSBjb21taXQgbWVzc2FnZSBhbmQgZG9jcz8gR29vZCBleGFtcGxlcyBhcmUgaW4gdGhlIGNvbW1p
dCA5YTI2YWJiYzMKKGxpYnRhc24xOiBJbXBvcnQgbGlidGFzbjEtNC4xOS4wKSBhbmQgY29tbWl0
IDNkNjA3MzJmOSAobGlidGFzbjE6IEFkZAp0aGUgZG9jdW1lbnRhdGlvbikuCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
