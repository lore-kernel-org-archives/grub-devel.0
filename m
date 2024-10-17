Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 539E6D3C526
	for <grub-devel@archiver.kernel.org>; Thu, 17 Oct 2024 18:01:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1Unr-00036k-Pl; Thu, 17 Oct 2024 14:00:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t1Unn-00036G-5e
 for grub-devel@gnu.org; Thu, 17 Oct 2024 14:00:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t1Unj-00042m-DG
 for grub-devel@gnu.org; Thu, 17 Oct 2024 14:00:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51452 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2246577AbkJQSAm (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Oct 2024 20:00:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Oct 2024 20:00:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v19 32/33] cryptodisk: Document the '-P' option
Message-ID: <20241017180040.ti3s54wxothhwz2a@tomti.i.net-space.pl>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-33-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240906091125.11570-33-glin@suse.com>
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

T24gRnJpLCBTZXAgMDYsIDIwMjQgYXQgMDU6MTE6MjRQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhlICctUCcgb3B0aW9uIGlzIGludHJvZHVjZWQgdG8gc3VwcG9y
dCB0aGUga2V5IHByb3RlY3RvcnMgZnJhbWV3b3JrLgo+IFRoaXMgY29tbWl0IGFkZHMgdGhlIG5l
dyBvcHRpb24gdG8gdGhlIEdSVUIgbWFudWFsLgo+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+CgpJIHRoaW5rIHRoaXMgY2hhbmdlIHNob3VsZCBiZSBhIHBhcnQgb2Yg
dGhlIHBhdGNoIHdoaWNoIGludHJvZHVjZXMKdGhlICItUCIgb3B0aW9uLgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
