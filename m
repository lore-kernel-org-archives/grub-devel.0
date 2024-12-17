Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29BD1E7717F
	for <grub-devel@archiver.kernel.org>; Tue, 17 Dec 2024 01:21:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNMGk-0001dI-G5; Mon, 16 Dec 2024 20:21:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lrh2000@pku.edu.cn>)
 id 1tNMGX-0001cp-T3
 for grub-devel@gnu.org; Mon, 16 Dec 2024 20:20:51 -0500
Received: from mx16.pku.edu.cn ([162.105.129.179] helo=pku.edu.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <lrh2000@pku.edu.cn>) id 1tNMGU-0006kV-5u
 for grub-devel@gnu.org; Mon, 16 Dec 2024 20:20:48 -0500
Received: from pku.edu.cn (unknown [10.7.155.121])
 by mtasvr (Coremail) with SMTP id _____7DwdzHi0WBn1XgPAA--.9252S3;
 Tue, 17 Dec 2024 09:20:35 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
 Message-ID:References:MIME-Version:Content-Type:
 Content-Disposition:In-Reply-To; bh=6uc+SzUXmZs+lJEz9REht1F7qNCs
 INXMsfaDoVKyN0Y=; b=kaAOhIqdXGfSCufrfpsxxwgUAjSA1dfIr/0yu5CP2ro+
 q0iAFwGql9JQfJbbuWoBwekZ41QaRCVaqMeN6aRvfq4WTZ1PZV73loVz2TYjHoGM
 Jzaew6X0yEFeeGLloGWPL4z1LrBShutjqmEe91WG5cfEh81e4dMjICVS/KKkeeA=
Received: from localhost (unknown [10.7.155.121])
 by front02 (Coremail) with SMTP id 54FpogC30qjX0WBnDhI+AA--.33163S2;
 Tue, 17 Dec 2024 09:20:32 +0800 (CST)
Date: Tue, 17 Dec 2024 09:20:22 +0800
From: Ruihan Li <lrh2000@pku.edu.cn>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Mate Kukri <mate.kukri@canonical.com>, 
 Vladimir Serbinenko <phcoder@gmail.com>, Ruihan Li <lrh2000@pku.edu.cn>
Subject: Re: [PATCH] Reset grub_mm_add_region_fn after exiting EFI services
Message-ID: <s2v42rs6nfyk5rpv5irajgngfxjosixrimjmoubisqvu3a4skl@3p3zusnzd3bb>
References: <20241216042708.749547-2-lrh2000@pku.edu.cn>
 <Z2BQ3HmBLVtqGPXo@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <Z2BQ3HmBLVtqGPXo@tomti.i.net-space.pl>
X-CM-TRANSID: 54FpogC30qjX0WBnDhI+AA--.33163S2
X-CM-SenderInfo: yssqiiarrvmko6sn3hxhgxhubq/1tbiAgENBWdfE4kZ0QABsg
X-CM-DELIVERINFO: =?B?AoAssKaAH6dYjNjDbLdWX9VB7ttaQFyXTaecYZzOeDisy/krtsX5TsLkpeAzENeCPc
 0+BEJBtd8zlDItI6NJdoFBKXOhNVVdXFJ5lD9mACOjeE2rBPH3qXj7+65Wg98VI5dT90m8
 WnY5ISULX4pGC6SbYqRiJX2BgQHo78r5WhaI4D79yzbKctZFLIeIKbwhixu4LA==
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
 ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
 nUUI43ZEXa7xR_UUUUUUUUU==
Received-SPF: pass client-ip=162.105.129.179; envelope-from=lrh2000@pku.edu.cn;
 helo=pku.edu.cn
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-1.13, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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

