Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D001FC36000
	for <grub-devel@archiver.kernel.org>; Fri, 21 Mar 2025 13:35:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvcWd-0006Sf-S5; Fri, 21 Mar 2025 09:35:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tvcWP-0006Pg-QW
 for grub-devel@gnu.org; Fri, 21 Mar 2025 09:34:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tvcWJ-0001Ps-97
 for grub-devel@gnu.org; Fri, 21 Mar 2025 09:34:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42006 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2266513AblCUNej (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Mar 2025 14:34:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Mar 2025 14:34:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, b@horn.uk, phcoder@gmail.com,
 mlewando@redhat.com, andreas.klauer@metamorpher.de,
 eric.valette@gmail.com, fzielcke@z-51.de, mate.kukri@canonical.com
Subject: Re: [PATCH v3] fs/ntfs: Correct NULL Deref / Possible Infinite Loop
Message-ID: <20250321133437.uqr5mypl5ehg4u7b@tomti.i.net-space.pl>
References: <20250320232800.4395-1-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250320232800.4395-1-adhamilt@gmail.com>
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

T24gVGh1LCBNYXIgMjAsIDIwMjUgYXQgMDY6Mjg6MDBQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEEgcmVncmVzc2lvbiB3YXMgaW50cm9kdWNlZCByZWNlbnRseSBhcyBhIHBhcnQg
b2YgdGhlIHNlcmllcyBvZgo+IGZpbGVzeXN0ZW0gcmVsYXRlZCBwYXRjaGVzIHRvIGFkZHJlc3Mg
c29tZSBDVkVzIGZvdW5kIGluIEdSVUIuCj4KPiBUaGlzIGlzc3VlIG1heSBjYXVzZSBlaXRoZXIg
YW4gaW5maW5pdGUgbG9vcCBhdCBzdGFydHVwIHdoZW4KPiBhY2Nlc3NpbmcgY2VydGFpbiB2YWxp
ZCBOVEZTIGZpbGUgc3lzdGVtcywgb3IgbWF5IGNhdXNlIGEgY3Jhc2gKPiBkdWUgdG8gYSBOVUxM
IHBvaW50ZXIgZGVmZXJlbmNlIG9uIHN5c3RlbXMgd2hlcmUgIk5VTEwiIGFkZHJlc3MKPiBpcyBp
bnZhbGlkIChzdWNoIGFzIG1heSBoYXBwZW4gd2hlbiBjYWxsaW5nIGdydWItbW91bnQgZnJvbQo+
IHRoZSBvcGVyYXRpbmcgc3lzdGVtIGxldmVsKS4KPgo+IENvcnJlY3QgdGhpcyBpc3N1ZSBieSBj
aGVja2luZyB0aGF0IGF0LT5hdHRyX2N1ciBpcyB3aXRoaW4gYm91bmRzCj4gaW5zaWRlIGZpbmRf
YXR0ci4KPgo+IEZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NjY4NTUKPgo+
IENvLWF1dGhvcmVkLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KPiBDby1hdXRob3JlZC1ieTogQW5k
cmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogQW5kcmV3
IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
