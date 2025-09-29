Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1324CAC5B0
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 11:56:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3CTS-0001uO-Ih; Mon, 29 Sep 2025 07:55:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3CTQ-0001tz-O0
 for grub-devel@gnu.org; Mon, 29 Sep 2025 07:55:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3CTH-0008WQ-Mf
 for grub-devel@gnu.org; Mon, 29 Sep 2025 07:55:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34724 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843534AblI2LzC (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Sep 2025 13:55:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Sep 2025 13:55:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Srish Srinivasan <ssrish@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 sudhakar@linux.ibm.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 sridharm@linux.ibm.com
Subject: Re: [PATCH v3] command/extcmd: perform explicit NULL check in both
 the unregister helpers
Message-ID: <20250929115501.vzyk5662auhuwedf@tomti.i.net-space.pl>
References: <20250922060246.119796-1-ssrish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250922060246.119796-1-ssrish@linux.ibm.com>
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

T24gTW9uLCBTZXAgMjIsIDIwMjUgYXQgMTE6MzI6NDZBTSArMDUzMCwgU3Jpc2ggU3Jpbml2YXNh
biB3cm90ZToKPiBEdXJpbmcgY29tbWFuZCByZWdpc3RyYXRpb24sIGdydWJfcmVnaXN0ZXJfY29t
bWFuZF9wcmlvCj4gcmV0dXJucyBhIDAgd2hlbiB0aGVyZSBpcyBhIGZhaWx1cmUgaW4gbWVtb3J5
IGFsbG9jYXRpb24uCj4gSW4gc3VjaCBhIHNpdHVhdGlvbiwgY2FsbHMgdG8gZ3J1Yl91bnJlZ2lz
dGVyX3tjb21tYW5kKCksCj4gZXh0Y21kKCl9IGR1cmluZyBjb21tYW5kIHVucmVnaXN0cmF0aW9u
IHdpbGwgcmVzdWx0IGluCj4gZGVyZWZlcmVuY2luZyBhIE5VTEwgcG9pbnRlci4KPgo+IFBlcmZv
cm0gZXhwbGljaXQgTlVMTCBjaGVjayBpbiBib3RoIHRoZSB1bnJlZ2lzdGVyIGhlbHBlcnMgdG8K
PiBwcmV2ZW50IHVuZGVmaW5lZCBiZWhhdmlvdXIgZHVlIHRvIGEgTlVMTCBwb2ludGVyIGRlcmVm
ZXJlbmNlLgo+Cj4gU2lnbmVkLW9mZi1ieTogU3Jpc2ggU3Jpbml2YXNhbiA8c3NyaXNoQGxpbnV4
LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGlu
dXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5p
Ym0uY29tPgoKUGF0Y2ggTEdUTSB0byBtZSBidXQgaXQgZG9lcyBub3Qgc2VlbSB0byBiZSBwb3N0
ZWQgZWFybGllciB0byB0aGUKZ3J1Yi1kZXZlbC4gU28sIEkgY2Fubm90IGFjY2VwdCBTdWRoYWth
cidzIGFuZCBTdGVmYW4ncyBSQnMgdW50aWwgdGhleQphcmUgY29uZmlybWVkIGhlcmUuCgpUaG91
Z2ggUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4u
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
