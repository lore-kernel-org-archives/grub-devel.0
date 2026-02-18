Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89221E9A03E
	for <grub-devel@archiver.kernel.org>; Wed, 18 Feb 2026 10:28:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vsenG-00049b-82; Wed, 18 Feb 2026 05:28:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <linux_oss@crudebyte.com>)
 id 1vsenC-00049O-C1
 for grub-devel@gnu.org; Wed, 18 Feb 2026 05:28:26 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <linux_oss@crudebyte.com>)
 id 1vsenA-0007A8-Me
 for grub-devel@gnu.org; Wed, 18 Feb 2026 05:28:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Cc:
 Content-ID:Content-Description;
 bh=NYDQ6kpbJcyicUn5Vm3HrM69d3pp5//EvAQ+8zLs59c=; b=HiEiEqlqwmq5zfoAmZ03+Lwzag
 EvKRYVTz5QIshfjMzWI7pwOsiIFZ0x2qbJ7j7ai4GGcQ1ogOFggDONCU3tRPC/eg89NCLwHpOhYj2
 X/CF1H58vf5qdvPBW1snWsIiNrQvCrsACw53CXQ2inRJygELhZyem0B0cFxL+M/2Hx+sbJ3HqzPOE
 bRZ6Zs+60CJukkVMaK6EU5teSST5VN8ECp1gXt7vPq3fPEGEMC+E0nzAl4YOJ2QTx9zvImjQdwWyk
 NV6dPSYrhdi64htiDWDFAc3FbTieIO8azuCuKtBnZHxtpvIiYItdM+D0XU4+HF9jbgkJ9Dn9SCdxD
 i4V8R7EFWP9CC+qlKWDRZ0sVdrV84uGt94v75aG6v3+bsQ0dsCgpZyeJnWP7W3p6beDHMLvrPVm0b
 e19iQnxESfHBAEE/JtPLtZu8Qu/e096+N9y5bY4oJ0+6buy/5GU10NfdU7MGiWNgVag8+Ri7ziK9l
 lwPrltIYw1csCsY+AOF3JJ4Pl5WzCY2ilhJ+/i9bS42s+c5f55tt+9I/XjdbDOrQBf7ZjSElZIQMZ
 gCC0R/J3nkZBtAqYfLMZWPfaZM/dlceIFosgPOjg/wzhWH5v+8pVeHIr2cMpLSUiJvUkUfJ6h1pyz
 t9Dy+bHr1kE2+yIz8zkr/ZbJMQzSTYARnbZuoYf40=;
To: grub-devel@gnu.org
Subject: Re: [PATCH] zfs: fix root dataset detection on encrypted pools
Date: Wed, 18 Feb 2026 11:28:18 +0100
Message-ID: <5049910.GXAFRqVoOG@weasel>
In-Reply-To: <E1vpWhC-001CMr-4m@kylie.crudebyte.com>
References: <E1vpWhC-001CMr-4m@kylie.crudebyte.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=linux_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
From: Christian Schoenebeck via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uZGF5LCA5IEZlYnJ1YXJ5IDIwMjYgMTk6NTY6MDAgQ0VUIENocmlzdGlhbiBTY2hvZW5l
YmVjayB3cm90ZToKPiBncnViLXByb2JlIGZhaWxzIG9uIGVuY3J5cHRlZCB6ZnMgcG9vbHMsIGNh
dXNpbmcgJHJwb29sIHZhcmlhYmxlCj4gdG8gYmUgZW1wdHkuIFRoZXJlZm9yZSBjaGVjayB2YXJp
YWJsZXMgJHJwb29sIGFuZCAkYm9vdGZzIHRvCj4gYmUgYm90aCBub24tZW1wdHkgc3RyaW5ncyBi
ZWZvcmUgYXNzZW1ibGluZyBMSU5VWF9ST09UX0RFVklDRS4KPiAKPiBJZiBvbmUgb2YgdGhlIHR3
byB2YXJpYWJsZXMgaXMgZW1wdHksIHVzZSAiemZzIGxpc3QiIGFzIGZhbGxiYWNrCj4gZm9yIGRl
dGVjdGluZyB0aGUgemZzIHJvb3QgZGF0YXNldCBpbnN0ZWFkLgo+IAo+IFNpZ25lZC1vZmYtYnk6
IENocmlzdGlhbiBTY2hvZW5lYmVjayA8bGludXhfb3NzQGNydWRlYnl0ZS5jb20+Cj4gLS0tCj4g
IHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIHwgOCArKysrKysrLQo+ICAxIGZpbGUgY2hhbmdlZCwg
NyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpQaW5nLCBhbnlvbmU/CgovQ2hyaXN0aWFu
Cgo+IGRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8xMF9saW51eC5pbiBiL3V0aWwvZ3J1Yi5kLzEw
X2xpbnV4LmluCj4gaW5kZXggMDc2NDljZDNiLi5hY2JkMmFiNjQgMTAwNjQ0Cj4gLS0tIGEvdXRp
bC9ncnViLmQvMTBfbGludXguaW4KPiArKysgYi91dGlsL2dydWIuZC8xMF9saW51eC5pbgo+IEBA
IC03NSw3ICs3NSwxMyBAQCBjYXNlIHgiJEdSVUJfRlMiIGluCj4gICAgICB4emZzKQo+ICAgICAg
ICAgcnBvb2w9YCR7Z3J1Yl9wcm9iZX0gLS1kZXZpY2UgJHtHUlVCX0RFVklDRX0gLS10YXJnZXQ9
ZnNfbGFiZWwgMj4vZGV2L251bGwgfHwgemRiIC1sICR7R1JVQl9ERVZJQ0V9IHwgYXdrIC1GIFwn
ICcvIG5hbWUvIHsgcHJpbnQgJDIgfSdgCj4gICAgICAgICBib290ZnM9ImBtYWtlX3N5c3RlbV9w
YXRoX3JlbGF0aXZlX3RvX2l0c19yb290IC8gfCBzZWQgLWUgInMsQCQsLCJgIgo+IC0gICAgICAg
TElOVVhfUk9PVF9ERVZJQ0U9IlpGUz0ke3Jwb29sfSR7Ym9vdGZzJS99Igo+ICsgICAgICAgIyBn
cnViLXByb2JlIGZhaWxzIG9uIGVuY3J5cHRlZCB6ZnMgcG9vbHMsIHVzZSB6ZnMgbGlzdCBhcyBm
YWxsYmFjawo+ICsgICAgICAgaWYgWyAtbiAiJHJwb29sIiBdICYmIFsgLW4gIiRib290ZnMiIF07
IHRoZW4KPiArICAgICAgICAgICBMSU5VWF9ST09UX0RFVklDRT0iWkZTPSR7cnBvb2x9JHtib290
ZnMlL30iCj4gKyAgICAgICBlbHNlCj4gKyAgICAgICAgICAgcm9vdF9kYXRhc2V0PWB6ZnMgbGlz
dCAtSG8gbW91bnRwb2ludCxuYW1lIHwgZ3JlcCAnXi9bWzpzcGFjZTpdXScgfCB0YWlsIC1uMSB8
IGN1dCAtZiAyIDI+L2Rldi9udWxsIHx8IHRydWVgCj4gKyAgICAgICAgICAgTElOVVhfUk9PVF9E
RVZJQ0U9IlpGUz0ke3Jvb3RfZGF0YXNldH0iCj4gKyAgICAgICBmaQo+ICAgICAgICAgOzsKPiAg
ZXNhYwo+ICAKPiAtLSAKPiAyLjQ3LjMKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
