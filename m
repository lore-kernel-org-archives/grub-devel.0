Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E13C3CCD199
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 18:02:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9SIr-0004tq-No; Thu, 16 Oct 2025 14:02:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v9SIq-0004sD-Cc
 for grub-devel@gnu.org; Thu, 16 Oct 2025 14:02:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v9SIj-00037M-Tt
 for grub-devel@gnu.org; Thu, 16 Oct 2025 14:02:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48584 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2224502AblJPSCB (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Oct 2025 20:02:01 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Oct 2025 20:02:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>,
 Michael Chang <mchang@suse.com>, Steffen Winterfeldt <snwint@suse.com>
Subject: Re: [PATCH 0/2] Optimize PBKDF2
Message-ID: <20251016180200.xpfifmvc4phqwhbc@tomti.i.net-space.pl>
References: <20250814063242.21644-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250814063242.21644-1-glin@suse.com>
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

T24gVGh1LCBBdWcgMTQsIDIwMjUgYXQgMDI6MzI6NDBQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhpcyBwYXRjaCBzZXJpZXMgYWRkcmVzc2VzIHBlcmZvcm1hbmNl
IGlzc3VlcyBpbiB0aGUgUEJLREYyCj4gaW1wbGVtZW50YXRpb24sIHdoaWNoIHByZXZpb3VzbHkg
Y2F1c2VkIHNpZ25pZmljYW50IGRlbGF5cyB3aGVuCj4gdW5sb2NraW5nIGVuY3J5cHRlZCBwYXJ0
aXRpb25zLiBUaGUgY29kZSBoYXMgYmVlbiBvcHRpbWl6ZWQgdG8gZWxpbWluYXRlCj4gcmVkdW5k
YW50IG1lbW9yeSBhbGxvY2F0aW9ucyBhbmQgdW5uZWNlc3NhcnkgaGFzaCBvcGVyYXRpb25zLgo+
Cj4gVGhlc2UgY2hhbmdlcyByZXN1bHQgaW4gYSBzdWJzdGFudGlhbCBpbXByb3ZlbWVudDogaW4g
bG9jYWwgdGVzdGluZywgdGhlCj4gZGlzayB1bmxvY2tpbmcgdGltZSB3YXMgcmVkdWNlZCBmcm9t
IDE1IHNlY29uZHMgdG8gNCBzZWNvbmRzLgo+Cj4gQ3JlZGl0IHRvIFN0ZWZmZW4gV2ludGVyZmVs
ZHQgZm9yIHByb3ZpZGluZyBhIGN1c3RvbSBQQktERjIgaW1wbGVtZW50YXRpb24KPiB0aGF0IGhl
bHBlZCBpZGVudGlmeSB0aGVzZSBib3R0bGVuZWNrcy4KPgo+IEdhcnkgTGluICgyKToKPiAgIGxp
Yi9jcnlwdG86IEludHJvZHVjZSBuZXcgSE1BQyBmdW5jdGlvbnMgdG8gcmV1c2UgYnVmZmVycwo+
ICAgbGliL3Bia2RmMjogT3B0aW1pemUgUEJLREYyIGJ5IHJldXNpbmcgSE1BQyBoYW5kbGUKCkZv
ciBib3RoIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
