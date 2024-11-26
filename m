Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 936CCD3B996
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 14:45:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFwoI-0003Uz-R8; Tue, 26 Nov 2024 09:45:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tFwoG-0003TZ-Vz
 for grub-devel@gnu.org; Tue, 26 Nov 2024 09:45:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tFwoF-00060O-Cz
 for grub-devel@gnu.org; Tue, 26 Nov 2024 09:45:00 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46530 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2252198AbkKZOo5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Nov 2024 15:44:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Nov 2024 15:44:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, glin@suse.com, avnish@linux.ibm.com
Subject: Re: [PATCH v2 3/5] ieee1275/tcg2: Refactor grub_ieee1275_tpm_init
Message-ID: <20241126144455.hajghpmveqladhtb@tomti.i.net-space.pl>
References: <20241125224142.1531174-1-stefanb@linux.ibm.com>
 <20241125224142.1531174-4-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241125224142.1531174-4-stefanb@linux.ibm.com>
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

T24gTW9uLCBOb3YgMjUsIDIwMjQgYXQgMDU6NDE6NDBQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBNb3ZlIHRwbV9nZXRfdHBtX3ZlcnNpb24gaW50byBncnViX2llZWUxMjc1X3RwbV9p
bml0IGFuZCBpbnZhbGlkYXRlCgpzL3RwbV9nZXRfdHBtX3ZlcnNpb24vdHBtX2dldF90cG1fdmVy
c2lvbigpLwpzL2dydWJfaWVlZTEyNzVfdHBtX2luaXQvZ3J1Yl9pZWVlMTI3NV90cG1faW5pdCgp
LwoKPiBncnViX2llZWUxMjc1X3RwbV9paGFuZGxlIGluIGNhc2Ugbm8gVFBNIDIgY291bGQgYmUg
ZGV0ZWN0ZWQuIFRyeSB0aGUKPiBpbml0aWFsaXphdGlvbiBvbmx5IG9uY2UuIFVzZSB0aGUgZ3J1
Yl9pZWVlMTI3NV90cG1faWhhbmRsZSBhcwoKQ291bGQgeW91IGV4cGxhaW4gd2h5IHlvdSBjaGFu
Z2UgbG9naWMgaGVyZT8gSSBhbSBub3QgYWdhaW5zdCB0aGF0IGJ1dApJIHRoaW5rIGl0IHNob3Vs
ZCBiZSBjbGFyaWZpZWQgd2h5Li4uCgo+IGluZGljYXRvciBmb3IgYW4gYXZhaWxhYmxlIFRQTSBp
bnN0ZWFkIG9mIGdydWJfaWVlZTEyNzVfdHBtX3ZlcnNpb24sCj4gd2hpY2ggY2FuIG5vdyBiZSBy
ZW1vdmVkLgo+Cj4gU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5p
Ym0uY29tPgo+IC0tLQo+ICBncnViLWNvcmUvY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5jIHwg
IDIgKy0KPiAgZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgICAgICAgICB8IDQzICsrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0tLQo+ICBpbmNsdWRlL2dydWIvaWVlZTEyNzUvdHBtLmggICAg
ICAgICAgIHwgIDEgLQo+ICAzIGZpbGVzIGNoYW5nZWQsIDE4IGluc2VydGlvbnMoKyksIDI4IGRl
bGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9p
Ym12dHBtLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5jCj4gaW5kZXgg
Mjg0NjczMjE3Li4xNjU1MmIxMzYgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2ll
ZWUxMjc1L2libXZ0cG0uYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12
dHBtLmMKPiBAQCAtMTAwLDcgKzEwMCw3IEBAIGdydWJfdHBtX21lYXN1cmUgKHVuc2lnbmVkIGNo
YXIgKmJ1ZiwgZ3J1Yl9zaXplX3Qgc2l6ZSwgZ3J1Yl91aW50OF90IHBjciwKPiAgICBncnViX2Rw
cmludGYgKCJ0cG0iLCAibG9nX2V2ZW50LCBwY3IgPSAlZCwgc2l6ZSA9IDB4JSIgUFJJeEdSVUJf
U0laRSAiLCAlc1xuIiwKPiAgCQlwY3IsIHNpemUsIGRlc2NyaXB0aW9uKTsKPgo+IC0gIGlmIChn
cnViX2llZWUxMjc1X3RwbV92ZXJzaW9uID09IDIpCj4gKyAgaWYgKGdydWJfaWVlZTEyNzVfdHBt
X2loYW5kbGUgIT0gSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEKQo+ICAgICAgcmV0dXJuIHRwbTJf
bG9nX2V2ZW50IChidWYsIHNpemUsIHBjciwgZGVzY3JpcHRpb24pOwo+Cj4gICAgcmV0dXJuIEdS
VUJfRVJSX05PTkU7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5j
IGIvZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMKPiBpbmRleCA4YzQzMDZhZTguLjhmMjli
M2MxZSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYwo+ICsrKyBi
L2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jCj4gQEAgLTIzLDM5ICsyMywzMCBAQAo+ICAj
aW5jbHVkZSA8Z3J1Yi9tbS5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+Cj4KPiAtZ3J1Yl9p
ZWVlMTI3NV9paGFuZGxlX3QgZ3J1Yl9pZWVlMTI3NV90cG1faWhhbmRsZTsKPiAtZ3J1Yl91aW50
OF90IGdydWJfaWVlZTEyNzVfdHBtX3ZlcnNpb247Cj4gLQo+IC1zdGF0aWMgdm9pZAo+IC10cG1f
Z2V0X3RwbV92ZXJzaW9uICh2b2lkKQo+IC17Cj4gLSAgZ3J1Yl9pZWVlMTI3NV9waGFuZGxlX3Qg
dnRwbTsKPiAtICBjaGFyIGJ1ZmZlclsyMF07Cj4gLQo+IC0gIGlmICghZ3J1Yl9pZWVlMTI3NV9m
aW5kZGV2aWNlICgiL3ZkZXZpY2UvdnRwbSIsICZ2dHBtKSAmJgo+IC0gICAgICAhZ3J1Yl9pZWVl
MTI3NV9nZXRfcHJvcGVydHkgKHZ0cG0sICJjb21wYXRpYmxlIiwgYnVmZmVyLAo+IC0gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mIChidWZmZXIpLCBOVUxMKSAmJgo+IC0g
ICAgICAhZ3J1Yl9zdHJjbXAgKGJ1ZmZlciwgIklCTSx2dHBtMjAiKSkKPiAtICAgIGdydWJfaWVl
ZTEyNzVfdHBtX3ZlcnNpb24gPSAyOwo+IC19Cj4gK2dydWJfaWVlZTEyNzVfaWhhbmRsZV90IGdy
dWJfaWVlZTEyNzVfdHBtX2loYW5kbGUgPSBJRUVFMTI3NV9JSEFORExFX0lOVkFMSUQ7Cj4KPiAg
Z3J1Yl9lcnJfdAo+ICBncnViX2llZWUxMjc1X3RwbV9pbml0ICh2b2lkKQo+ICB7Cj4gLSAgc3Rh
dGljIGludCBpbml0X3N1Y2Nlc3MgPSAwOwo+ICsgIGdydWJfaWVlZTEyNzVfcGhhbmRsZV90IHZ0
cG07Cj4gKyAgc3RhdGljIGludCBpbml0X3RyaWVkID0gMDsKCldlIGhhdmUgYSBib29sIGluIHRo
ZSBHUlVCLiBQbGVhc2UgdXNlIGl0Li4uCgo+ICsgIGNoYXIgYnVmZmVyWzIwXTsKPgo+IC0gIGlm
ICghaW5pdF9zdWNjZXNzKQo+ICsgIGlmICghaW5pdF90cmllZCkKPiAgICAgIHsKPiAtICAgICAg
aWYgKGdydWJfaWVlZTEyNzVfb3BlbiAoIi92ZGV2aWNlL3Z0cG0iLCAmZ3J1Yl9pZWVlMTI3NV90
cG1faWhhbmRsZSkgPCAwKQo+IC0Jewo+IC0JICBncnViX2llZWUxMjc1X3RwbV9paGFuZGxlID0g
SUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEOwo+IC0JICByZXR1cm4gR1JVQl9FUlJfVU5LTk9XTl9E
RVZJQ0U7Cj4gLQl9Cj4gLQo+IC0gICAgICBpbml0X3N1Y2Nlc3MgPSAxOwo+IC0KPiAtICAgICAg
dHBtX2dldF90cG1fdmVyc2lvbiAoKTsKPiArICAgICAgaW5pdF90cmllZCA9IDE7Cj4gKwo+ICsg
ICAgICBpZiAoZ3J1Yl9pZWVlMTI3NV9vcGVuICgiL3ZkZXZpY2UvdnRwbSIsCj4gKwkJCSAgICAg
ICZncnViX2llZWUxMjc1X3RwbV9paGFuZGxlKSA8IDAgfHwKCllvdSBkbyBub3QgbmVlZCB3cmFw
IHRoaXMgbGluZS4uLgoKPiArCSAgZ3J1Yl9pZWVlMTI3NV9maW5kZGV2aWNlICgiL3ZkZXZpY2Uv
dnRwbSIsICZ2dHBtKSB8fAo+ICsJICBncnViX2llZWUxMjc1X2dldF9wcm9wZXJ0eSAodnRwbSwg
ImNvbXBhdGlibGUiLCBidWZmZXIsCj4gKwkJCQkgICAgICBzaXplb2YgKGJ1ZmZlciksIE5VTEwp
IHx8CgpTYW1lIGhlcmUuLi4KCj4gKwkgIGdydWJfc3RyY21wIChidWZmZXIsICJJQk0sdnRwbTIw
IikpCgpTaG91bGQgbm90IHlvdSBjYWxsIGdydWJfaWVlZTEyNzVfY2xvc2UoKSBiZWZvcmUgaW52
YWxpZGF0aW5nCmdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGU/Cgo+ICsJZ3J1Yl9pZWVlMTI3NV90
cG1faWhhbmRsZSA9IElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsKPiAgICAgIH0KPgo+ICsgIGlm
IChncnViX2llZWUxMjc1X3RwbV9paGFuZGxlID09IElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRCkK
PiArICAgIHJldHVybiBHUlVCX0VSUl9VTktOT1dOX0RFVklDRTsKPiArCj4gICAgcmV0dXJuIEdS
VUJfRVJSX05PTkU7Cj4gIH0KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
