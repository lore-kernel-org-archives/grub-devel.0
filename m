Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9478CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 12:18:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4IFu-0007Ek-W0; Thu, 02 Oct 2025 08:17:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4IFt-0007EX-RO
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:17:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4IFj-000175-JW
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:17:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59798 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278112AblJBMRc (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 14:17:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 14:17:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loader/i386/linux: Transfer EDID information to kernel
Message-ID: <20251002121730.hof62t3a6qbcikd4@tomti.i.net-space.pl>
References: <20250916114900.266846-1-tzimmermann@suse.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250916114900.266846-1-tzimmermann@suse.de>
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

T24gVHVlLCBTZXAgMTYsIDIwMjUgYXQgMDE6NDg6NDVQTSArMDIwMCwgVGhvbWFzIFppbW1lcm1h
bm4gd3JvdGU6Cj4gVGhlIExpbnV4IGtlcm5lbCdzIHN0cnVjdCBib290cGFyYW1zIHByb3ZpZGVz
IGEgZmllbGQgYXQgb2Zmc2V0IDB4MTQwCj4gZm9yIHN0b3JpbmcgYW4gRURJRCBoZWFkZXIuIENv
cHkgdGhlIHZpZGVvIGFkYXB0ZXIncyBkYXRhIHRvIHRoZSBmaWVsZC4KPgo+IFRoZSBlZGlkX2lu
Zm8gZmllbGQgd2FzIGFkZGVkIGluIDIwMDMgKHNlZSAiW0ZCREVWXSBFRElEIHN1cHBvcnQgZnJv
bQo+IE9wZW5GaXJtd2FyZSBvbiBQUEMgcGxhdG9mb3JtcyBhbmQgZnJvbSB0aGUgQklPUyBvbiBp
bnRlbCBwbGF0Zm9ybXMuIiksCj4gYnV0IG9ubHkgZ290IHVzZWFibGUgaW4gMjAwNCAoc2VlICJb
UEFUQ0hdIEZpeCBFRElEX0lORk8gaW4gemVyby1wYWdlIikuCj4gVGhlIGJvb3QgcHJvdG9jb2wg
d2FzIGF0IHZlcnNpb24gMi4wMyBhdCB0aGF0IHRpbWUuCj4KPiBUaGUgZmllbGQgd2FzIG5ldmVy
IHVzZWQgbXVjaCwgYnV0IHdpdGggdGhlIHJlY2VudCBhZGRpdGlvbiBvZiB0aGUgZWZpZHJtCj4g
YW5kIHZlc2Fkcm0gZHJpdmVycyB0byB0aGUga2VybmVsLCBpdCBiZWNvbWVzIG11Y2ggbW9yZSB1
c2VmdWwuIEFzIHdpdGgKPiB0aGUgaW5pdGlhbCBzY3JlZW4gc2V0dXAsIHRoZXNlIGRyaXZlcnMg
Y2FuIG1ha2UgdXNlIG9mIHRoZSBwcm92aWRlZAo+IEVESUQgaW5mb3JtYXRpb24gZm9yIGJhc2lj
IGRpc3BsYXkgb3V0cHV0Lgo+Cj4gU2lnbmVkLW9mZi1ieTogVGhvbWFzIFppbW1lcm1hbm4gPHR6
aW1tZXJtYW5uQHN1c2UuZGU+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KCkJ1dCBhIGZldyBuaXRzIGJlbG93Li4uCgo+IC0tLQo+ICBncnViLWNv
cmUvbG9hZGVyL2kzODYvbGludXguYyB8IDE2ICsrKysrKysrKysrKysrKysKPiAgZ3J1Yi1jb3Jl
L3ZpZGVvL3ZpZGVvLmMgICAgICAgfCAyMSArKysrKysrKysrKysrKysrKysrKysKPiAgaW5jbHVk
ZS9ncnViL3ZpZGVvLmggICAgICAgICAgfCAgMiArKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDM5IGlu
c2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXgu
YyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCj4gaW5kZXggMTI3MzFmZWIyLi5hZmM4
Njk5YmYgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMKPiArKysg
Yi9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYwo+IEBAIC0yMzQsNiArMjM0LDcgQEAgZ3J1
Yl9lODIwX2FkZF9yZWdpb24gKHN0cnVjdCBncnViX2Jvb3RfZTgyMF9lbnRyeSAqZTgyMF9lbnRy
eSwgaW50ICplODIwX251bSwKPiAgc3RhdGljIGdydWJfZXJyX3QKPiAgZ3J1Yl9saW51eF9zZXR1
cF92aWRlbyAoc3RydWN0IGxpbnV4X2tlcm5lbF9wYXJhbXMgKnBhcmFtcykKPiAgewo+ICsgIHN0
cnVjdCBncnViX3ZpZGVvX2VkaWRfaW5mbyBlZGlkX2luZm87Cj4gICAgc3RydWN0IGdydWJfdmlk
ZW9fbW9kZV9pbmZvIG1vZGVfaW5mbzsKPiAgICB2b2lkICpmcmFtZWJ1ZmZlcjsKPiAgICBncnVi
X2Vycl90IGVycjsKPiBAQCAtMjQ1LDYgKzI0NiwxOSBAQCBncnViX2xpbnV4X3NldHVwX3ZpZGVv
IChzdHJ1Y3QgbGludXhfa2VybmVsX3BhcmFtcyAqcGFyYW1zKQo+ICAgIGlmIChkcml2ZXJfaWQg
PT0gR1JVQl9WSURFT19EUklWRVJfTk9ORSkKPiAgICAgIHJldHVybiAxOwo+Cj4gKyAgZXJyID0g
Z3J1Yl92aWRlb19nZXRfZWRpZCAoJmVkaWRfaW5mbyk7Cj4gKyAgaWYgKGVycikKCmlmIChlcnIg
IT0gR1JVQl9FUlJfTk9ORSkKCj4gKyAgICBncnViX21lbXNldCAoJmVkaWRfaW5mbywgMCwgc2l6
ZW9mIChlZGlkX2luZm8pKTsKPiArCj4gKyAgLyoKPiArICAgKiBXZSBjYW5ub3QgdHJhbnNmZXIg
YW55IGV4dGVuc2lvbnMuIFRoZXJlZm9yZSBjbGVhcgo+ICsgICAqIHRoZSBleHRlbnNpb24gZmxh
ZyBmcm9tIHRoZSBjaGVja3N1bSBhbmQgc2V0IHRoZQo+ICsgICAqIGZpZWxkIHRvIHplcm8uIEFk
ZGluZyB0aGUgZXh0ZW5zaW9uIGZsYWcgdG8gdGhlCj4gKyAgICogY2hlY2tzdW0gZG9lcyB0aGUg
dHJpY2suCj4gKyAgICovCj4gKyAgZWRpZF9pbmZvLmNoZWNrc3VtICs9IGVkaWRfaW5mby5leHRl
bnNpb25fZmxhZzsKPiArICBlZGlkX2luZm8uZXh0ZW5zaW9uX2ZsYWcgPSAwOwo+ICsKPiAgICBl
cnIgPSBncnViX3ZpZGVvX2dldF9pbmZvX2FuZF9maW5pICgmbW9kZV9pbmZvLCAmZnJhbWVidWZm
ZXIpOwo+Cj4gICAgaWYgKGVycikKPiBAQCAtMzM4LDYgKzM1Miw4IEBAIGdydWJfbGludXhfc2V0
dXBfdmlkZW8gKHN0cnVjdCBsaW51eF9rZXJuZWxfcGFyYW1zICpwYXJhbXMpCj4gICAgICB9Cj4g
ICNlbmRpZgo+Cj4gKyAgZ3J1Yl9tZW1jcHkgKHBhcmFtcy0+ZWRpZF9pbmZvLCAmZWRpZF9pbmZv
LCBzaXplb2YgKHBhcmFtcy0+ZWRpZF9pbmZvKSk7Cj4gKwo+ICAgIHJldHVybiBHUlVCX0VSUl9O
T05FOwo+ICB9Cj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3ZpZGVvL3ZpZGVvLmMgYi9ncnVi
LWNvcmUvdmlkZW8vdmlkZW8uYwo+IGluZGV4IDg5MzdkYTc0NS4uYjkyYjcwMzZkIDEwMDY0NAo+
IC0tLSBhL2dydWItY29yZS92aWRlby92aWRlby5jCj4gKysrIGIvZ3J1Yi1jb3JlL3ZpZGVvL3Zp
ZGVvLmMKPiBAQCAtODksNiArODksMjcgQEAgZ3J1Yl92aWRlb19nZXRfaW5mb19hbmRfZmluaSAo
c3RydWN0IGdydWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8sCj4gICAgcmV0dXJuIEdSVUJf
RVJSX05PTkU7Cj4gIH0KPgo+ICsvKiBHZXQgaW5mb3JtYXRpb24gYWJvdXQgY29ubmVjdGVkIGRp
c3BsYXkuICAqLwo+ICtncnViX2Vycl90Cj4gK2dydWJfdmlkZW9fZ2V0X2VkaWQgKHN0cnVjdCBn
cnViX3ZpZGVvX2VkaWRfaW5mbyAqZWRpZF9pbmZvKQo+ICt7Cj4gKyAgZ3J1Yl9lcnJfdCBlcnI7
Cj4gKwo+ICsgIGlmICghIGdydWJfdmlkZW9fYWRhcHRlcl9hY3RpdmUpCgppZiAoZ3J1Yl92aWRl
b19hZGFwdGVyX2FjdGl2ZSA9PSBOVUxMKQoKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVC
X0VSUl9CQURfREVWSUNFLCAibm8gdmlkZW8gbW9kZSBhY3RpdmF0ZWQiKTsKPiArCj4gKyAgaWYg
KGdydWJfdmlkZW9fYWRhcHRlcl9hY3RpdmUtPmdldF9lZGlkKQoKaWYgKGdydWJfdmlkZW9fYWRh
cHRlcl9hY3RpdmUtPmdldF9lZGlkICE9IE5VTEwpCgo+ICsgICAgewo+ICsgICAgICBlcnIgPSBn
cnViX3ZpZGVvX2FkYXB0ZXJfYWN0aXZlLT5nZXRfZWRpZCAoZWRpZF9pbmZvKTsKPiArICAgICAg
aWYgKGVycikKCmlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKCj4gKwlyZXR1cm4gZXJyOwo+ICsg
ICAgfQo+ICsgIGVsc2UKPiArICAgIGdydWJfbWVtc2V0IChlZGlkX2luZm8sIDAsIHNpemVvZiAo
KmVkaWRfaW5mbykpOwo+ICsKPiArICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiArfQoKUGxlYXNl
IGZpeCB0aGUgaXNzdWVzLCBhZGQgYWxsIFJCcyB3aGljaCB5b3UgZ290IGFuZCByZXBvc3QgdGhl
IHBhdGNoLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
