Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34D84D3B999
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 14:56:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFwyx-00068q-BT; Tue, 26 Nov 2024 09:56:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tFwyv-00067H-KW
 for grub-devel@gnu.org; Tue, 26 Nov 2024 09:56:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tFwyt-0007ko-Vu
 for grub-devel@gnu.org; Tue, 26 Nov 2024 09:56:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46548 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2231884AbkKZOz4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Nov 2024 15:55:56 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Nov 2024 15:55:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, glin@suse.com, avnish@linux.ibm.com
Subject: Re: [PATCH v2 4/5] ieee1275/tcg2: Add TCG2 driver for ieee1275
 PowerPC firmware
Message-ID: <20241126145555.6fkbs65xvyblfqpw@tomti.i.net-space.pl>
References: <20241125224142.1531174-1-stefanb@linux.ibm.com>
 <20241125224142.1531174-5-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241125224142.1531174-5-stefanb@linux.ibm.com>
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

T24gTW9uLCBOb3YgMjUsIDIwMjQgYXQgMDU6NDE6NDFQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBGb2xsb3cgcmVjZW50IGV4dGVuc2lvbnMgb2YgRUZJIHN1cHBvcnQgcHJvdmlkaW5n
IGEgVENHMiBkcml2ZXIgd2l0aCBhCj4gcHVibGljIEFQSSBmb3IgZ2V0dGluZyB0aGUgbWF4aW11
bSBUUE0gY29tbWFuZCBzaXplIGFuZCBwYXNzaW5nIGEgVFBNCj4gY29tbWFuZCB0aHJvdWdoIHRv
IHRoZSBUUE0gMi4gSW1wbGVtZW50IHRoaXMgZnVuY3Rpb25hbGl0eSB1c2luZwo+IGllZWUxMjc1
IFBvd2VyUEMgZmlybXdhcmUgQVBJIGNhbGxzLiBDb252ZXJ0IHRoZSB0Y2cyIGRyaXZlciBjb2Rl
IG5vdwo+IHRvIGEgYnVpbHQtaW4gZHJpdmVyLgoKVGhlICJidWlsdC1pbiBkcml2ZXIiIHBocmFz
ZSBzaG91bGQgbm90IGJlIHVzZWQgaW4gdGhhdCBjb250ZXh0LgpJIGV4cGxhaW5lZCBpdCBpbiB0
aGUgcGF0Y2ggIzIuCgo+IFNpZ25lZC1vZmYtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGlu
dXguaWJtLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgfCAgIDMg
Ky0KPiAgZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgfCAxMDQgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKwo+ICAyIGZpbGVzIGNoYW5nZWQsIDEwNiBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUu
ZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gaW5kZXggYzVmZDc5NmQ0Li44ZWNl
ZGY5ODYgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gKysrIGIv
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gQEAgLTExNTUsNyArMTE1NSw2IEBAIG1vZHVs
ZSA9IHsKPiAgICBuYW1lID0gdHBtOwo+ICAgIGNvbW1vbiA9IGNvbW1hbmRzL3RwbS5jOwo+ICAg
IGllZWUxMjc1ID0gY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5jOwo+IC0gIGllZWUxMjc1ID0g
bGliL2llZWUxMjc1L3RjZzIuYzsKPiAgICBlbmFibGUgPSBwb3dlcnBjX2llZWUxMjc1Owo+ICB9
Owo+Cj4gQEAgLTI1NzYsOCArMjU3NSwxMCBAQCBtb2R1bGUgPSB7Cj4gICAgY29tbW9uID0gbGli
L3RzczIvdHNzMi5jOwo+ICAgIGVmaSA9IGxpYi9lZmkvdGNnMi5jOwo+ICAgIGVtdSA9IGxpYi90
c3MyL3RjZzJfZW11LmM7Cj4gKyAgcG93ZXJwY19pZWVlMTI3NSA9IGxpYi9pZWVlMTI3NS90Y2cy
LmM7Cj4gICAgZW5hYmxlID0gZWZpOwo+ICAgIGVuYWJsZSA9IGVtdTsKPiArICBlbmFibGUgPSBw
b3dlcnBjX2llZWUxMjc1Owo+ICAgIGNwcGZsYWdzID0gJy1JJChzcmNkaXIpL2xpYi90c3MyJzsK
PiAgfTsKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYyBiL2dy
dWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jCj4gaW5kZXggOGYyOWIzYzFlLi42M2VmMzRmY2Qg
MTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMKPiArKysgYi9ncnVi
LWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYwo+IEBAIC0yMyw2ICsyMyw4IEBACj4gICNpbmNsdWRl
IDxncnViL21tLmg+Cj4gICNpbmNsdWRlIDxncnViL21pc2MuaD4KPgo+ICsjaW5jbHVkZSA8dGNn
Mi5oPgo+ICsKPiAgZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QgZ3J1Yl9pZWVlMTI3NV90cG1faWhh
bmRsZSA9IElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsKPgo+ICBncnViX2Vycl90Cj4gQEAgLTUw
LDMgKzUyLDEwNSBAQCBncnViX2llZWUxMjc1X3RwbV9pbml0ICh2b2lkKQo+Cj4gICAgcmV0dXJu
IEdSVUJfRVJSX05PTkU7Cj4gIH0KPiArCj4gK2dydWJfZXJyX3QKPiArZ3J1Yl90Y2cyX2dldF9t
YXhfb3V0cHV0X3NpemUgKGdydWJfc2l6ZV90ICpzaXplKQo+ICt7Cj4gKyAgc3RydWN0IHRwbV9n
ZXRfbWF4aW11bV9jbWRfc2l6ZQo+ICsgIHsKPiArICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2Nv
bW1vbl9oZHIgY29tbW9uOwo+ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgbWV0aG9kOwo+ICsg
ICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgaWhhbmRsZTsKPiArICAgIGdydWJfaWVlZTEyNzVfY2Vs
bF90IGNhdGNoX3Jlc3VsdDsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHNpemU7Cj4gKyAg
fTsKPiArICBzdHJ1Y3QgdHBtX2dldF9tYXhpbXVtX2NtZF9zaXplIGFyZ3M7Cj4gKyAgc3RhdGlj
IGludCBlcnJvcl9kaXNwbGF5ZWQgPSAwOwoKQm9vbCBwbGVhc2UuLi4KCj4gKyAgZ3J1Yl9lcnJf
dCBlcnI7Cj4gKwo+ICsgIGVyciA9IGdydWJfaWVlZTEyNzVfdHBtX2luaXQgKCk7Cj4gKyAgaWYg
KGVyciAhPSBHUlVCX0VSUl9OT05FKQo+ICsgICAgICByZXR1cm4gZXJyOwo+ICsKPiArICBJTklU
X0lFRUUxMjc1X0NPTU1PTiAoJmFyZ3MuY29tbW9uLCAiY2FsbC1tZXRob2QiLCAyLCAyKTsKPiAr
ICBhcmdzLm1ldGhvZCA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgImdldC1tYXhpbXVtLWNtZC1z
aXplIjsKPiArICBhcmdzLmloYW5kbGUgPSBncnViX2llZWUxMjc1X3RwbV9paGFuZGxlOwo+ICsK
PiArICBpZiAoSUVFRTEyNzVfQ0FMTF9FTlRSWV9GTiAoJmFyZ3MpID09IC0xKQo+ICsgICAgcmV0
dXJuIEdSVUJfRVJSX0lOVkFMSURfQ09NTUFORDsKPiArCj4gKyAgLyoKPiArICAgKiBjYXRjaF9y
ZXN1bHQgaXMgc2V0IGlmIGZpcm13YXJlIGRvZXMgbm90IHN1cHBvcnQgZ2V0LW1heGltdW0tY21k
LXNpemUKPiArICAgKiByYyBpcyBHUlVCX0lFRUUxMjc1X0NFTExfRkFMU0UgKDApIG9uIGZhaWx1
cmUKPiArICAgKi8KPiArICBpZiAoYXJncy5jYXRjaF9yZXN1bHQpCj4gKyAgICB7Cj4gKyAgICAg
IGlmICghZXJyb3JfZGlzcGxheWVkKQo+ICsJewo+ICsJICBlcnJvcl9kaXNwbGF5ZWQrKzsKPiAr
CSAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsCj4gKwkJCSAgICAgImdl
dC1tYXhpbXVtLWNtZC1zaXplIGZhaWxlZDogRmlybXdhcmUgaXMgbGlrZWx5IHRvbyBvbGQuXG4i
KTsKPiArCX0KPiArICAgICAgcmV0dXJuIEdSVUJfRVJSX0lOVkFMSURfQ09NTUFORDsKPiArICAg
IH0KPiArCj4gKyAgKnNpemUgPSBhcmdzLnNpemU7Cj4gKwo+ICsgIHJldHVybiBHUlVCX0VSUl9O
T05FOwo+ICt9Cj4gKwo+ICtncnViX2Vycl90Cj4gK2dydWJfdGNnMl9zdWJtaXRfY29tbWFuZCAo
Z3J1Yl9zaXplX3QgaW5wdXRfc2l6ZSwKPiArCQkJICBncnViX3VpbnQ4X3QgKmlucHV0LAo+ICsJ
CQkgIGdydWJfc2l6ZV90IG91dHB1dF9zaXplLAo+ICsJCQkgIGdydWJfdWludDhfdCAqb3V0cHV0
KQo+ICt7Cj4gKyAgc3RydWN0IHRwbV9wYXNzX3Rocm91Z2hfdG9fdHBtCj4gKyAgewo+ICsgICAg
c3RydWN0IGdydWJfaWVlZTEyNzVfY29tbW9uX2hkciBjb21tb247Cj4gKyAgICBncnViX2llZWUx
Mjc1X2NlbGxfdCBtZXRob2Q7Cj4gKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBpaGFuZGxlOwo+
ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgYnVmX3NpemU7Cj4gKyAgICBncnViX2llZWUxMjc1
X2NlbGxfdCBidWZfYWRkcjsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGNhdGNoX3Jlc3Vs
dDsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJlc3Bfc2l6ZTsKPiArICB9Owo+ICsgIHN0
cnVjdCB0cG1fcGFzc190aHJvdWdoX3RvX3RwbSBhcmdzOwo+ICsgIHN0YXRpYyBpbnQgZXJyb3Jf
ZGlzcGxheWVkID0gMDsKCkRpdHRvLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
