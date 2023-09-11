Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9CEB0EEB58C
	for <grub-devel@archiver.kernel.org>; Mon, 11 Sep 2023 06:49:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfajR-0003md-D4; Mon, 11 Sep 2023 02:49:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfajM-0003cX-Pd
 for grub-devel@gnu.org; Mon, 11 Sep 2023 02:49:08 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfajK-0005dZ-11
 for grub-devel@gnu.org; Mon, 11 Sep 2023 02:49:08 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id CE982240107
 for <grub-devel@gnu.org>; Mon, 11 Sep 2023 08:49:01 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1694414941; bh=RkoFJWl3e+OiF/pB3CGI/y9eoFVij1j8NTpxowCjVlk=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=Cde8jKXijaWT6QUjvhvXWPcsu/eE8E6BfBcXLDHwttu3lkH/6jJ1FwQpuBdMxpHUg
 V2WQX8BlbMIEehkrjEHOUdOhWSuCqV+Icps/5FBfuZE5LBEDMcsB1p8gEv/5iRNcNm
 y1iYtbT3NYxWiN8AQcbNvAhH7e8teMLopNulDZB8+Zm5FRvyHwGx65WNeBUsNOpGKa
 VSyBFqPdGcckO4CfNv2zRUAKt0NJhOKZ6Nf4zjaDW6eIjyVbCnpMt2S/OydUirbTwK
 9jV0gjdKOdWZUp5ZEPAFC4JN2GrkH2JR6OpR8PyHQaVg5t7zy8+jXz1QfHPcPj9Dax
 OBlOhP3KRpveA==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4Rkckj3byzz6tvp
 for <grub-devel@gnu.org>; Mon, 11 Sep 2023 08:49:01 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <ZP4xTIANFcFcXWvP@dj3ntoo>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <8b5065c5-3b54-5ca0-96ce-38710dd0e18e@posteo.de>
Date: Mon, 11 Sep 2023 06:48:58 +0000
MIME-Version: 1.0
In-Reply-To: <ZP4xTIANFcFcXWvP@dj3ntoo>
Received-SPF: pass client-ip=185.67.36.66; envelope-from=darkpenguin@posteo.de;
 helo=mout02.posteo.de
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

