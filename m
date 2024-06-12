Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09F6EC27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 17:02:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHRM2-0004Ni-B1; Wed, 12 Jun 2024 13:01:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHRM0-0004M8-8V
 for grub-devel@gnu.org; Wed, 12 Jun 2024 13:01:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHRLy-0004Uw-Co
 for grub-devel@gnu.org; Wed, 12 Jun 2024 13:01:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48882 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2231672AbkFLRBi (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 19:01:38 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 19:01:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com, pjones@redhat.com
Subject: Re: [PATCH v1 2/2] mkimage: adding sbat data into sbat ELF Note on
 powerpc
Message-ID: <20240612170137.5jrxtecb5cvaxrw5@tomti.i.net-space.pl>
References: <20240606161410.2396187-1-sudhakar@linux.ibm.com>
 <20240606161410.2396187-3-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240606161410.2396187-3-sudhakar@linux.ibm.com>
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

T24gVGh1LCBKdW4gMDYsIDIwMjQgYXQgMDk6NDQ6MTBQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IGl0IHJlYWRzIHRoZSBTQkFUIGRhdGEgZnJvbSBzYmF0LmNzdiBhbmQgY3Jl
YXRlIHRoZSBFTEYgTm90ZSBmb3IgaXQgdGhlbgo+IHN0b3JlIHRoZSBTQkFUIGRhdGEgb24gaXQg
d2hpbGUgZ2VuZXJhdGUgaW1hZ2Ugd2l0aCAtcyBvcHRpb24KCk1heSBJIGFzayB5b3UgdG8gdXNl
IHByb3BlciBFbmdsaXNoIHNlbnRlbmNlcyBpbiB0aGUgY29tbWl0IG1lc3NhZ2VzPwoKPiBTaWdu
ZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4g
Q28tYXV0aG9yZWQtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IC0tLQo+ICB1
dGlsL21raW1hZ2UuYyB8IDE5ICsrKysrKysrKysrKysrKy0tLS0KPiAgMSBmaWxlIGNoYW5nZWQs
IDE1IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvdXRpbC9t
a2ltYWdlLmMgYi91dGlsL21raW1hZ2UuYwo+IGluZGV4IDViN2U5NzdlZS4uY2ExNzE4ZjRkIDEw
MDY0NAo+IC0tLSBhL3V0aWwvbWtpbWFnZS5jCj4gKysrIGIvdXRpbC9ta2ltYWdlLmMKPiBAQCAt
OTU0LDggKzk1NCw5IEBAIGdydWJfaW5zdGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29uc3QgY2hhciAq
ZGlyLCBjb25zdCBjaGFyICpwcmVmaXgsCj4gICAgICAgIHRvdGFsX21vZHVsZV9zaXplICs9IGR0
Yl9zaXplICsgc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyKTsKPiAgICAgIH0KPgo+
IC0gIGlmIChzYmF0X3BhdGggIT0gTlVMTCAmJiBpbWFnZV90YXJnZXQtPmlkICE9IElNQUdFX0VG
SSkKPiAtICAgIGdydWJfdXRpbF9lcnJvciAoXygiLnNiYXQgc2VjdGlvbiBjYW4gYmUgZW1iZWRk
ZWQgaW50byBFRkkgaW1hZ2VzIG9ubHkiKSk7Cj4gKyAgaWYgKHNiYXRfcGF0aCAhPSBOVUxMICYm
IChpbWFnZV90YXJnZXQtPmlkICE9IElNQUdFX0VGSSAmJiBpbWFnZV90YXJnZXQtPmlkICE9IElN
QUdFX1BQQykpCj4gKyAgICBncnViX3V0aWxfZXJyb3IgKF8oIi5zYmF0IHNlY3Rpb24gY2FuIGJl
IGVtYmVkZGVkIGludG8gRUZJIGltYWdlcy8iCj4gKyAgICAgICAgICAgICAgICAgICAgICAgInNi
YXQgRUxGIE5vdGUgY2FiIGJlIGFkZGVkIGludG8gcG93ZXJwYy1pZWVlMTI3NSBpbWFnZXMgb25s
eSIpKTsKCnMvY2FiL2Nhbi8KCj4KPiAgICBpZiAoZGlzYWJsZV9zaGltX2xvY2spCj4gICAgICB0
b3RhbF9tb2R1bGVfc2l6ZSArPSBzaXplb2YgKHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIpOwo+
IEBAIC0xODI4LDYgKzE4MjksMTYgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25z
dCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKPiAgICAgIGNhc2UgSU1BR0VfSTM4Nl9J
RUVFMTI3NToKPiAgICAgICAgewo+ICAJZ3J1Yl91aW50NjRfdCB0YXJnZXRfYWRkcjsKPiArICAg
ICAgIGNoYXIgKnNiYXQgPSBOVUxMOwo+ICsKPiArCWlmIChzYmF0X3BhdGggIT0gTlVMTCkKPiAr
CSAgewo+ICsJICAgIHNiYXRfc2l6ZSA9IGdydWJfdXRpbF9nZXRfaW1hZ2Vfc2l6ZSAoc2JhdF9w
YXRoKTsKPiArICAgICAgICAgICAgc2JhdCA9IHhtYWxsb2MgKHNiYXRfc2l6ZSk7CgpQbGVhc2Ug
dXNlIHRhYnMgYW5kIHNwYWNlcyB0byBwcm9wZXJseSBmb3JtYXQgdGhlIGNvZGUuIEUuZy4gb25l
IGxpbmUgYWJvdmUgaXMgY29ycmVjdC4KCj4gKwkgICAgZ3J1Yl91dGlsX2xvYWRfaW1hZ2UgKHNi
YXRfcGF0aCwgc2JhdCk7Cj4gKyAgICAgICAgICAgIGxheW91dC5zYmF0X3NpemUgPSBzYmF0X3Np
emU7CgpEaXR0by4KCj4gKwkgIH0KPiArCj4gIAlpZiAoaW1hZ2VfdGFyZ2V0LT5pZCA9PSBJTUFH
RV9MT09OR1NPTl9FTEYpCj4gIAkgIHsKPiAgCSAgICBpZiAoY29tcCA9PSBHUlVCX0NPTVBSRVNT
SU9OX05PTkUpCj4gQEAgLTE4MzksMTAgKzE4NTAsMTAgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRl
X2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKPiAgCWVsc2UKPiAg
CSAgdGFyZ2V0X2FkZHIgPSBpbWFnZV90YXJnZXQtPmxpbmtfYWRkcjsKPiAgCWlmIChpbWFnZV90
YXJnZXQtPnZvaWRwX3NpemVvZiA9PSA0KQo+IC0JICBncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxm
MzIgKGltYWdlX3RhcmdldCwgbm90ZSwgYXBwc2lnX3NpemUsICZjb3JlX2ltZywgJmNvcmVfc2l6
ZSwKPiArCSAgZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZjMyIChpbWFnZV90YXJnZXQsIG5vdGUs
IGFwcHNpZ19zaXplLCBzYmF0LCAmY29yZV9pbWcsICZjb3JlX3NpemUsCj4gIAkJCQkgICAgICAg
dGFyZ2V0X2FkZHIsICZsYXlvdXQpOwo+ICAJZWxzZQo+IC0JICBncnViX21raW1hZ2VfZ2VuZXJh
dGVfZWxmNjQgKGltYWdlX3RhcmdldCwgbm90ZSwgYXBwc2lnX3NpemUsICZjb3JlX2ltZywgJmNv
cmVfc2l6ZSwKPiArCSAgZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZjY0IChpbWFnZV90YXJnZXQs
IG5vdGUsIGFwcHNpZ19zaXplLCBzYmF0LCAmY29yZV9pbWcsICZjb3JlX3NpemUsCj4gIAkJCQkg
ICAgICAgdGFyZ2V0X2FkZHIsICZsYXlvdXQpOwo+ICAgICAgICB9Cj4gICAgICAgIGJyZWFrOwoK
SSBoYXZlIGEgZmVlbGluZyB0aGlzIGh1bmsgc2hvdWxkIGdvIHRvIHRoZSBmaXJzdCBwYXRjaC4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
