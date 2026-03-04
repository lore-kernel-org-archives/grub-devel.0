Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67B50EB7EB1
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 08:44:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxhqQ-00035s-O6; Wed, 04 Mar 2026 03:44:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vxhqL-00035G-Gi
 for grub-devel@gnu.org; Wed, 04 Mar 2026 03:44:34 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vxhqD-0001fI-Lw
 for grub-devel@gnu.org; Wed, 04 Mar 2026 03:44:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=OiSyrUr7GA0XpcJQ4mcjK/xCQpp2fUtYDhW50rkXHis=; t=1772613865;
 x=1773218665; b=FiK02k3h8pxAh6HbbFCyQ1eVO53UoBXFBcyMr2a/N+bCok3k9tLCub1Uo2/Nr
 6950UsQ7RyhzTSZStj6FmOoo38DwA+zrOqV5XWT8PgKpnc5e6TCiCd4qnwL6dAPfabqG6qUrVGSHK
 FfNW5DHyRoEY/rO/U16jBNiXFdJ4NyjSAHKGHE/XFZGFBOrBQSjQR0dMdLPjEnBhrRWPZE19J9pzT
 n4FzuoUXvoXVYhnPPgdy/UXnZ/sgtEkhA/zx/nSGYuzpPPDRuoLhCj0vB+6UQOmGC2fHgfpEBPz5+
 1Bcqmw1cYF8zCDvBVDWN/qVXFWWjJVJsJSgUPJeTs+IQyaKTPQ==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vxhpy-00000000sI3-0rNG; Wed, 04 Mar 2026 09:44:10 +0100
Received: from p5dc55f29.dip0.t-ipconnect.de ([93.197.95.41]
 helo=suse-laptop.fritz.box) by inpost2.zedat.fu-berlin.de (Exim 4.99)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1vxhpx-000000038N3-46sp; Wed, 04 Mar 2026 09:44:10 +0100
Message-ID: <b6a44c91f4fd2e3a618f7d2f38b7c78ed30111de.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v2] appendedsig: Exclude PKS support for grub-emu
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com, 
 mlewando@redhat.com, phcoder@gmail.com, Sudhakar Kuppusamy
 <sudhakar@linux.ibm.com>, 	stefanb@linux.ibm.com