T24gTW9uLCBEZWMgMTYsIDIwMjQgYXQgMDU6MTA6MDRQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
PgoKVGhhbmtzIGZvciB5b3VyIHJldmlldyEKCj4gSG93ZXZlciwgc2hvdWxkIG5vdCB3ZSBnbyBm
dXJ0aGVyIGFuZCBleHRlbmQgdGhlIGhlYXAgd2l0aCBhZGRpdGlvbmFsCj4gbWVtb3J5IGJlZm9y
ZSBFQlM/IDEgTWlCPwoKWWVhaCwgSSB0aGluayBpdCdzIGEgZ29vZCBpZGVhLiBJJ20gbm90IHN1
cmUgaG93IG11Y2ggbWVtb3J5IHdlIHNob3VsZApyZXNlcnZlLCBzbyBJJ2xsIHVzZSB5b3VyIDFN
aUIgc3VnZ2VzdGlvbiBiZWxvdy4KCkkgY2FuIHNlbmQgYSB2MiBwYXRjaCB3aXRoIHRoZSBmb2xs
b3dpbmcgY2hhbmdlcy4gU2luY2UgdGhpcyBpbnZvbHZlcyBhCmxhcmdlciBhbW91bnQgb2YgY29k
ZSBjaGFuZ2VzIChjb21wYXJlZCB0byBteSBvcmlnaW5hbCBwYXRjaCksIG1heWJlIHlvdQpjb3Vs
ZCB0YWtlIGEgbG9vayB0byBzZWUgaWYgSSBpbXBsZW1lbnRlZCB5b3VyIHN1Z2dlc3Rpb25zIGNv
cnJlY3RseQpmaXJzdCAoc28gSSBjYW4ga2VlcCB0aGUgUmV2aWV3ZWQtYnkgdGFnKT8gVGhhbmtz
IQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9tbS5jIGIvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL21tLmMKaW5kZXggYmM5N2VjZDQ3Li42ZmZkZGYzYzkgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9rZXJuL2VmaS9tbS5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCkBAIC00MSw2ICs0
MSw5IEBACiAvKiBUaGUgZGVmYXVsdCBoZWFwIHNpemUgZm9yIEdSVUIgaXRzZWxmIGluIGJ5dGVz
LiAgKi8KICNkZWZpbmUgREVGQVVMVF9IRUFQX1NJWkUJMHgyMDAwMDAwCiAKKy8qIFRoZSBoZWFw
IHNpemUgcmVzZXJ2ZWQgd2hlbiBleGl0aW5nIEVGSSBzZXJ2aWNlcyBpbiBieXRlcy4gKi8KKyNk
ZWZpbmUgRUJTX0hFQVBfU0laRQkJMHgxMDAwMDAKKwogc3RhdGljIHZvaWQgKmZpbmlzaF9tbWFw
X2J1ZiA9IDA7CiBzdGF0aWMgZ3J1Yl9lZmlfdWludG5fdCBmaW5pc2hfbW1hcF9zaXplID0gMDsK
IHN0YXRpYyBncnViX2VmaV91aW50bl90IGZpbmlzaF9rZXkgPSAwOwpAQCAtMjMxLDYgKzIzNCw5
IEBAIHN0b3BfYnJvYWRjb20gKHZvaWQpCiAKICNlbmRpZgogCitzdGF0aWMgZ3J1Yl9lcnJfdAor
Z3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnMgKGdydWJfc2l6ZV90IHJlcXVpcmVkX2J5dGVzLCB1bnNp
Z25lZCBpbnQgZmxhZ3MpOworCiBncnViX2Vycl90CiBncnViX2VmaV9maW5pc2hfYm9vdF9zZXJ2
aWNlcyAoZ3J1Yl9lZmlfdWludG5fdCAqb3V0YnVmX3NpemUsIHZvaWQgKm91dGJ1ZiwKIAkJCSAg
ICAgICBncnViX2VmaV91aW50bl90ICptYXBfa2V5LApAQCAtMjQ4LDI0ICsyNTQsNDEgQEAgZ3J1
Yl9lZmlfZmluaXNoX2Jvb3Rfc2VydmljZXMgKGdydWJfZWZpX3VpbnRuX3QgKm91dGJ1Zl9zaXpl
LCB2b2lkICpvdXRidWYsCiAJCQkgICBhcHBsZSwgc2l6ZW9mIChhcHBsZSkpID09IDApOwogI2Vu
ZGlmCiAKKyAgLyoKKyAgICogV2UgY2FuIG5vIGxvbmdlciByZXF1ZXN0IG5ldyBtZW1vcnkgZnJv
bSBFRkkgU2VydmljZXMuCisgICAqIFNvIHdlIHJlc2VydmUgc29tZSBtZW1vcnkgaW4gYWR2YW5j
ZS4KKyAgICovCisgIGdydWJfZWZpX21tX2FkZF9yZWdpb25zIChFQlNfSEVBUF9TSVpFLCBHUlVC
X01NX0FERF9SRUdJT05fTk9ORSk7CisgIGdydWJfbW1fYWRkX3JlZ2lvbl9mbiA9IE5VTEw7CisK
ICAgd2hpbGUgKDEpCiAgICAgewogICAgICAgaWYgKGdydWJfZWZpX2dldF9tZW1vcnlfbWFwICgm
ZmluaXNoX21tYXBfc2l6ZSwgZmluaXNoX21tYXBfYnVmLCAmZmluaXNoX2tleSwKIAkJCQkgICAm
ZmluaXNoX2Rlc2Nfc2l6ZSwgJmZpbmlzaF9kZXNjX3ZlcnNpb24pIDwgMCkKLQlyZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfSU8sICJjb3VsZG4ndCByZXRyaWV2ZSBtZW1vcnkgbWFwIik7CisJ
eworCSAgZ3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0gZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnM7CisJ
ICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfSU8sICJjb3VsZG4ndCByZXRyaWV2ZSBtZW1v
cnkgbWFwIik7CisJfQogCiAgICAgICBpZiAob3V0YnVmICYmICpvdXRidWZfc2l6ZSA8IGZpbmlz
aF9tbWFwX3NpemUpCi0JcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLCAibWVtb3J5IG1h
cCBidWZmZXIgaXMgdG9vIHNtYWxsIik7CisJeworCSAgZ3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0g
Z3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnM7CisJICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
SU8sICJtZW1vcnkgbWFwIGJ1ZmZlciBpcyB0b28gc21hbGwiKTsKKwl9CiAKICAgICAgIGZpbmlz
aF9tbWFwX2J1ZiA9IGdydWJfbWFsbG9jIChmaW5pc2hfbW1hcF9zaXplKTsKICAgICAgIGlmICgh
ZmluaXNoX21tYXBfYnVmKQotCXJldHVybiBncnViX2Vycm5vOworCXsKKwkgIGdydWJfbW1fYWRk
X3JlZ2lvbl9mbiA9IGdydWJfZWZpX21tX2FkZF9yZWdpb25zOworCSAgcmV0dXJuIGdydWJfZXJy
bm87CisJfQogCiAgICAgICBpZiAoZ3J1Yl9lZmlfZ2V0X21lbW9yeV9tYXAgKCZmaW5pc2hfbW1h
cF9zaXplLCBmaW5pc2hfbW1hcF9idWYsICZmaW5pc2hfa2V5LAogCQkJCSAgICZmaW5pc2hfZGVz
Y19zaXplLCAmZmluaXNoX2Rlc2NfdmVyc2lvbikgPD0gMCkKIAl7CiAJICBncnViX2ZyZWUgKGZp
bmlzaF9tbWFwX2J1Zik7CiAJICBmaW5pc2hfbW1hcF9idWYgPSBOVUxMOworCSAgZ3J1Yl9tbV9h
ZGRfcmVnaW9uX2ZuID0gZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnM7CiAJICByZXR1cm4gZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfSU8sICJjb3VsZG4ndCByZXRyaWV2ZSBtZW1vcnkgbWFwIik7CiAJfQog
CkBAIC0yNzgsNiArMzAxLDcgQEAgZ3J1Yl9lZmlfZmluaXNoX2Jvb3Rfc2VydmljZXMgKGdydWJf
ZWZpX3VpbnRuX3QgKm91dGJ1Zl9zaXplLCB2b2lkICpvdXRidWYsCiAJewogCSAgZ3J1Yl9mcmVl
IChmaW5pc2hfbW1hcF9idWYpOwogCSAgZmluaXNoX21tYXBfYnVmID0gTlVMTDsKKwkgIGdydWJf
bW1fYWRkX3JlZ2lvbl9mbiA9IGdydWJfZWZpX21tX2FkZF9yZWdpb25zOwogCSAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0lPLCAiY291bGRuJ3QgdGVybWluYXRlIEVGSSBzZXJ2aWNlcyIp
OwogCX0KIApUaGFua3MsClJ1aWhhbiBMaQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
