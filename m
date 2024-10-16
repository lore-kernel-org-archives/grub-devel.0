Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E2DFD2A530
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 16:08:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t16ZW-0008I8-2e; Wed, 16 Oct 2024 12:08:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t16ZS-0008HS-Nt
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:08:22 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t16ZQ-0004k6-Mm
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:08:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49258 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2227883AbkJPQIT (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 16 Oct 2024 18:08:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 16 Oct 2024 18:08:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v19 25/33] tpm2_key_protector: Support authorized policy
Message-ID: <20241016160818.nbjpebz4g76djxq5@tomti.i.net-space.pl>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-26-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240906091125.11570-26-glin@suse.com>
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

T24gRnJpLCBTZXAgMDYsIDIwMjQgYXQgMDU6MTE6MTdQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhpcyBjb21taXQgaGFuZGxlcyB0aGUgVFBNMl9Qb2xpY3lBdXRo
b3JpemUgY29tbWFuZCBmcm9tIHRoZSBrZXkgZmlsZQo+IGluIFRQTSAyLjAgS2V5IEZpbGUgZm9y
bWF0Lgo+Cj4gVFBNMl9Qb2xpY3lBdXRob3JpemUgaXMgdGhlIGVzc2VudGlhbCBjb21tYW5kIHRv
IHN1cHBvcnQgYXV0aG9yaXplZAo+IHBvbGljeSB3aGljaCBhbGxvd3MgdGhlIHVzZXJzIHRvIHNp
Z24gVFBNIHBvbGljaWVzIHdpdGggdGhlaXIgb3duIGtleXMuCj4gUGVyIFRQTSAyLjAgS2V5IEZp
bGUoKjEpLCBDb21tYW5kUG9saWN5IGZvciBUUE0yX1BvbGljeUF1dGhvcml6ZQo+IGNvbXByaXNl
cyAnVFBNMkJfUFVCTElDIHB1YmtleScsICdUUE0yQl9ESUdFU1QgcG9saWN5X3JlZicsIGFuZAo+
ICdUUE1UX1NJR05BVFVSRSBzaWduYXR1cmUnLiBUbyB2ZXJpZnkgdGhlIHNpZ25hdHVyZSwgdGhl
IGN1cnJlbnQgcG9saWN5Cj4gZGlnZXN0IGlzIGhhc2hlZCB3aXRoIHRoZSBoYXNoIGFsZ29yaXRo
bSB3cml0dGVuIGluICdzaWduYXR1cmUnLCBhbmQgdGhlbgo+ICdzaWduYXR1cmUnIGlzIHZlcmlm
aWVkIHdpdGggdGhlIGhhc2hlZCBwb2xpY3kgZGlnZXN0IGFuZCAncHVia2V5Jy4gT25jZQo+IFRQ
TSBhY2NlcHRzICdzaWduYXR1cmUnLCBUUE0yX1BvbGljeUF1dGhvcml6ZSBpcyBpbnZva2VkIHRv
IGF1dGhvcml6ZSB0aGUKPiBzaWduZWQgcG9saWN5Lgo+Cj4gVG8gY3JlYXRlIHRoZSBrZXkgZmls
ZSB3aXRoIGF1dGhvcml6ZWQgcG9saWN5LCBoZXJlIGFyZSB0aGUgcGNyLW9yYWNsZSgqMikKPiBj
b21tYW5kczoKPgo+ICAgIyBHZW5lcmF0ZSB0aGUgUlNBIGtleSBhbmQgY3JlYXRlIHRoZSBhdXRo
b3JpemVkIHBvbGljeSBmaWxlCj4gICAkIHBjci1vcmFjbGUgXAo+IAktLXJzYS1nZW5lcmF0ZS1r
ZXkgXAo+IAktLXByaXZhdGUta2V5IHBvbGljeS1rZXkucGVtIFwKPiAJLS1hdXRoIGF1dGhvcml6
ZWQucG9saWN5IFwKPiAJY3JlYXRlLWF1dGhvcml6ZWQtcG9saWN5IDAsMiw0LDcsOQo+Cj4gICAj
IFNlYWwgdGhlIHNlY3JldCB3aXRoIHRoZSBhdXRob3JpemVkIHBvbGljeQo+ICAgJCBwY3Itb3Jh
Y2xlIFwKPiAJLS1rZXktZm9ybWF0IHRwbTIuMCBcCj4gCS0tYXV0aCBhdXRob3JpemVkLnBvbGlj
eSBcCj4gCS0taW5wdXQgZGlzay1zZWNyZXQudHh0IFwKPiAJLS1vdXRwdXQgc2VhbGVkLmtleSBc
Cj4gCXNlYWwtc2VjcmV0Cj4KPiAgICMgU2lnbiB0aGUgcHJlZGljdGVkIFBDUiBwb2xpY3kKPiAg
ICQgcGNyLW9yYWNsZSBcCj4gCS0ta2V5LWZvcm1hdCB0cG0yLjAgXAo+IAktLXByaXZhdGUta2V5
IHBvbGljeS1rZXkucGVtIFwKPiAJLS1mcm9tIGV2ZW50bG9nIFwKPiAJLS1zdG9wLWV2ZW50ICJn
cnViLWZpbGU9Z3J1Yi5jZmciIFwKPiAJLS1hZnRlciBcCj4gCS0taW5wdXQgc2VhbGVkLmtleSBc
Cj4gCS0tb3V0cHV0IHNlYWxlZC50cG0gXAo+IAlzaWduIDAsMiw0LDcsOQo+Cj4gVGhlbiBzcGVj
aWZ5IHRoZSBrZXkgZmlsZSBhbmQgdGhlIGtleSBwcm90ZWN0b3IgdG8gZ3J1Yi5jZmcgaW4gdGhl
IEVGSQo+IHN5c3RlbSBwYXJ0aXRpb246Cj4KPiB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtYSBS
U0EgLS10cG0ya2V5PShoZDAsZ3B0MSkvYm9vdC9ncnViMi9zZWFsZWQudHBtCj4gY3J5cHRvbW91
bnQgLXUgPFBBUlRfVVVJRD4gLVAgdHBtMgo+Cj4gRm9yIGFueSBjaGFuZ2UgaW4gdGhlIGJvb3Qg
Y29tcG9uZW50cywganVzdCBydW4gdGhlICdzaWduJyBjb21tYW5kIGFnYWluCj4gdG8gdXBkYXRl
IHRoZSBzaWduYXR1cmUgaW4gc2VhbGVkLnRwbSwgYW5kIFRQTSBjYW4gdW5zZWFsIHRoZSBrZXkg
ZmlsZQo+IHdpdGggdGhlIHVwZGF0ZWQgUENSIHBvbGljeS4KPgo+ICgqMSkgaHR0cHM6Ly93d3cu
aGFuc2VucGFydG5lcnNoaXAuY29tL2RyYWZ0LWJvdHRvbWxleS10cG0yLWtleXMuaHRtbAo+ICgq
MikgaHR0cHM6Ly9naXRodWIuY29tL29raXJjaC9wY3Itb3JhY2xlCj4KPiBTaWduZWQtb2ZmLWJ5
OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8
c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
