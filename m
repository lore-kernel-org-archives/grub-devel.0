Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6A08C25B75
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 16:14:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEAJv-0006hC-Pk; Mon, 03 Jun 2024 12:14:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sEAJs-0006g4-Vv
 for grub-devel@gnu.org; Mon, 03 Jun 2024 12:14:01 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sEAJr-0001Vj-6C
 for grub-devel@gnu.org; Mon, 03 Jun 2024 12:14:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46874 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2226937AbkFCQNx (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 3 Jun 2024 18:13:53 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 3 Jun 2024 18:13:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hector Cao <hector.cao@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix missing measurements on confidential computing
 enabled platform
Message-ID: <20240603161349.bixbkcpdicnjswyz@tomti.i.net-space.pl>
References: <20240531124238.2509512-1-hector.cao@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240531124238.2509512-1-hector.cao@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBNYXkgMzEsIDIwMjQgYXQgMDI6NDI6MzhQTSArMDIwMCwgSGVjdG9yIENhbyB3cm90
ZToKPiBUaGUgbWVhc3VyZW1lbnRzIGZvciBjb25maWRlbnRpYWwgY29tcHV0aW5nIGhhcyBiZWVu
IGludHJvZHVjZWQgaW4gdGhlIGNvbW1pdAo+IDRjNzY1NjViNiAoZWZpL3RwbTogQWRkIEVGSV9D
Q19NRUFTVVJFTUVOVF9QUk9UT0NPTCBzdXBwb3J0KS4gUmVjZW50bHkKPiB0aGlzIHBhdGNoIDMw
NzA4ZGZlMyAodHBtOiBEaXNhYmxlIHRoZSB0cG0gdmVyaWZpZXIgaWYgdGhlIFRQTSBkZXZpY2UK
PiBpcyBub3QgcHJlc2VudCkgaGFzIGJlZW4gaW50cm9kdWNlZCB0byBvcHRpbWl6ZSB0aGUgbWVt
b3J5IHVzYWdlIHdoZW4KPiBUUE0gZGV2aWNlIGlzIG5vdCBhdmFpbGFibGUgb24gdGhlIHBsYXRm
b3JtLiBUaGlzIHBhdGNoIHdpbGwgcHJldmVudCB0aGUKPiB0cG0gbW9kdWxlIHRvIGJlIGxvYWRl
ZCBvbiBjb25maWRlbnRpYWwgY29tcHV0aW5nIHBsYXRmb3JtIChmb3IgZXhhbXBsZQo+IEludGVs
IFREWCkgd2hlcmUgbm8gVFBNIGRldmljZSBpcyBhdmFpbGFibGUuCj4KPiBJbiB0aGlzIHBhdGNo
LCB3ZSBwcm9wb3NlIHRvIGxvYWQgdGhlIHRwbSBtb2R1bGUgZm9yIHRoaXMgdXNlIGNhc2UKPiBi
eSBnZW5lcmFsaXppbmcgdGhlIHRwbSBmZWF0dXJlIGRldGVjdGlvbiBpbiBvcmRlciB0byBjb3Zl
ciBDQyBwbGF0Zm9ybXMuCj4gQmFzaWNhbGx5LCBkbyB3ZSBpdCBieSBkZXRlY3RpbmcgdGhlIGF2
YWlsYWJpbGl0eSBvZiB0aGUgRUZJIHByb3RvY29sCj4gRUZJX0NDX01FQVNVUkVNRU5UX1BST1RP
Q09MLgo+Cj4gRml4ZXMgYnVnIDogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzY1ODIx
CgpNaXNzaW5nIFNPQi4uLgoKPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYyB8
IDcgKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYyBiL2dydWItY29yZS9jb21tYW5kcy9l
ZmkvdHBtLmMKPiBpbmRleCBmMjUwYzMwZGIuLjM4NmVhM2Q2NiAxMDA2NDQKPiAtLS0gYS9ncnVi
LWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90
cG0uYwo+IEBAIC0yOTIsNiArMjkyLDEzIEBAIGdydWJfdHBtX3ByZXNlbnQgKHZvaWQpCj4gIHsK
PiAgICBncnViX2VmaV9oYW5kbGVfdCB0cG1faGFuZGxlOwo+ICAgIGdydWJfZWZpX3VpbnQ4X3Qg
cHJvdG9jb2xfdmVyc2lvbjsKPiArICBncnViX2VmaV9jY19wcm90b2NvbF90ICpjYzsKPiArCj4g
KyAgLy8gaWYgY29uZmlkZW50aWFsIGNvbXB1dGluZyBtZWFzdXJlbWVudCBwcm90b2NvbCBpcyBl
bmFibGVkCj4gKyAgLy8gd2UgY29uc2lkZXIgVFBNIGlzIHByZXNlbnQKClBsZWFzZSBiZSBpbiBs
aW5lIHdpdGggdGhlIEdSVUIgY29kaW5nIHN0eWxlIFsxXS4KCk90aGVyd2lzZSBwYXRjaCBMR1RN
LgoKPiArICBjYyA9IGdydWJfZWZpX2xvY2F0ZV9wcm90b2NvbCAoJmNjX21lYXN1cmVtZW50X2d1
aWQsIE5VTEwpOwo+ICsgIGlmIChjYyAhPSBOVUxMKQo+ICsgICAgcmV0dXJuIDE7CgpEYW5pZWwK
ClsxXSBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIvbWFudWFsL2dydWItZGV2L2dy
dWItZGV2Lmh0bWwjQ29tbWVudHMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
