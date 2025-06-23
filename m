Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB1DAC7115B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 14:08:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uThq8-0000GP-1C; Mon, 23 Jun 2025 10:08:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uThq6-0000GG-Mv
 for grub-devel@gnu.org; Mon, 23 Jun 2025 10:08:02 -0400
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uThq4-0000Al-KQ
 for grub-devel@gnu.org; Mon, 23 Jun 2025 10:08:02 -0400
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-2d09d495c6cso1060548fac.3
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 07:07:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750687678; x=1751292478; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zb7mAvA0X8j3UkM4xkODLpvKwjqYkoB62LzncxyAMKM=;
 b=lLS4GxOjvFHPO1VCfnvTroo8dGSEXS0uJb/jRWc9VwREdr/uisM4DHCadqq+7M3+wr
 Z1cd1llViY4G6zUNTo3/mUtA3VpK7KnbKuwpJRIIX7M+wS2x0cAoSvFSWUJy0XkyV8Tn
 jkDMgpMzWRLKyDwmO6LGJgtYA0jCAUtw1Y6h8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750687678; x=1751292478;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zb7mAvA0X8j3UkM4xkODLpvKwjqYkoB62LzncxyAMKM=;
 b=O1VC7FDKkFmL67V956dmJSvwOLS6RcOp0Rfq5L1HoYCwb6n9WuQl77Y3g5DTJfuw68
 SqcaHDqrMOjcjIlY0N0O8rGZFNz84wMzJvUiW/gaLEhCEC2Wdxs5oXpGfi15NI4W8onY
 mtiP//nfZFbT5q+gFnuxLQTRYa0PrK/SZfZ5cF9YlOFpbQfpEqgdIhMDtX6ecqpyLhyZ
 Mczc0XaFRFuSKEPTnDkWhdKLj8FVtBmd2xNjGYReIlazSMb9wRZxQJ7bo/S7wBwkIQFb
 hQYGOKBJIzYuJOBckWTw2ZAkWL0UpR3Yy5oNWKFiLJHr5+gcZP7r9eOhRksUN6S67Hq5
 3aJA==
X-Gm-Message-State: AOJu0YwCkEJzTNqXobIU6ige0e5TWFzYtSYtqTwBUjOlGLbBiya+C/2D
 HEOP4zOTpF3nCl7oc0GRwNRrbnzutKZ5rGXV+tDsTw7dwOGAnU2Z6Oheumkgr+VoGW/pJnJIOTU
 /O3N+dZ+lgLmQdeeJkBnuPJI9x/S/AkEEqKWaA44AHw==
X-Gm-Gg: ASbGnctWzoRWlLxrbITUTp+fzmzBUye0vxFnk//dYPZ7MN0taYjEbzFi0r4KoBhZTrx
 8vtI2hQuntTUnoEQCXHB8St6P6u6kwJyMWVBoRSj1hZQmseOOT0MJKrl9BWc+aj4iTtZYPa9EHm
 l4Ud0+yTJ6h9NUiXSijazf8zjY1nMkJTsPEWElJER7jyQ=
X-Google-Smtp-Source: AGHT+IHL10HDY0BVRbdWLIZiIMw2l8aqyLUOPqywYnn40UyXntA38JEsmMBD9dvN9ddw7aUi58eI1kC1pYiC9RXtW74=
X-Received: by 2002:a05:6871:e7c7:b0:2e8:eccb:fe1c with SMTP id
 586e51a60fabf-2eeee5d3943mr10117693fac.31.1750687678297; Mon, 23 Jun 2025
 07:07:58 -0700 (PDT)
MIME-Version: 1.0
References: <20250623113244.129527-1-frediano.ziglio@cloud.com>
 <CAG7k0Er2wVD+yDGr=NhsQD1nzwQ=HW7=wmmKySQXCk338ms+xA@mail.gmail.com>