Date: Wed, 04 Mar 2026 09:44:09 +0100
In-Reply-To: <20260303151515.98524-1-sudhakar@linux.ibm.com>
References: <20260303151515.98524-1-sudhakar@linux.ibm.com>
User-Agent: Evolution 3.58.3 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 93.197.95.41
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.322, RCVD_IN_VALIDITY_SAFE_BLOCKED=1.141,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCAyMDI2LTAzLTAzIGF0IDIwOjQ1ICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3Jv
dGU6Cj4gQ29uZmlndXJpbmcgdGhlIGJ1aWxkIHdpdGggLS13aXRoLXBsYXRmb3JtPWVtdSBmYWls
cyBvbiAzMi1iaXQgUG93ZXJQQyB3aXRoOgo+IAo+IC91c3IvYmluL2xkOiBhcHBlbmRlZHNpZy5t
b2R1bGU6IGluIGZ1bmN0aW9uIGBncnViX21vZF9pbml0JzoKPiAvaG9tZS9nbGF1Yml0ei9ncnVi
L2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jOjE2MTU6KC50ZXh0
KzB4MmFiNCk6IHVuZGVmaW5lZCByZWZlcmVuY2UgdG8gYGdydWJfcGtzX2dldF9rZXlzdG9yZScK
PiAvdXNyL2Jpbi9sZDogYXBwZW5kZWRzaWcubW9kdWxlOiBpbiBmdW5jdGlvbiBgY3JlYXRlX2Ri
c19mcm9tX3Brcyc6Cj4gL2hvbWUvZ2xhdWJpdHovZ3J1Yi9ncnViLWNvcmUvY29tbWFuZHMvYXBw
ZW5kZWRzaWcvYXBwZW5kZWRzaWcuYzoxNDAwOigudGV4dCsweDJjM2MpOiB1bmRlZmluZWQgcmVm
ZXJlbmNlIHRvIGBncnViX3Brc19mcmVlX2RhdGEnCj4gY29sbGVjdDI6IGVycm9yOiBsZCByZXR1
cm5lZCAxIGV4aXQgc3RhdHVzCj4gCj4gRml4aW5nIHRoaXMgYnkgZXhjbHVkaW5nIHRoZSBQbGF0
Zm9ybSBLZXlzdG9yZSAoUEtTKSBmb3IgZ3J1Yi1lbXUuCj4gCj4gUmVwb3J0ZWQtYnk6IEpvaG4g
UGF1bCBBZHJpYW4gR2xhdWJpdHogPGdsYXViaXR6QHBoeXNpay5mdS1iZXJsaW4uZGU+Cj4gU2ln
bmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+
IC0tLQo+IHYxOiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwv
MjAyNi0wMi9tc2cwMDA5NC5odG1sCj4gVGhhbmsgeW91LCBKb2huIFBhdWwgQWRyaWFuIEdsYXVi
aXR6IGFuZCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbywKPiBmb3IgeW91ciBmZWVkYmFj
ayBvbiB2MS4KPiAKPiB2MjogQXZvaWRlZCB0aGUgaW5jbHVzaW9uIG9mIHRoZSBwb3dlcnBjL2ll
ZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmggYW5kCj4gICAgIFBLUyBzdXBwb3J0IGluIGVtdS4K
PiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgICAg
ICB8IDEyICsrKysrKysrKysrKwo+ICBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0
Zm9ybV9rZXlzdG9yZS5oIHwgMTMgLS0tLS0tLS0tLS0tLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDEy
IGluc2VydGlvbnMoKyksIDEzIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyBiL2dydWItY29yZS9jb21tYW5k
cy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCj4gaW5kZXggNWM1M2Y2MzRjLi42NWVjMTM0YzAg
MTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2ln
LmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwo+
IEBAIC0zMyw3ICszMyw5IEBACj4gICNpbmNsdWRlIDxsaWJ0YXNuMS5oPgo+ICAjaW5jbHVkZSA8
Z3J1Yi9lbnYuaD4KPiAgI2luY2x1ZGUgPGdydWIvbG9ja2Rvd24uaD4KPiArI2lmICFkZWZpbmVk
KEdSVUJfTUFDSElORV9FTVUpCj4gICNpbmNsdWRlIDxncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxh
dGZvcm1fa2V5c3RvcmUuaD4KPiArI2VuZGlmCj4gICNpbmNsdWRlIDxncnViL2VmaS9wa3MuaD4K
PiAgCj4gICNpbmNsdWRlICJhcHBlbmRlZHNpZy5oIgo+IEBAIC0xMjMsOCArMTI1LDEwIEBAIHN0
YXRpYyBib29sIGNoZWNrX3NpZ3MgPSBmYWxzZTsKPiAgICovCj4gIHN0YXRpYyBib29sIGFwcGVu
ZF9rZXlfbWdtdCA9IGZhbHNlOwo+ICAKPiArI2lmICFkZWZpbmVkKEdSVUJfTUFDSElORV9FTVUp
Cj4gIC8qIFBsYXRmb3JtIEtleVN0b3JlIGRiIGFuZCBkYnguICovCj4gIHN0YXRpYyBncnViX3Br
c190ICpwa3Nfa2V5c3RvcmU7Cj4gKyNlbmRpZgo+ICAKPiAgLyogQXBwZW5kZWQgc2lnbmF0dXJl
IHNpemUuICovCj4gIHN0YXRpYyBncnViX3NpemVfdCBhcHBlbmRfc2lnX2xlbiA9IDA7Cj4gQEAg
LTM0NCw2ICszNDgsNyBAQCBhZGRfaGFzaCAoZ3J1Yl91aW50OF90ICpjb25zdCBkYXRhLCBjb25z
dCBncnViX3NpemVfdCBkYXRhX3NpemUsIHNiX2RhdGFiYXNlX3QgKgo+ICAgIHJldHVybiBHUlVC
X0VSUl9OT05FOwo+ICB9Cj4gIAo+ICsjaWYgIWRlZmluZWQoR1JVQl9NQUNISU5FX0VNVSkKPiAg
c3RhdGljIGJvb2wKPiAgaXNfaGFzaCAoY29uc3QgZ3J1Yl9wYWNrZWRfZ3VpZF90ICpndWlkKQo+
ICB7Cj4gQEAgLTM3MCw2ICszNzUsNyBAQCBpc194NTA5IChjb25zdCBncnViX3BhY2tlZF9ndWlk
X3QgKmd1aWQpCj4gIAo+ICAgIHJldHVybiBmYWxzZTsKPiAgfQo+ICsjZW5kaWYKPiAgCj4gIHN0
YXRpYyBib29sCj4gIGlzX2NlcnRfbWF0Y2ggKGNvbnN0IGdydWJfeDUwOV9jZXJ0X3QgKmNlcnQx
LCBjb25zdCBncnViX3g1MDlfY2VydF90ICpjZXJ0MikKPiBAQCAtMTI2OSw2ICsxMjc1LDcgQEAg
Z3J1Yl9jbWRfYWRkX2RieF9oYXNoIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFy
Z2MgX19hdHRyaWJ1dGVfXyAoKHVudXMKPiAgICByZXR1cm4gcmM7Cj4gIH0KPiAgCj4gKyNpZiAh
ZGVmaW5lZChHUlVCX01BQ0hJTkVfRU1VKQo+ICAvKiBBZGQgdGhlIFguNTA5IGNlcnRpZmljYXRl
cy9iaW5hcnkgaGFzaCB0byB0aGUgZGIgbGlzdCBmcm9tIFBLUy4gKi8KPiAgc3RhdGljIGdydWJf
ZXJyX3QKPiAgbG9hZF9wa3MyZGIgKHZvaWQpCj4gQEAgLTEzMzAsNiArMTMzNyw3IEBAIGxvYWRf
cGtzMmRieCAodm9pZCkKPiAgCj4gICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gIH0KPiArI2Vu
ZGlmCj4gIAo+ICAvKgo+ICAgKiBFeHRyYWN0IHRoZSBYLjUwOSBjZXJ0aWZpY2F0ZXMgZnJvbSB0
aGUgRUxGIE5vdGUgaGVhZGVyLCBwYXJzZSBpdCwgYW5kIGFkZAo+IEBAIC0xMzc4LDYgKzEzODYs
NyBAQCBsb2FkX2VsZjJkYiAodm9pZCkKPiAgc3RhdGljIHZvaWQKPiAgY3JlYXRlX2Ric19mcm9t
X3BrcyAodm9pZCkKPiAgewo+ICsjaWYgIWRlZmluZWQoR1JVQl9NQUNISU5FX0VNVSkKPiAgICBn
cnViX2Vycl90IGVycjsKPiAgCj4gICAgZXJyID0gbG9hZF9wa3MyZGJ4ICgpOwo+IEBAIC0xNDAy
LDYgKzE0MTEsNyBAQCBjcmVhdGVfZGJzX2Zyb21fcGtzICh2b2lkKQo+ICAgICAgICAgICAgICAg
ICAgInRoZSBkYnggbGlzdCBub3cgaGFzICV1IGtleXNcbiIsCj4gICAgICAgICAgICAgICAgICBk
Yi5oYXNoX2VudHJpZXMgKyBkYi5jZXJ0X2VudHJpZXMsCj4gICAgICAgICAgICAgICAgICBkYngu
aGFzaF9lbnRyaWVzICsgZGJ4LmNlcnRfZW50cmllcyk7Cj4gKyNlbmRpZgo+ICB9Cj4gIAo+ICAv
KiBGcmVlIGRiIGxpc3QgbWVtb3J5ICovCj4gQEAgLTE2MTEsMTAgKzE2MjEsMTIgQEAgR1JVQl9N
T0RfSU5JVCAoYXBwZW5kZWRzaWcpCj4gICAgaWYgKGdydWJfaXNfbG9ja2Rvd24gKCkgPT0gR1JV
Ql9MT0NLRE9XTl9FTkFCTEVEKQo+ICAgICAgY2hlY2tfc2lncyA9IHRydWU7Cj4gIAo+ICsjaWYg
IWRlZmluZWQoR1JVQl9NQUNISU5FX0VNVSkKPiAgICAvKiBJZiBQS1Mga2V5c3RvcmUgaXMgYXZh
aWxhYmxlLCB1c2UgZHluYW1pYyBrZXkgbWFuYWdlbWVudC4gKi8KPiAgICBwa3Nfa2V5c3RvcmUg
PSBncnViX3Brc19nZXRfa2V5c3RvcmUgKCk7Cj4gICAgaWYgKHBrc19rZXlzdG9yZSAhPSBOVUxM
KQo+ICAgICAgYXBwZW5kX2tleV9tZ210ID0gdHJ1ZTsKPiArI2VuZGlmCj4gIAo+ICAgIC8qCj4g
ICAgICogVGhpcyBpcyBhcHBlbmRlZCBzaWduYXR1cmUgdmVyaWZpY2F0aW9uIGVudmlyb25tZW50
IHZhcmlhYmxlLiBJdCBpcwo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVl
MTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUv
cGxhdGZvcm1fa2V5c3RvcmUuaAo+IGluZGV4IDkzMWFkYTIyNC4uZWRiMzQyYWFlIDEwMDY0NAo+
IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmgK
PiArKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5o
Cj4gQEAgLTk2LDcgKzk2LDYgQEAgc3RydWN0IGdydWJfcGtzCj4gIH07Cj4gIHR5cGVkZWYgc3Ry
dWN0IGdydWJfcGtzIGdydWJfcGtzX3Q7Cj4gIAo+IC0jaWYgZGVmaW5lZChfX3Bvd2VycGNfXykK
PiAgLyogSW5pdGlhbGl6YXRpb24gb2YgdGhlIFBsYXRmb3JtIEtleXN0b3JlLiAqLwo+ICBleHRl
cm4gdm9pZAo+ICBncnViX3Brc19rZXlzdG9yZV9pbml0ICh2b2lkKTsKPiBAQCAtMTA4LDE2ICsx
MDcsNCBAQCBFWFBPUlRfRlVOQyAoZ3J1Yl9wa3NfZ2V0X2tleXN0b3JlKSAodm9pZCk7Cj4gIC8q
IEZyZWUgYWxsb2NhdGVkIG1lbW9yeS4gKi8KPiAgZXh0ZXJuIHZvaWQKPiAgRVhQT1JUX0ZVTkMg
KGdydWJfcGtzX2ZyZWVfZGF0YSkgKHZvaWQpOwo+IC0jZWxzZQo+IC1zdGF0aWMgaW5saW5lIGdy
dWJfcGtzX3QgKgo+IC1ncnViX3Brc19nZXRfa2V5c3RvcmUgKHZvaWQpCj4gLXsKPiAtICByZXR1
cm4gTlVMTDsKPiAtfQo+IC0KPiAtc3RhdGljIGlubGluZSB2b2lkCj4gLWdydWJfcGtzX2ZyZWVf
ZGF0YSAodm9pZCkKPiAtewo+IC19Cj4gLSNlbmRpZiAvKiBfX3Bvd2VycGNfXyAqLwo+ICAjZW5k
aWYKClRoaXMgZml4ZXMgdGhlIGlzc3VlIGZvciBtZS4KClRlc3RlZC1ieTogSm9obiBQYXVsIEFk
cmlhbiBHbGF1Yml0eiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4KClRoYW5rcywKQWRy
aWFuCgotLSAKIC4nJ2AuICBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6CjogOicgOiAgRGViaWFu
IERldmVsb3BlcgpgLiBgJyAgIFBoeXNpY2lzdAogIGAtICAgIEdQRzogNjJGRiA4QTc1IDg0RTAg
Mjk1NiA5NTQ2ICAwMDA2IDc0MjYgM0IzNyBGNUI1IEY5MTMKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
