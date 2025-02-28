Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47B4FC19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 14:01:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to0vo-0005tj-JV; Fri, 28 Feb 2025 09:01:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to0vb-0005rb-GP
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:01:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to0vZ-0006yI-TG
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:01:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42690 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2262344AblB1OBQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Feb 2025 15:01:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Feb 2025 15:01:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Pascal Hambourg <pascal@plouf.fr.eu.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 RESEND] util/grub.d/30_os-prober.in: Conditionally
 show or hide chain and efi menu entries
Message-ID: <20250228140114.y3kxermeibsayf4i@tomti.i.net-space.pl>
References: <7eb40c04-dd45-4121-a340-f49a274d8bc1@plouf.fr.eu.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7eb40c04-dd45-4121-a340-f49a274d8bc1@plouf.fr.eu.org>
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

T24gTW9uLCBGZWIgMjQsIDIwMjUgYXQgMDY6MTA6NDVQTSArMDEwMCwgUGFzY2FsIEhhbWJvdXJn
IHdyb3RlOgo+IE9uIHN5c3RlbXMgd2hpY2ggc3VwcG9ydCBtdWx0aXBsZSBib290IHBsYXRmb3Jt
cyBzdWNoIGFzIEJJT1MgYW5kCj4gRUZJLCBpdCBtYWtlcyBubyBzZW5zZSB0byBzaG93IG1lbnUg
ZW50cmllcyB3aGljaCBhcmUgbm90IHN1cHBvcnRlZAo+IGJ5IHRoZSBjdXJyZW50IGJvb3QgcGxh
dGZvcm0uIE1lbnUgZW50cmllcyBnZW5lcmF0ZWQgZnJvbSBvcy1wcm9iZXIKPiAnY2hhaW4nIGJv
b3QgdHlwZSB1c2UgYm9vdCBzZWN0b3IgY2hhaW5sb2FkaW5nIHdoaWNoIGlzIHN1cHBvcnRlZAo+
IGJ5IFBDIEJJT1MgcGxhdGZvcm0gb25seS4KPgo+IFNob3cgJ2NoYWluJyBtZW51IGVudHJpZXMg
b25seSBpZiBib290IHBsYXRmb3JtIGlzIFBDIEJJT1MuCj4gU2hvdyAnZWZpJyBtZW51IGVudHJp
ZXMgb25seSBpZiBib290IHBsYXRmb3JtIGlzIEVGSS4KPgo+IFRoaXMgaXMgYWltZWQgdG8gYWxs
b3cgb3MtcHJvYmVyIHRvIHJlcG9ydCBib3RoIEVGSSBhbmQgUEMgQklPUwo+IGJvb3QgbG9hZGVy
cyByZWdhcmRsZXNzIG9mIHRoZSBjdXJyZW50IGJvb3QgbW9kZSBvbiB4ODYgc3lzdGVtcwo+IHdo
aWNoIHN1cHBvcnQgYm90aCBFRkkgYW5kIGxlZ2FjeSBCSU9TIGJvb3QsIGluIG9yZGVyIHRvIGdl
bmVyYXRlCj4gYSBjb25maWcgZmlsZSB3aGljaCBjYW4gYmUgdXNlZCB3aXRoIGVpdGhlciBCSU9T
IG9yIEVGSSBib290Lgo+Cj4gU2lnbmVkLW9mZi1ieTogUGFzY2FsIEhhbWJvdXJnIDxwYXNjYWxA
cGxvdWYuZnIuZXUub3JnPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
