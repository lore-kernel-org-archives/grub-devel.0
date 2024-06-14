Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5DDA6C27C77
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 17:04:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIAL0-0004Tu-KD; Fri, 14 Jun 2024 13:03:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIAKy-0004Rh-NK
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:03:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIAKx-0001WM-0g
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:03:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37576 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2230904AbkFNRDg (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2024 19:03:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2024 19:03:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] zfs: Support zstd compression
Message-ID: <20240614170335.6q37qhm44lnygtfw@tomti.i.net-space.pl>
References: <20240516194226.5091-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240516194226.5091-1-phcoder@gmail.com>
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

T24gVGh1LCBNYXkgMTYsIDIwMjQgYXQgMTA6NDI6MjVQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIHwgIDEgKwo+
ICBncnViLWNvcmUvZnMvemZzL3pmcy5jICAgICAgfCAzMiArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKwo+ICBpbmNsdWRlL2dydWIvemZzL3ppby5oICAgICAgfCAgMSArCj4gIDMgZmls
ZXMgY2hhbmdlZCwgMzQgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9N
YWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+IGluZGV4IDhl
MWIxZDlmMy4uMmJhNDk2MmQ1IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgo+ICsrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+IEBAIC0xNTk2LDYgKzE1
OTYsNyBAQCBtb2R1bGUgPSB7Cj4gICAgY29tbW9uID0gZnMvemZzL3pmc19sejQuYzsKPiAgICBj
b21tb24gPSBmcy96ZnMvemZzX3NoYTI1Ni5jOwo+ICAgIGNvbW1vbiA9IGZzL3pmcy96ZnNfZmxl
dGNoZXIuYzsKPiArICBjcHBmbGFncyA9ICctSSQoc3JjZGlyKS9saWIvcG9zaXhfd3JhcCAtSSQo
c3JjZGlyKS9saWIvenN0ZCc7Cj4gIH07Cj4KPiAgbW9kdWxlID0gewo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZnMvemZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwo+IGluZGV4IGI1
NDUzZTAwNi4uYjg0NDFmYWVmIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzLmMK
PiArKysgYi9ncnViLWNvcmUvZnMvemZzL3pmcy5jCj4gQEAgLTU3LDYgKzU3LDggQEAKPiAgI2lu
Y2x1ZGUgPGdydWIvaTE4bi5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgo+Cj4gKyNp
bmNsdWRlIDx6c3RkLmg+Cj4gKwo+ICBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Cj4KPiAg
I2RlZmluZQlaUE9PTF9QUk9QX0JPT1RGUwkJImJvb3RmcyIKPiBAQCAtMjkxLDYgKzI5Myw3IEBA
IHN0YXRpYyBjb25zdCBjaGFyICpzcGFfZmVhdHVyZV9uYW1lc1tdID0gewo+ICAgICJjb20uZGVs
cGhpeDplbWJlZGRlZF9kYXRhIiwKPiAgICAiY29tLmRlbHBoaXg6ZXh0ZW5zaWJsZV9kYXRhc2V0
IiwKPiAgICAib3JnLm9wZW4temZzOmxhcmdlX2Jsb2NrcyIsCj4gKyAgIm9yZy5mcmVlYnNkOnpz
dGRfY29tcHJlc3MiLAo+ICAgIE5VTEwKPiAgfTsKPgo+IEBAIC0zMTIsNiArMzE1LDM0IEBAIHps
aWJfZGVjb21wcmVzcyAodm9pZCAqcywgdm9pZCAqZCwKPiAgICByZXR1cm4gZ3J1Yl9lcnJubzsK
PiAgfQo+Cj4gK3N0YXRpYyBncnViX2Vycl90Cj4gK3pzdGRfZGVjb21wcmVzcyAodm9pZCAqaWJ1
Ziwgdm9pZCAqb2J1ZiwgZ3J1Yl9zaXplX3QgaXNpemUsCj4gKwkJIGdydWJfc2l6ZV90IG9zaXpl
KQo+ICt7Cj4gKyAgZ3J1Yl9zaXplX3QgenN0ZF9yZXQ7Cj4gKyAgZ3J1Yl91aW50OF90ICpieXRl
X2J1ZiA9IChncnViX3VpbnQ4X3QgKikgaWJ1ZjsKPiArCj4gKyAgaWYgKGlzaXplIDwgOCkKPiAr
ICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9DT01QUkVTU0VEX0RBVEEsICJ6
c3RkIGRhdGEgdG9vIHNob3J0Iik7Cj4gKwo+ICsgIGdydWJfdWludDMyX3QgY19sZW4gPSBncnVi
X2JlX3RvX2NwdTMyKGdydWJfZ2V0X3VuYWxpZ25lZDMyKGJ5dGVfYnVmKSk7CgpNYXkgSSBhc2sg
eW91IHRvIGRlZmluZSBjX2xlbiBhdCB0aGUgYmVnaW5uaW5nIG9mIHRoZSBmdW5jdGlvbj8KQW5k
IHBsZWFzZSBmaXggY29kaW5nIHN0eWxlIGZvciBmdW5jdGlvbiBjYWxscy4KCj4gKyAgaWYgKGNf
bGVuID4gaXNpemUgLSA4KQo+ICsgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0NPTVBSRVNTRURfREFUQSwgInpzdGQgZGF0YSBhbm5vdW5jZWQgc2l6ZSBvdmVyZmxvdyIpOwo+
ICsKPiArICAvKiBGaXggbWFnaWMgbnVtYmVyLiAgKi8KCkkgdGhpbmsgdGhlIGZpeCBzaG91bGQg
YmUgZXhwbGFpbmVkIHdoeSBpdCBpcyBuZWVkZWQuCgo+ICsgIGJ5dGVfYnVmWzRdID0gMHgyODsK
PiArICBieXRlX2J1Zls1XSA9IDB4YjU7Cj4gKyAgYnl0ZV9idWZbNl0gPSAweDJmOwo+ICsgIGJ5
dGVfYnVmWzddID0gMHhmZDsKPiArICB6c3RkX3JldCA9IFpTVERfZGVjb21wcmVzcyAob2J1Ziwg
b3NpemUsIGJ5dGVfYnVmICsgNCwgY19sZW4gKyA0KTsKPiArCj4gKyAgaWYgKFpTVERfaXNFcnJv
ciAoenN0ZF9yZXQpKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9DT01Q
UkVTU0VEX0RBVEEsICJ6c3RkIGRhdGEgY29ycnVwdGVkIChlcnJvciAlZCkiLCAoaW50KSB6c3Rk
X3JldCk7Cj4gKwo+ICsgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+ICt9CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
