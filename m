Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51C4DC3ABD8
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 16:24:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFxqf-000878-AN; Fri, 16 May 2025 12:23:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxqd-000860-PN
 for grub-devel@gnu.org; Fri, 16 May 2025 12:23:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxqc-00068T-1h
 for grub-devel@gnu.org; Fri, 16 May 2025 12:23:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54756 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999098AblEPQXl (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 16 May 2025 18:23:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 16 May 2025 18:23:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: khaalid cali <khaliidcaliy@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] commands/efi/lsefi: Fix memory leak
Message-ID: <20250516162340.ideeroryms3ucehh@tomti.i.net-space.pl>
References: <20250513110136.1568-1-khaliidcaliy@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250513110136.1568-1-khaliidcaliy@gmail.com>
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

T24gVHVlLCBNYXkgMTMsIDIwMjUgYXQgMTE6MDE6MzZBTSArMDAwMCwga2hhYWxpZCBjYWxpIHdy
b3RlOgo+IEZyb206IGtoYWFsaWQgPGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+CgpZb3UgY2FuIGRy
b3AgdGhpcyBpZiBpdCBpcyB5b3VyIHBhdGNoLgoKPiBJdCB3YXMgZm9yZ290dGVuIHRvIGZyZWUg
YGhhbmRsZXNgIGFycmF5IG9mIGhhbmRsZXMgcmV0dXJuZWQgYnkKClBsZWFzZSB1c2UgIiBpbnN0
ZWFkIG9mIGAgYW5kL29yICcuCgo+IGBncnViX2VmaV9sb2NhdGVfaGFuZGxlYC4gVGhpcyBpcyBx
dWl0ZSBhIGxhcmdlIGFtb3VudCBvZiBtZW1vcnksIGl0IGRlcGVuZHMgaG93IG1hbnkgaGFuZGxl
cyBiZWluZyByZXR1cm5lZCB3aGljaCBjYW4gYmUgaHVuZHJlbmRzLgoKUGxlYXNlIHdyYXAgbGlu
ZXMgbW9yZSBvciBsZXNzIGF0IDgwIGNoYXJhY3RlcnMuCgo+IFNpZ25lZC1vZmYtYnk6IEtoYWxp
ZCBBbGkgPGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5k
cy9lZmkvbHNlZmkuYyB8IDIgKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2Vm
aS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCj4gaW5kZXggN2I4MzE2ZDQxLi4w
MTZmM2VhZmUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCj4g
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCj4gQEAgLTEyOCw3ICsxMjgsNyBA
QCBncnViX2NtZF9sc2VmaSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVz
ZWQpKSwKPiAgCX0KPgo+ICAgICAgfQo+IC0KPiArICAgIGdydWJfZnJlZShoYW5kbGVzKTsKCkdv
b2QgY2F0Y2ghCgpDb3VsZCB5b3UgZml4IGluZGVudGlvbiBhbmQgYWRkIHNwYWNlIGJlZm9yZSAi
KCI/IFsxXQoKQWRkaXRpb25hbGx5LCBJIGNhbiBzZWUgc2ltaWxhciBpc3N1ZXMgYXJvdW5kIGdy
dWJfZWZpX2xvY2F0ZV9oYW5kbGUoKQpjYWxscyBpbiBvdGhlciBwbGFjZXMgdG9vLCBlLmcuLCBn
cnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jLiBDb3VsZCB5b3UKZml4IHRoYXQgdG9vPyBZb3Ug
Y2FuIGRvIHRoYXQgaW4gdGhlIHNhbWUgcGF0Y2guCgo+ICAgIHJldHVybiAwOwo+ICB9CgpEYW5p
ZWwKClsxXSBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIvbWFudWFsL2dydWItZGV2
L2dydWItZGV2Lmh0bWwjQ29kaW5nLXN0eWxlCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
