Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5901CAC5A7
	for <grub-devel@archiver.kernel.org>; Thu, 25 Sep 2025 15:39:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1o3G-0000tJ-7R; Thu, 25 Sep 2025 11:38:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1o3D-0000sR-KC
 for grub-devel@gnu.org; Thu, 25 Sep 2025 11:38:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1o39-0004E9-MC
 for grub-devel@gnu.org; Thu, 25 Sep 2025 11:38:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39546 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1907477AblIYPiQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Sep 2025 17:38:16 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Sep 2025 17:38:14 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v12 15/22] appended signatures: GRUB commands to manage
 the certificates
Message-ID: <20250925153814.vhu2jtl5er3fdeba@tomti.i.net-space.pl>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
 <20250922092814.39630-16-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250922092814.39630-16-sudhakar@linux.ibm.com>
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

T24gTW9uLCBTZXAgMjIsIDIwMjUgYXQgMDI6NTc6NTZQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEludHJvZHVjaW5nIHRoZSBmb2xsb3dpbmcgR1JVQiBjb21tYW5kcyB0byBt
YW5hZ2UgdGhlIGNlcnRpZmljYXRlcy4KPgo+ICAxLiBhcHBlbmRfbGlzdF9kYjoKPiAgICAgICBT
aG93IHRoZSBsaXN0IG9mIHRydXN0ZWQgY2VydGlmaWNhdGVzIGZyb20gdGhlIGRiIGxpc3QKPiAg
Mi4gYXBwZW5kX2FkZF9kYl9jZXJ0Ogo+ICAgICAgIEFkZCB0aGUgdHJ1c3RlZCBjZXJ0aWZpY2F0
ZSB0byB0aGUgZGIgbGlzdAo+ICAzLiBhcHBlbmRfYWRkX2RieF9jZXJ0Ogo+ICAgICAgIEFkZCB0
aGUgZGlzdHJ1c3RlZCBjZXJ0aWZpY2F0ZSB0byB0aGUgZGJ4IGxpc3QKPiAgNC4gYXBwZW5kX3Zl
cmlmeToKPiAgICAgICBWZXJpZnkgdGhlIHNpZ25lZCBmaWxlIHVzaW5nIGRiIGxpc3QKPgo+IE5v
dGUgdGhhdCBpZiBzaWduYXR1cmUgdmVyaWZpY2F0aW9uIChjaGVja19hcHBlbmRlZF9zaWduYXR1
cmUpIGlzIHNldCB0byBlbmZvcmNlLAoKQ291bGQgbm90IHdlIHVzZSAieWVzIiBpbnN0ZWFkIG9m
ICJlbmZvcmNlIj8gSXQgd291bGQgYmUgbW9yZSBuYXR1cmFsIGluCnRoaXMgY29udGV4dC4gSWYg
eWVzIHRoZW4gaXQgc2hvdWxkIGJlIHVwZGF0ZWQgaW4gYWxsIHBhdGNoZXMgaW5jbHVkaW5nCmNv
ZGUgZGVhbGluZyB3aXRoIHRoZSBjaGVja19hcHBlbmRlZF9zaWduYXR1cmUgYW5kIHRoZSBkb2N1
bWVudGF0aW9uLgpBbmQgcHJvYmFibHkgcy9jaGVja19hcHBlbmRlZF9zaWduYXR1cmUvY2hlY2tf
YXBwZW5kZWRfc2lnbmF0dXJlcy8KKHNpZ25hdHVyZSBpbiB0aGUgcGx1cmFsKS4KCkRhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