In-Reply-To: <CAG7k0Er2wVD+yDGr=NhsQD1nzwQ=HW7=wmmKySQXCk338ms+xA@mail.gmail.com>
Date: Mon, 23 Jun 2025 15:07:47 +0100
X-Gm-Features: AX0GCFsgjoCFAJ13hOUN5fiZdK-g0Rt9EKhX7Ov1gaijY4xj6BbGFeEGIgCORgA
Message-ID: <CACHz=ZjemiR9bS73r6+9J+QsGnd3erYARWRxM+L3GsABKDSUmw@mail.gmail.com>
Subject: Re: [PATCH] loader/efi/linux: Correctly terminate LoadOptions field
To: Ross Lagerwall <ross.lagerwall@citrix.com>
Received-SPF: pass client-ip=2001:4860:4864:20::2f;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oa1-x2f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdW4gMjMsIDIwMjUgYXQgMjo0NuKAr1BNIFJvc3MgTGFnZXJ3YWxsCjxyb3NzLmxh
Z2Vyd2FsbEBjaXRyaXguY29tPiB3cm90ZToKPgo+IE9uIE1vbiwgSnVuIDIzLCAyMDI1IGF0IDEy
OjMz4oCvUE0gRnJlZGlhbm8gWmlnbGlvIHZpYSBHcnViLWRldmVsCj4gPGdydWItZGV2ZWxAZ251
Lm9yZz4gd3JvdGU6Cj4gPgo+ID4gSWYgYSBzaW1wbGUgc3RyaW5nIGZvciBhcmd1bWVudHMgYXJl
IHBhc3NlZCBpdCBzaG91bGQgYmUgTlVMCj4gPiB0ZXJtaW5hdGVkLiBUaGlzIGlzIHRydWUgZm9y
IG90aGVyIGNvZGUgYnV0IG5vdCBmb3IgImxpbnV4Igo+ID4gY29tbWFuZC4KPiA+Cj4gPiBTaWdu
ZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Cj4g
PiAtLS0KPiA+ICBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgOSArKysrKy0tLS0KPiA+
ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+ID4KPiA+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvbGludXguYwo+ID4gaW5kZXggNzhlYTA3Y2E4Li5hZmRhNmVmOGYgMTAwNjQ0Cj4g
PiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCj4gPiArKysgYi9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jCj4gPiBAQCAtMTkwLDcgKzE5MCw3IEBAIGdydWJfYXJjaF9lZmlf
bGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hh
ciAqYXJncykKPiA+ICAgIGdydWJfZWZpX2Jvb3Rfc2VydmljZXNfdCAqYjsKPiA+ICAgIGdydWJf
ZWZpX3N0YXR1c190IHN0YXR1czsKPiA+ICAgIGdydWJfZWZpX2xvYWRlZF9pbWFnZV90ICpsb2Fk
ZWRfaW1hZ2U7Cj4gPiAtICBpbnQgbGVuOwo+ID4gKyAgZ3J1Yl9zaXplX3QgbGVuOwo+ID4KPiA+
ICAgIG1lbXBhdGggPSBncnViX21hbGxvYyAoMiAqIHNpemVvZiAoZ3J1Yl9lZmlfbWVtb3J5X21h
cHBlZF9kZXZpY2VfcGF0aF90KSk7Cj4gPiAgICBpZiAoIW1lbXBhdGgpCj4gPiBAQCAtMjMwLDkg
KzIzMCwxMCBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFk
ZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCj4gPiAgICBpZiAoIWxvYWRlZF9pbWFn
ZS0+bG9hZF9vcHRpb25zKQo+ID4gICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKPiA+Cj4gPiAtICBs
b2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9uc19zaXplID0KPiA+IC0gICAgMiAqIGdydWJfdXRmOF90
b191dGYxNiAobG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsIGxlbiwKPiA+IC0gICAgICAgICAg
ICAgICAgICAgICAgICAgICAoZ3J1Yl91aW50OF90ICopIGFyZ3MsIGxlbiwgTlVMTCk7Cj4gPiAr
ICBsZW4gPSBncnViX3V0ZjhfdG9fdXRmMTYgKGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zLCBs
ZW4sCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgKGdydWJfdWludDhfdCAqKSBhcmdz
LCAoZ3J1Yl9zaXplX3QpIC0xLCBOVUxMKTsKPiA+ICsgICgoZ3J1Yl9lZmlfY2hhcjE2X3QqKWxv
YWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zKVtsZW4rK10gPSAwOyAvKiBOVUwgdGVybWluYXRlICov
Cj4gPiArICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9uc19zaXplID0gbGVuICogc2l6ZW9mIChn
cnViX2VmaV9jaGFyMTZfdCk7Cj4gPgo+Cj4gQWNjb3JkaW5nIHRvIHRoZSBkZXNjcmlwdGlvbiwg
Z3J1Yl91dGY4X3RvX3V0ZjE2IG1heSByZXR1cm4gLTEgd2hpY2gKPiB3b3VsZCBiZSBhIHByb2Js
ZW0gaGVyZSBzaW5jZSBpdCBpcyB0aGVuIHVzZWQgYXMgYW4gYXJyYXkgaW5kZXguCj4KCkxvb2tp
bmcgYXQgdGhlIGZ1bmN0aW9uIGltcGxlbWVudGF0aW9uIGl0IGxvb2tzIGxpa2UgdGhlIGNvbW1l
bnQgaXMKb2Jzb2xldGUsIHRoZSBjb2RlIHJlcGxhY2VzIGFueSBpbnZhbGlkIGVuY29kaW5nIHdp
dGggYSBxdWVzdGlvbiBtYXJrLgpTaG91bGQgSSB1cGRhdGUgdGhlIGZ1bmN0aW9uIGNvbW1lbnQ/
Cgo+IFRoZSBhc3NpZ25tZW50IG9mIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zX3NpemUganVz
dCBhYm92ZSAob3V0IG9mIHRoZQo+IHBhdGNoIGNvbnRleHQpIHNlZW1zIHVubmVjZXNzYXJ5IG5v
dy4KPgoKTm90IGEgcmVncmVzc2lvbiwgYnV0IEkgY2FuIGNoYW5nZSBpdC4KCj4gUm9zcwoKRnJl
ZGlhbm8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
