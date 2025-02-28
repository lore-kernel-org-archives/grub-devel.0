Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B10BDC19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 14:50:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to1gy-0000nf-EC; Fri, 28 Feb 2025 09:50:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to1gw-0000l3-9v
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:50:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to1gt-0005OT-O5
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:50:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42990 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2262254AblB1OuO (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Feb 2025 15:50:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Feb 2025 15:50:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Felix =?iso-8859-1?Q?D=F6rre?= <debian@felixdoerre.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-mkconfig/10_linux: fix zfs root pool-name
 identification
Message-ID: <20250228145012.2vdf35z5rozxyddz@tomti.i.net-space.pl>
References: <4c7ecc19-b2f4-4a85-b3f1-b3103d4f2ac2@felixdoerre.de>
 <f0d36ce9-3acf-4cc4-a143-609c0b4d711c@felixdoerre.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f0d36ce9-3acf-4cc4-a143-609c0b4d711c@felixdoerre.de>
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

T24gRnJpLCBEZWMgMjcsIDIwMjQgYXQgMDI6NTA6NThQTSArMDEwMCwgRmVsaXggRMO2cnJlIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IEkndmUgYWxzbyB0YWtlbiBhIHF1aWNrIGxvb2sgYXQgYSBw
cmV2aW91cyBwYXRjaCBzdWJtaXR0ZWQgZm9yIHRoaXMgaXNzdWUgWzBdLCBhcHBsaWVkIHRvIGN1
cnJlbnQgbWFzdGVyIGFuZCB0ZXN0ZWQgaXQgbG9jYWxseS4KPiBSZWdhcmRpbmcgdGhpcyBjb25j
ZXJuOgo+Cj4gPiBGb3IgYW4gdW5rbm93biByZWFzb24geGdldHRleHQgaGFuZ3MgZHVyaW5nIGJ1
aWxkIGFmdGVyIHRoaXMgcGF0Y2guCj4gPiBDb3VsZCB5b3UgY2hlY2sgd2hhdCBpcyBnb2luZyBv
bj8KPgo+IFRoZSBidWlsZCBjb21wbGV0ZXMgd2l0aCB4Z2V0dGV4dCAoR05VIGdldHRleHQtdG9v
bHMpIDAuMjIuNSBhbmQgZ3J1Yi5wb3QgaXMgY3JlYXRlZCB3aXRob3V0IG1lIHNlZWluZyBhbnkg
cHJvYmxlbS4KPgo+IElmIHlvdSBwcmVmZXIgdGhhdCBwYXRjaCwgYW5kIHRoZSBpc3N1ZSBzdGls
bCBwZXJzaXN0cywgSSdkIGJlIGhhcHB5IHRvIHRyeSB0byBzb2x2ZSB0aGlzIGlzc3VlLCBpZiBJ
J20gYWJsZSB0byByZXByb2R1Y2UgaXQuCgpDYW4gc29tZWJvZHkgY29uZmlybSB0aGlzIHBhdGNo
IGlzIGNvcnJlY3Qgb3Igbm90PwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
