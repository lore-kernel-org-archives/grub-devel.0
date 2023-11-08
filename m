Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 677E5C4332F
	for <grub-devel@archiver.kernel.org>; Wed,  8 Nov 2023 16:06:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0l47-0006Xp-3a; Wed, 08 Nov 2023 11:06:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0l45-0006XP-IJ
 for grub-devel@gnu.org; Wed, 08 Nov 2023 11:06:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0l43-0000jj-TW
 for grub-devel@gnu.org; Wed, 08 Nov 2023 11:06:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45006 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200754AbjKHQF5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Nov 2023 17:05:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Nov 2023 17:05:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH 1/9] kern/ieee1275/init: ppc64: Introduce a request for
 regions_claim
Message-ID: <20231108160556.53plbwcxoz62mnrg@tomti.i.net-space.pl>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-2-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231031175031.370824-2-stefanb@linux.ibm.com>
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

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgMDE6NTA6MjNQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGUgcmVnaW9uc19jbGFpbSgpIGZ1bmN0aW9uIGxpbWl0cyB0aGUgYWxsb2NhdGlv
biBvZiBtZW1vcnkgcmVnaW9ucwo+IGJ5IGV4Y2x1ZGluZyBjZXJ0YWluIG1lbW9yeSBhcmVhcyBm
cm9tIGJlaW5nIHVzZWQgYnkgZ3J1Yi4gVGhpcyBmb3IKCk5pdCwgcy9ncnViL0dSVUIvLi4uIFBs
ZWFzZSBmaXggdGhpcyBpbiBhbGwgY29tbWl0IG1lc3NhZ2VzIGFuZCBjb21tZW50cy4KCj4gZXhh
bXBsZSBpbmNsdWRlcyBhIGdhcCBiZXR3ZWVuIDY0ME1CIGFuZCA3NjhNQiBhcyB3ZWxsIGFzIGFu
IHVwcGVyCj4gbGltaXQgYmV5b25kIHdoaWNoIG5vIG1lbW9yeSBtYXkgYmUgdXNlZCB3aGVuIGFu
IGZhZHVtcCBpcyBwcmVzZW50Lgo+IEhvd2V2ZXIsIHRoZSBpZWVlMTI3NSBsb2FkZXIgZm9yIGtl
cm5lbCBhbmQgaW5pdHJkIGN1cnJlbnRseSBkb2VzIG5vdAo+IGN1cnJlbnQgdXNlIHJlZ2lvbnNf
Y2xhaW0oKSBmb3IgbWVtb3J5IGFsbG9jYXRpb24gb24gUG93ZXJWTSBhbmQKPiBQb3dlcktWTSBh
bmQgdGhlcmVmb3JlIG1heSBhbGxvY2F0ZSBtZW1vcnkgaW4gdGhvc2UgYXJlYXMgdGhhdCBpdAo+
IHNob3VsZCBub3QgdXNlLgo+Cj4gVG8gbWFrZSB0aGUgcmVnaW9uc19jbGFpbSgpIGZ1bmN0aW9u
IG1vcmUgZmxleGlibGUgYW5kIHVsaW1hdGVseSB1c2FibGUKPiBmb3IgdGhlIGllZWUxMjc1IGxv
YWRlciwgaW50cm9kdWNlIGEgcmVxdWVzdCBzdHJ1Y3R1cmUgdG8gcGFzcyB2YXJpb3VzCj4gcGFy
YW1ldGVycyB0byB0aGUgcmVnaW9uc19jbGFpbSgpIGZ1bmN0aW9uIHRoYXQgZGVzY3JpYmUgdGhl
IHByb3BlcnRpZXMKPiBvZiByZXF1ZXN0ZWQgbWVtb3J5IGNodW5rcy4gSW4gYSBmaXJzdCBzdGVw
LCBtb3ZlIHRoZSB0b3RhbCBhbmQgZmxhZ3MKPiB2YXJpYWJsZXMgaW50byB0aGlzIHN0cnVjdHVy
ZS4KPgo+IFNpZ25lZC1vZmYtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNv
bT4KPiBDYzogSGFyaSBCYXRoaW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgo+IENjOiBQYXZp
dGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBpbi5pYm0uY29tPgo+IENjOiBNaWNoYWVsIEVsbGVybWFu
IDxtcGVAZWxsZXJtYW4uaWQuYXU+Cj4gQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVz
LmlibS5jb20+Cj4gQ2M6IE1haGVzaCBTYWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJtLmNvbT4K
PiBDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICBn
cnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAgICAgICAgICAgIHwgIDEgKwo+ICBncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMgICAgICAgIHwgNDMgKysrKysrKysrKysrKysrKysrKystLS0t
LS0tCj4gIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggfCAxMSArKysrKysr
Cj4gIDMgZmlsZXMgY2hhbmdlZCwgNDUgaW5zZXJ0aW9ucygrKSwgMTAgZGVsZXRpb25zKC0pCj4g
IGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5o
Cj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtIGIvZ3J1Yi1jb3JlL01ha2Vm
aWxlLmFtCj4gaW5kZXggZjBjYjJmMmNjLi40ZjlmM2Y5NjMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL01ha2VmaWxlLmFtCj4gKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCj4gQEAgLTI0MCw2
ICsyNDAsNyBAQCBlbmRpZgo+Cj4gIGlmIENPTkRfcG93ZXJwY19pZWVlMTI3NQo+ICBLRVJORUxf
SEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUx
Mjc1LmgKPiArS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1
Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKPiAgS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRv
cF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi90ZXJtaW5mby5oCj4gIEtFUk5FTF9IRUFERVJfRklMRVMg
Kz0gJCh0b3Bfc3JjZGlyKS9pbmNsdWRlL2dydWIvZXh0Y21kLmgKPiAgS0VSTkVMX0hFQURFUl9G
SUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9saWIvYXJnLmgKPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvaW5pdC5jCj4gaW5kZXggZDZjOWM5MDQ5Li4wNjFjMjhjOTggMTAwNjQ0Cj4gLS0tIGEvZ3J1
Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvaW5pdC5jCj4gQEAgLTQ2LDYgKzQ2LDkgQEAKPiAgI2lmZGVmIF9fc3BhcmNfXwo+ICAjaW5j
bHVkZSA8Z3J1Yi9tYWNoaW5lL2tlcm5lbC5oPgo+ICAjZW5kaWYKPiArI2lmZGVmIF9fcG93ZXJw
Y19fCj4gKyNpbmNsdWRlIDxncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaD4KPiArI2VuZGlm
Cj4KPiAgLyogVGhlIG1heGltdW0gaGVhcCBzaXplIHdlJ3JlIGdvaW5nIHRvIGNsYWltIGF0IGJv
b3QuIE5vdCB1c2VkIGJ5IHNwYXJjLiAqLwo+ICAjaWZkZWYgX19pMzg2X18KPiBAQCAtMzE3LDkg
KzMyMCw5IEBAIGNvdW50X2ZyZWUgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBs
ZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAo+Cj4gIHN0YXRpYyBpbnQKPiAgcmVnaW9uc19j
bGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlf
dHlwZV90IHR5cGUsCj4gLQkgICAgICB1bnNpZ25lZCBpbnQgZmxhZ3MsIHZvaWQgKmRhdGEpCj4g
KwkgICAgICAgdm9pZCAqZGF0YSkKCldoeSBub3QgInN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVl
c3QgKnJjciIgaW5zdGVhZCBvZiAidm9pZCAqZGF0YSI/ClRoZW4geW91IGRvIG5vdCBuZWVkIGV4
dHJhIGFzc2lnbm1lbnQgYmVsb3cuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
