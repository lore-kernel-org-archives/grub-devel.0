Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3FACCD11C2
	for <grub-devel@archiver.kernel.org>; Fri,  5 Apr 2024 11:24:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rshfW-0006lC-6h; Fri, 05 Apr 2024 07:23:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rshfU-0006ki-8b
 for grub-devel@gnu.org; Fri, 05 Apr 2024 07:23:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rshfS-0007cb-Le
 for grub-devel@gnu.org; Fri, 05 Apr 2024 07:23:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50616 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78695AbkDELXb (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 5 Apr 2024 13:23:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 5 Apr 2024 13:23:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Ard Biesheuvel <ardb@kernel.org>,
 Glenn Washburn <development@efficientek.com>,
 Dave Pickens <drummer@pobox.com>
Subject: Re: [PATCH] STACK_PROTECTOR: Support symbols emitted by windows
 compiler
Message-ID: <20240405112329.ffzjimcspht7fgr6@tomti.i.net-space.pl>
References: <CAEaD8JPpGcAaHa0ZpS_tifNDjbRBO6BOQzu135kh+MYq0eUVAA@mail.gmail.com>
 <20240404204745.iqwzfikhdqcqtjsk@tomti.i.net-space.pl>
 <CAEaD8JNWh_5ByoA0EoJiTceztmw13yvm-ES737g3wEqz3ScpFQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JNWh_5ByoA0EoJiTceztmw13yvm-ES737g3wEqz3ScpFQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gRnJpLCBBcHIgMDUsIDIwMjQgYXQgMTI6Mzk6NDFBTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gSSBkaWRuJ3Qga25vdyBhYm91dCB1c2luZyB3ZWFrcmVm
IGZvciB0aGlzIGJ1dCBJJ20gZmluZSB3aXRoIHRoZSBhcHByb2FjaC4gSnVzdAo+IG9uZSB0aGlu
ZzogY2FuIHdlIGNvbmRpdGlvbiBpdCBvbiBIQVZFX0FTTV9VU0NPUkUgdGVzdCBpbnN0ZWFkIG9m
IHBsYXRmb3JtPwoKSW50ZXJlc3RpbmdseSBpdCBpcyBzZXQgdG8gMCBmb3IgeDg2XzY0IE1pbkdX
IGFuZCBvdGhlciBMaW51eCBidWlsZHMKYW5kIHNldCB0byAxIGZvciBpNjg2IE1pbkdXLiBBbmQg
aXQgbG9va3Mgb25seSB4ODZfNjQgTWluR1cgYnVpbGRzIGFyZQpicm9rZW4uIFNvLCB0aGUgSEFW
RV9BU01fVVNDT1JFIGl0c2VsZiB3b3VsZCBub3Qgd29yayBmb3IgdXMuIEluc3RlYWQKSSB3b3Vs
ZCBkbyBzL19XSU4zMi9fV0lONjQvIGluIHRoZSBpZmRlZmVyeSBiZWxvdyB0byBpbXByb3ZlIGRl
dGVjdGlvbi4KQUZBSUNUIHRoZSAiI2lmIGRlZmluZWQoX1dJTjMyKSAmJiAhZGVmaW5lZChfX0NZ
R1dJTl9fKSIgaXMgY29tbW9uCm1lY2hhbmlzbSB0byBkZXRlY3QgTWluR1cgaW4gZ2VuZXJhbC4K
Cj4gTGUgamV1LiA0IGF2ci4gMjAyNCwgMjM6NDcsIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1z
cGFjZS5wbD4gYSDDqWNyaXTCoDoKPiAgICAgIEFkZGluZyBBcmQsIEdsZW5uIGFuZCBEYXZlLi4u
Cj4KPiAgICAgIEZpcnN0IG9mIGFsbCwgc29ycnkgZm9yIGxhdGUgcmVwbHkgYnV0IEkgd2FzIGJ1
c3kgd2l0aCBvdGhlciBzdHVmZi4uLgo+Cj4gICAgICBPbiBGcmksIE1hciAxNSwgMjAyNCBhdCAw
OTo0MzoyMlBNICswMzAwLCBWbGFkaW1pciAncGhjb2RlcicKPiAgICAgIFNlcmJpbmVua28gd3Jv
dGU6Cj4gICAgICA+IHN0YWNrIHByb3RlY3RvciBuZWVkcyBzeW1ib2xzIHdpdGgganVzdCBvbmUg
dW5kZXJzY29yZSBpbiBDCj4gICAgICA+IG5hbWUgdW5saWtlIHVuaXggdmFyaWFudCB0aGF0IG5l
ZWRzIGRvdWJsZSB1bmRlcnNjb3JlLgo+ICAgICAgPiBTdXBwbHkgYm90aCBzeW1ib2xzIGZvciBz
aW1wbGljaXR5Cj4gICAgICA+Cj4gICAgICA+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJp
bmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+Cj4gICAgICBJIGRvIG5vdCBsaWtlIHlvdXIgc29s
dXRpb24gYmVjYXVzZSBpdCBhZGRzIHVubmVlZGVkIGNvZGUvc3ltYm9scyB0bwo+ICAgICAgc29t
ZSBFRkkgYnVpbGRzLiBJIGNvbWUgdXAgd2l0aCB0d28gb3RoZXIgc29sdXRpb25zLgo+Cj4gICAg
ICBGaXJzdCwgbGV0J3MgZGVmaW5lIGFuIGFsaWFzIHdoZW4gdXNpbmcgTWluR1cgYnVpbGQgZW52
aXJvbm1lbnQ6Cj4KPiAgICAgIGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvc3RhY2tfcHJvdGVj
dG9yLmggYi9pbmNsdWRlL2dydWIvCj4gICAgICBzdGFja19wcm90ZWN0b3IuaAo+ICAgICAgaW5k
ZXggYzg4ZGMwMGI1Li44ZDk5ZmQ1MGUgMTAwNjQ0Cj4gICAgICAtLS0gYS9pbmNsdWRlL2dydWIv
c3RhY2tfcHJvdGVjdG9yLmgKPiAgICAgICsrKyBiL2luY2x1ZGUvZ3J1Yi9zdGFja19wcm90ZWN0
b3IuaAo+ICAgICAgQEAgLTI1LDYgKzI1LDEwIEBACj4gICAgICDCoCNpZmRlZiBHUlVCX1NUQUNL
X1BST1RFQ1RPUgo+ICAgICAgwqBleHRlcm4gZ3J1Yl9hZGRyX3QgRVhQT1JUX1ZBUiAoX19zdGFj
a19jaGtfZ3VhcmQpOwo+ICAgICAgwqBleHRlcm4gdm9pZCBfX2F0dHJpYnV0ZV9fICgobm9yZXR1
cm4pKSBFWFBPUlRfRlVOQyAoX19zdGFja19jaGtfZmFpbCkgKHZvaWQpOwo+ICAgICAgKyNpZiBk
ZWZpbmVkKF9XSU4zMikgJiYgIWRlZmluZWQoX19DWUdXSU5fXykKPiAgICAgICtzdGF0aWMgZ3J1
Yl9hZGRyX3QgX19hdHRyaWJ1dGVfXyAoKHdlYWtyZWYoIl9fc3RhY2tfY2hrX2d1YXJkIikpKSBF
WFBPUlRfVkFSIChfc3RhY2tfY2hrX2d1YXJkKTsKPiAgICAgICtzdGF0aWMgdm9pZCBfX2F0dHJp
YnV0ZV9fICgobm9yZXR1cm4sIHdlYWtyZWYoIl9fc3RhY2tfY2hrX2ZhaWwiKSkpIEVYUE9SVF9G
VU5DIChfc3RhY2tfY2hrX2ZhaWwpICh2b2lkKTsKPiAgICAgICsjZW5kaWYKPiAgICAgIMKgI2Vu
ZGlmCj4KPiAgICAgIMKgI2VuZGlmIC8qIEdSVUJfU1RBQ0tfUFJPVEVDVE9SX0ggKi8KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
