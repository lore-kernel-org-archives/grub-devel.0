Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80B8FE92734
	for <grub-devel@archiver.kernel.org>; Mon, 29 Dec 2025 16:00:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vaFef-0004cI-8n; Mon, 29 Dec 2025 10:59:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaFeb-0004bt-G4
 for grub-devel@gnu.org; Mon, 29 Dec 2025 10:59:29 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaFeY-00019O-3p
 for grub-devel@gnu.org; Mon, 29 Dec 2025 10:59:27 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46714 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279197AblL2P7X (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Dec 2025 16:59:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Dec 2025 16:59:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Srish Srinivasan <ssrish@linux.ibm.com>
Cc: grub-devel@gnu.org, sudhakar@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH] aros/hostdisk: Fix use-after-free bug during MsgPort
 deletion
Message-ID: <20251229155922.rjxiiypa5gce6lj3@tomti.i.net-space.pl>
References: <20251208102129.705955-1-ssrish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251208102129.705955-1-ssrish@linux.ibm.com>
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

T24gTW9uLCBEZWMgMDgsIDIwMjUgYXQgMDM6NTE6MjlQTSArMDUzMCwgU3Jpc2ggU3Jpbml2YXNh
biB3cm90ZToKPiBJbnNpZGUgZ3J1Yl91dGlsX2ZkX29wZW4sIGEgZmFpbHVyZSB3aGlsZSBjcmVh
dGluZyBhbiBJTwo+IHJlcXVlc3Qgb3Igb3BlbmluZyBhIGRldmljZSBmcmVlcyByZXQgKHRoZSBm
ZCkgYmVmb3JlIGl0cwo+IE1zZ1BvcnQgaXMgZGVsZXRlZC4gVGhpcyBsZWFkcyB0byBhIHVzZS1h
ZnRlci1mcmVlIHNjZW5hcmlvLgo+Cj4gRml4IHRoaXMgYnkgZnJlZWluZyByZXQgYWZ0ZXIgaXRz
IE1zZ1BvcnQgaGFzIGJlZW4gZGVsZXRlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IFNyaXNoIFNyaW5p
dmFzYW4gPHNzcmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
