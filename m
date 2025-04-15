Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3FA2C369B8
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 14:53:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4hfQ-0003DY-9N; Tue, 15 Apr 2025 10:53:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4hfO-0003DM-Gj
 for grub-devel@gnu.org; Tue, 15 Apr 2025 10:53:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4hfL-000124-LP
 for grub-devel@gnu.org; Tue, 15 Apr 2025 10:53:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53340 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2216682AblDOOxc (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Apr 2025 16:53:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Apr 2025 16:53:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 3/5] efi/sb: Add API for retrieving shim loader image
 handles
Message-ID: <20250415145331.5xtnmwkpqrhgwnty@tomti.i.net-space.pl>
References: <20250401102645.126390-1-mate.kukri@canonical.com>
 <20250401102645.126390-4-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250401102645.126390-4-mate.kukri@canonical.com>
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

T24gVHVlLCBBcHIgMDEsIDIwMjUgYXQgMTE6MjY6NDNBTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBOb3QgcmV1c2luZyB0aGVzZSBoYW5kbGVzIHdpbGwgcmVzdWx0IGluIGltYWdlIG1lYXN1
cmVtZW50cyBzaG93aW5nIHVwCj4gdHdpY2UgaW4gdGhlIGV2ZW50IGxvZy4KPgo+IFNpZ25lZC1v
ZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KPiAtLS0KPiAgZ3J1
Yi1jb3JlL2tlcm4vZWZpL3NiLmMgfCAxNiArKysrKysrKysrKysrKysrCj4gIGluY2x1ZGUvZ3J1
Yi9lZmkvc2IuaCAgIHwgIDQgKysrKwo+ICAyIGZpbGVzIGNoYW5nZWQsIDIwIGluc2VydGlvbnMo
KykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYyBiL2dydWItY29yZS9r
ZXJuL2VmaS9zYi5jCj4gaW5kZXggMzRiYTMyM2VlLi42YzRkZDVmODUgMTAwNjQ0Cj4gLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+
IEBAIC0zNiw2ICszNiw4IEBAIHN0YXRpYyBncnViX2d1aWRfdCBzaGltX2xvYWRlcl9ndWlkID0g
R1JVQl9FRklfU0hJTV9JTUFHRV9MT0FERVJfR1VJRDsKPiAgc3RhdGljIGdydWJfZWZpX2xvYWRl
cl90ICpzaGltX2xvYWRlciA9IE5VTEw7Cj4gIHN0YXRpYyBncnViX2VmaV9zaGltX2xvY2tfcHJv
dG9jb2xfdCAqc2hpbV9sb2NrID0gTlVMTDsKPgo+ICtzdGF0aWMgZ3J1Yl9lZmlfaGFuZGxlX3Qg
bGFzdF92ZXJpZmllZF9pbWFnZV9oYW5kbGU7CgpzdGF0aWMgZ3J1Yl9lZmlfaGFuZGxlX3QgbGFz
dF92ZXJpZmllZF9pbWFnZV9oYW5kbGUgPSBOVUxMOwoKPiAgLyoKPiAgICogRGV0ZXJtaW5lIHdo
ZXRoZXIgd2UncmUgaW4gc2VjdXJlIGJvb3QgbW9kZS4KPiAgICoKPiBAQCAtMTgxLDEwICsxODMs
MTYgQEAgc2hpbV9sb2NrX3ZlcmlmaWVyX3dyaXRlICh2b2lkICpjb250ZXh0IF9fYXR0cmlidXRl
X18gKCh1bnVzZWQpKSwgdm9pZCAqYnVmLCBncnUKPgo+ICAgIGlmIChzaGltX2xvYWRlcikKPiAg
ICAgIHsKPiArICAgICAgaWYgKGxhc3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlKQoKaWYgKGxhc3Rf
dmVyaWZpZWRfaW1hZ2VfaGFuZGxlICE9IE5VTEwpCgpQbGVhc2UgZml4IHNpbWlsYXIgaXNzdWVz
IGV2ZXJ5d2hlcmUuLi4KCj4gKyAgICAgICAgewo+ICsgICAgICAgICAgc2hpbV9sb2FkZXItPnVu
bG9hZF9pbWFnZSAobGFzdF92ZXJpZmllZF9pbWFnZV9oYW5kbGUpOwo+ICsgICAgICAgICAgbGFz
dF92ZXJpZmllZF9pbWFnZV9oYW5kbGUgPSBOVUxMOwoKSSBhbSBub3QgZW50aXJlbHkgc3VyZSB3
aHkgeW91IHVubG9hZCB0aGUgaW1hZ2UgaGVyZS4gSWYgaXQgaXMgcmVhbGx5Cm5lZWRlZCBJIHRo
aW5rIGl0IHJlcXVpcmVzIGFuIGV4cGxhbmF0aW9uLgoKPiArICAgICAgICB9Cj4KPiAgICAgICAg
aWYgKHNoaW1fbG9hZGVyLT5sb2FkX2ltYWdlIChmYWxzZSwgZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxl
LCBOVUxMLCBidWYsIHNpemUsICZpbWFnZV9oYW5kbGUpICE9IEdSVUJfRUZJX1NVQ0NFU1MpCj4g
ICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9TSUdOQVRVUkUsIE5fKCJi
YWQgc2hpbSBzaWduYXR1cmUiKSk7Cj4KPiArICAgICAgbGFzdF92ZXJpZmllZF9pbWFnZV9oYW5k
bGUgPSBpbWFnZV9oYW5kbGU7Cj4gICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+ICAgICAg
fQo+ICAgIGlmIChzaGltX2xvY2spCj4gQEAgLTI0MiwzICsyNTAsMTEgQEAgZ3J1Yl9pc191c2lu
Z19sZWdhY3lfc2hpbV9sb2NrX3Byb3RvY29sICh2b2lkKQo+ICB7Cj4gICAgcmV0dXJuICFzaGlt
X2xvYWRlciAmJiBzaGltX2xvY2s7Cj4gIH0KPiArCj4gK2dydWJfZWZpX2hhbmRsZV90Cj4gK2dy
dWJfZWZpX2dldF9sYXN0X3ZlcmlmaWVkX2ltYWdlX2hhbmRsZSAodm9pZCkKPiArewo+ICsgIGdy
dWJfZWZpX2hhbmRsZV90IHRtcCA9IGxhc3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlOwo+ICsgIGxh
c3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlID0gTlVMTDsKCldoeSBkbyB5b3UgcmVzZXQgbGFzdF92
ZXJpZmllZF9pbWFnZV9oYW5kbGUgaGVyZT8gVGhlICJnZXQiIGZ1bmN0aW9uCnNob3VsZCBub3Qg
ZG8gdGhhdC4gQW5kIGlmIGl0IGlzIG5lZWRlZCB0aGVuIGl0IGhhcyB0byBiZSBleHBsYWluZWQg
d2h5LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
