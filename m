Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F5DFCE7B09
	for <grub-devel@archiver.kernel.org>; Thu, 28 Sep 2023 08:05:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlm1T-0002Zy-Ce; Thu, 28 Sep 2023 04:05:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlm1P-0002Zh-Ak
 for grub-devel@gnu.org; Thu, 28 Sep 2023 04:05:20 -0400
Received: from mout01.posteo.de ([185.67.36.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlm1M-0005xk-LQ
 for grub-devel@gnu.org; Thu, 28 Sep 2023 04:05:19 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout01.posteo.de (Postfix) with ESMTPS id 9D8B624002D
 for <grub-devel@gnu.org>; Thu, 28 Sep 2023 10:05:14 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695888314; bh=DuiCHKlPHrnXS/24u2Sw/fYovz7UsCnrNgvwJItuXp0=;
 h=From:Subject:To:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=FLLl7FDb7vpmNq6rZtGzHEzKvTqMbkY5TdU0m9fkmVAzxaMm28owVPOP5lTGrT1/3
 8NCmsKS51SS/iXrA3yRoVr9glglGxpK0P8snilEj14ME2LeF21OG1YbZJYIA03189P
 PaTF7zFF0I/aqP5u0FGNWAXIS0I+LVeaj1dX93TvZH2xoGQ+kFYn67JCG22q+C9ZKn
 FenCuMfBkA0yt+qU8Ybi6bFB9Xi9eMi8EtzXJ2wSQBVWzvUNAbO5auhQCuQAHvBi96
 DMDfSRbSBgzvbLFukkmOC8KIrWtKUb2FmpKKp//DcPR6rVQPEGMsgpomSzpGmXUGix
 EqIYw4IMM7beA==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4Rx5cp17QRz9s35
 for <grub-devel@gnu.org>; Thu, 28 Sep 2023 10:05:14 +0200 (CEST)
From: darkpenguin <darkpenguin@posteo.de>
Subject: Re: [PATCH] Allow specifying the boot device by its label instead of
 UUID
To: grub-devel@gnu.org
References: <2dc8c8a0-c52a-4a1d-8112-a3a628df1df6@gmx.de>
 <20230927162523.664433-1-darkpenguin@posteo.de> <ZRUMO9mLyQLBYBNs@dj3ntoo>
Message-ID: <5a1599d6-514e-1fb4-d863-52d7a5681406@posteo.de>
Date: Thu, 28 Sep 2023 08:05:09 +0000
MIME-Version: 1.0
In-Reply-To: <ZRUMO9mLyQLBYBNs@dj3ntoo>
Received-SPF: pass client-ip=185.67.36.65; envelope-from=darkpenguin@posteo.de;
 helo=mout01.posteo.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gMjgvMDkvMjMgMDk6MTYsIE9za2FyaSBQaXJob25lbiB3cm90ZToKPiBJIGtub3cgeW91J3Jl
IGp1c3QgbGVhcm5pbmcsIHNvIGhlcmUncyBzb21lIG1vcmUgdGlwczoKPiAKPiBVcGRhdGVkIHBh
dGNoZXMgYXJlIGdlbmVyYWxseSBzZW50IGFzIGEgInZOIiB3aGVyZSBOIGlzIHRoZSByZXZpc2lv
biBvZgo+IHRoZSBzZXJpZXMuIGBnaXQgZm9ybWF0LXBhdGNoYCBjYW4gZG8gdGhpcyBuaWNlbHkg
d2l0aCB0aGUgYC12YCBhcmcuCj4gVGhpcyB3b3VsZCBtYWtlIHRoZSBzdWJqZWN0IGxpbmUgbG9v
ayBsaWtlICJbUEFUQ0ggdk5dIEFsbG93IHNwZWNpZnlpbmcKPiB0aGUgYm9vdCBkZXZpY2UgYnkg
aXRzIGxhYmVsIGluc3RlYWQgb2YgVVVJRCIuCj4gCj4gVXBkYXRlZCBwYXRjaGVzIGFyZSBhbHNv
IHR5cGljYWxseSBzZW50IGFzIGEgbmV3IHRocmVhZCBpbnN0ZWFkIG9mIGFzIGEKPiByZXBseSB0
byB0aGUgb2xkIG9uZS4gTWFrZXMgZm9yIGVhc2llciByZXZpZXcuCgpZZXMhIFRoYW5rcyEgSXQn
cyBub3QgZWFzeSB0byBmaWd1cmUgb3V0IHRoZSBwcm9wZXIgcHJvY2VkdXJlIGFuZApjb252ZW50
aW9ucyBiZWNhdXNlIHRoZXkgYXJlIG5vdCBpbiB0aGUgbWFudWFscy4gOikKCgo+IE9uIFdlZCwg
U2VwIDI3LCAyMDIzIGF0IDE2OjI1OjIzICswMDAwLCBkYXJrcGVuZ3VpbiB3cm90ZToKPj4gSGVy
ZSBpdCBpcywgYXMgYSBzaW5nbGUgcGF0Y2gsIGFuZCBpbiByZXBseSB0byB0aGUgY29ycmVzcG9u
ZGluZyB0aHJlYWQgdGhpcyB0aW1lIQo+Pgo+IAo+IFRoZSB3YXkgZ2l0IGhhbmRsZXMgcGF0Y2hl
cywgYXBwbHlpbmcgdGhpcyB3b3VsZCBtYWtlIHRoZSBhYm92ZSBzZW50ZW5jZQo+IHRoZSBjb21t
aXQgbWVzc2FnZS4gV2hpY2ggaXMgcHJvYmFibHkgbm90IHdoYXQgeW91IHdlcmUgYWZ0ZXIuCj4g
Cj4+IC0tLQo+PiAgdXRpbC9ncnViLW1rY29uZmlnLmluICAgICB8ICAxICsKPj4gIHV0aWwvZ3J1
Yi1ta2NvbmZpZ19saWIuaW4gfCAxNCArKysrKysrKysrKy0tLQo+PiAgdXRpbC9ncnViLmQvMTBf
bGludXguaW4gICB8ICAzICsrKwo+PiAgMyBmaWxlcyBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCsp
LCAzIGRlbGV0aW9ucygtKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rY29uZmlnLmlu
IGIvdXRpbC9ncnViLW1rY29uZmlnLmluCj4+IGluZGV4IDMyYzQ4MGRhZS4uZmI1MDAwZDNmIDEw
MDY0NAo+PiAtLS0gYS91dGlsL2dydWItbWtjb25maWcuaW4KPj4gKysrIGIvdXRpbC9ncnViLW1r
Y29uZmlnLmluCj4+IEBAIC0yNDQsNiArMjQ0LDcgQEAgZXhwb3J0IEdSVUJfREVGQVVMVCBcCj4+
ICAgIEdSVUJfRElTQUJMRV9VVUlEIFwKPj4gICAgR1JVQl9ESVNBQkxFX0xJTlVYX1VVSUQgXAo+
PiAgICBHUlVCX0RJU0FCTEVfTElOVVhfUEFSVFVVSUQgXAo+PiArICBHUlVCX0VOQUJMRV9MSU5V
WF9MQUJFTCBcCj4gCj4gSSBzdGlsbCB0aGluayB0aGlzIHNob3VsZCBiZSBHUlVCX0RJU0FCTEVf
TElOVVhfTEFCRUwgdG8gbWF0Y2ggdGhlIG90aGVyCj4gdmFycy4KCkkgZG9uJ3QgbWluZCwgc28g
bGV0J3MgZG8gaXQgdGhhdCB3YXkgdGhlbjsgSSd2ZSBmb3VuZCBhIG1lbnRpb24gb2YKR1JVQl9F
TkFCTEVfTElOVVhfTEFCRUwgb24gdGhlIEludGVybmV0LCBhbmQgSSB0aG91Z2h0IHRoYXQgbWF5
YmUgaXQgd2FzCnVzZWQgYmVmb3JlIC0gc28gbGV0J3Mga2VlcCBjb21wYXRpYmlsaXR5LiBCdXQg
SSB0aGluayB0aGUgdXNlciB3aG8KcG9zdGVkIGl0IHdhcyBtaXN0YWtlbiwgc28gZWl0aGVyIHdh
eSBpdCBmaW5lLgoKTm93IHRoYXQgd2Uga25vdyB0aGF0IEdSVUIgaGFzIG5vdGhpbmcgdG8gZG8g
d2l0aCBmc3RhYiwgd2UgY2FuIGp1c3QgdXNlCkdSVUJfRElTQUJMRV9MSU5VWF9MQUJFTC4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