Pj4gMykgSSBjb3VsZCBub3QgZmlndXJlIG91dCBob3cgdG8gc291cmNlIG90aGVyIHZhcmlhYmxl
cyBmcm9tCj4+IC9ldGMvZGVmYXVsdHMvZ3J1YiBhbmQgd2h5IG5vdCBhbGwgb2YgdGhlbSBhcmUg
dGhlcmUuIDopCj4+Cj4gCj4gVGhpcyBsb29rcyB0byBiZSBpbiB1dGlsL2dydWItbWtjb25maWcu
aW4gKGxpbmVzIDE2MC0xNjIgaW4gZ2l0IG1hc3Rlcgo+IGF0IHRoZSB0aW1lIG9mIHdyaXRpbmcp
Ogo+IAo+ICAgICBpZiB0ZXN0IC1mICR7c3lzY29uZmRpcn0vZGVmYXVsdC9ncnViIDsgdGhlbgo+
ICAgICAgIC4gJHtzeXNjb25mZGlyfS9kZWZhdWx0L2dydWIKPiAgICAgZmkKPiAKPiBUaGUgdmFy
cyB0aGVuIGdldCBleHBvcnRlZCBmdXJ0aGVyIGRvd24gKGxpbmVzIDIxMy0yNTgpIGJlZm9yZSBy
dW5uaW5nCj4gdGhlIHZhcmlvdXMgY29uZmlnIHNuaXBwZXRzOgo+IAo+ICAgICAjIFRoZXNlIGFy
ZSBvcHRpb25hbCwgdXNlci1kZWZpbmVkIHZhcmlhYmxlcy4KPiAgICAgZXhwb3J0IEdSVUJfREVG
QVVMVCBcCj4gICAgICAgR1JVQl9ISURERU5fVElNRU9VVCBcCj4gICAgICAgR1JVQl9ISURERU5f
VElNRU9VVF9RVUlFVCBcCj4gICAgICAgR1JVQl9USU1FT1VUIFwKPiAgICAgICBHUlVCX1RJTUVP
VVRfU1RZTEUgXAo+ICAgICAgIEdSVUJfREVGQVVMVF9CVVRUT04gXAo+ICAgICAjIC4uLiBzbmlw
IC4uLgoKVGhhbmtzIGZvciB0aGUgZXhwbGFuYXRpb24gYWJvdXQgdGhlIHZhcnMhIEkndmUgZm91
bmQgaXQuCgoKPj4gVGhlIGRlY2lzaW9uIHRvIHJldXNlIEdSVUJfRElTQUJMRV9MSU5VWF9VVUlE
IHdhcyBiZWNhdXNlOgo+PiAxKSBUaGlzIGlzIG1vcmUgb2YgYW4gYWRkaXRpb24gb24gdG9wIG9m
IFVVSUQgcmF0aGVyIHRoYW4gImRpc2FibGluZyIKPj4gaXQsIGl0IHN0aWxsIHVzZXMgVVVJRCBp
bnRlcm5hbGx5LCBhbmQgaXQgZmFsbHMgYmFjayB0byBVVUlECj4+IDIpIEkgY291bGQgbm90IGNv
bWUgdXAgd2l0aCBhIGJldHRlciB3YXkgdG8gZG8gaXQKPgo+IEknbSBub3QgYSBmYW4gb2Ygb3Zl
cmxvYWRpbmcgYSAiZGlzYWJsZSIgdmFyIHRvIG1lYW4gInRyeSBzb21ldGhpbmcKPiBlbHNlIGZp
cnN0Ii4gU29tZXRoaW5nIGxpa2UgR1JVQl9ESVNBQkxFX0xJTlVYX0xBQkVMIHdpdGggdGhlCj4g
YXBwcm9wcmlhdGUgbG9naWMgd291bGQgbWFrZSBtb3JlIHNlbnNlIElNTy4KClRoZW4gaG93IHNo
b3VsZCB3ZSBkbyBpdD8gSSB3b3VsZG4ndCB3YW50IHRoaXMgdG8gYmUgdGhlIGRlZmF1bHQKYmVo
YXZpb3VyIC0gaXQncyBvbmx5IHVzZWZ1bCBpbiBzcGVjaWZpYyBjYXNlcywgc28gSSB0aGluawpH
UlVCX0RJU0FCTEVfTElOVVhfTEFCRUwgaXMgYSBiYWQgaWRlYS4gU28gdGhlbiB3ZSBoYXZlCkdS
VUJfRElTQUJMRV9MSU5VWF9VVUlEIGFuZCBHUlVCX0VOQUJMRV9UUllJTkdfTEFCRUxfQkVGT1JF
X1VVSUQsIHdoaWNoCnJlcXVpcmVzIG5vdCBkaXNhYmxpbmcgVVVJRC4gVGhpcyBsb29rcyBtdWNo
IG1vcmUgbGlrZSBhIG1lc3MuCgpNeSByZWFzb25pbmcgd2FzOiBwcmV2aW91c2x5LCB3ZSBoYWQg
dHdvIG1vZGVzIC0gInVzZSBVVUlEIiBhbmQgImRvbid0CnVzZSBVVUlEIi4gTm93IHdlIGFyZSBp
bnRyb2R1Y2luZyBhIHRoaXJkIG1vcmUgLSAidHJ5IGxhYmVscywgdGhlbiB1c2UKVVVJRCIuIEl0
IGZlZWxzIGxpa2UgdGhlIG1vZGUgc2hvdWxkIGJlIGNvbnRyb2xsZWQgYnkgb25lIHZhcmlhYmxl
IHRoYXQKYWNjZXB0cyBvbmUgb2YgdGhyZWUgcG9zc2libGUgdmFsdWVzLiBTaW5jZSByZW5hbWlu
ZyB0aGUgdmFyaWFibGUgdG8KR1JVQl9MSU5VWF9NT0RFIHdvdWxkIGJlIHRvbyBtdWNoIG9mIGEg
YnJlYWtpbmcgY2hhbmdlLCBtYXliZSB3ZSBzaG91bGQKanVzdCBtYWtlIHRoZSBvbGQgb25lIGFj
Y2VwdCBvbmUgb2YgdGhyZWUgcG9zc2libGUgdmFsdWVzPwotIHRydWUgLSBlbmFibGUgVVVJRAot
IExBQkVMIC0gZW5hYmxlIFVVSUQsIGJ1dCB0cnkgbGFiZWxzIG9uIHRvcCBvZiBVVUlEIGZpcnN0
Ci0gYW55dGhpbmcgZWxzZSAtIGRvbid0IHVzZSBVVUlECgpNYXliZSBsYXRlciB3ZSBjYW4gZmln
dXJlIG91dCB0aGUgYmVzdCB3YXkgdG8gZG8gdGhpcyBiYXNlZCBvbiBmZWVkYmFjaywKYnV0IHRv
IG1pbmltaXplIGNoYW5nZSB3aGVuIGludHJvZHVjaW5nIGEgcHJvb2Ytb2YtY29uY2VwdCBmZWF0
dXJlLCB0aGlzCnNlZW1zIG1vcmUgYXBwcm9wcmlhdGUsIGRvZXNuJ3QgaXQ/CgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
