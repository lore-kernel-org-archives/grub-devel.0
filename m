Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52C58CAC5AA
	for <grub-devel@archiver.kernel.org>; Tue, 23 Sep 2025 01:45:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v0s5W-00039e-2k; Mon, 22 Sep 2025 21:45:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v0s5T-00038o-OO
 for grub-devel@gnu.org; Mon, 22 Sep 2025 21:44:59 -0400
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v0s5P-0005FH-M7
 for grub-devel@gnu.org; Mon, 22 Sep 2025 21:44:59 -0400
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-b2b4096539fso282294366b.1
 for <grub-devel@gnu.org>; Mon, 22 Sep 2025 18:44:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758591892; x=1759196692; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vx/pFGP00PMVokHYzc8A+F+XhEmwp+x5f9NHFXR5o4Q=;
 b=IZj2x6Jxv4WTV7KnzkTtY5nPThS+RXVY1lqL2Qd0xbjf2FRxm4hyDxjCYPTo1c/RUg
 bxcvRT4DspimvR8WCavP6hrzMvk6GyqzB4TjIJz0Ov+7CUqwiSvYTiS6e8KP77k+dfjy
 JawCHfcO9HNlJdXs02Y7sXIzZNLfbvPFXwxKOfTG0ID7mdbO6tHQPHQYHPQy48nYQ/Ic
 lmGxA2uIk68iPFgVyIR57eTIcy8lzp8r3kML19G9Uzrafk6O55eDPpndoAqNbi/5Kt83
 5aFjfVJnd3PaRNemXX3rMxLU+SMC/DzSzPhT8Ytem5ecSkZrAsyf07W9vy6RaWiFYCNN
 oSZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758591892; x=1759196692;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vx/pFGP00PMVokHYzc8A+F+XhEmwp+x5f9NHFXR5o4Q=;
 b=tr6p3lqhWFLUqTOPMKhgcvGgcd9ZvTNsneCRVWI+oszLHNMTAf49mzd5PpC0QPk94z
 BIEEu3y7cNnjsZsFEz/xvRk1uYewrBjQlm90BMTHtOJvKFV11+gf9xw11WwP8HyqzVU0
 EsUKWJwjxu0KUioLaVZ9eRZ/3/0mkPJDMrmzqvLMM3o6zsp30V/LZBFh9ozeShXS+lGu
 K9tflrPSJoLXBZs6fI3G1zObTRlEzg0tXkuacEs+rFcP9wE8S1h+hD9NpEiTYe4p41GS
 qNPulA1WdgLk8oyj5yVO5m3sONF0+HNFYiCt1E62VJrO/V6OQUd7m854zneQSvDl3T6L
 ILxQ==
X-Gm-Message-State: AOJu0YywTKG9cP99FGz342Btlohz490YzTTZxGA+bsePVf0LzYd+x9uM
 iaGlRyWKwYxTiUZsK9N4Z2kZPwUHvat3/AEdhlvz7Wq2PVPZ6qaYLTkJ5AEW9dqBUzp7UBRIaWC
 QOIxzvjmJhI6uxJPh6gBvxiSS3cV5Isx/uvsg
X-Gm-Gg: ASbGnctPHduu16zuTRtuB/yUPC7jXOcFIQLgLoNYp+BWlWQyxYn/mv/N/GT0OdvLBN7
 Ihc3v1bsIAx462SPpP6wpYAXGyXNeZNGTr0Cm8fb0MEAVBgKSVLkMd1M6kb66zfpieXCcohwE1B
 sGDk1LsyNUW7I1LHMW8GkLB+BL7Aly9u2wNmlHsHftdt80TnvOWXbxXJ2HLNLbIokXARYJdgc/4
 i9qqNg=
X-Google-Smtp-Source: AGHT+IGmqUAdfbchy7EI5bwtzsNYLmRAmS4HIyN+xeZOu37iY5zH7WeuLN6qw9hKA4wEblBYPvTX2Lq06fiUU4LVY4w=
X-Received: by 2002:a17:907:6d07:b0:b11:ce93:4388 with SMTP id
 a640c23a62f3a-b301dae66bbmr62986266b.25.1758591891641; Mon, 22 Sep 2025
 18:44:51 -0700 (PDT)
MIME-Version: 1.0
References: <20250920011426.3476812-1-luca.boccassi@gmail.com>
In-Reply-To: <20250920011426.3476812-1-luca.boccassi@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 22 Sep 2025 20:44:40 -0500
X-Gm-Features: AS18NWB71pb0fVv-RuSayI9UEjbbZPFtp_IznB6dmERA2HkqLvIGMEZrOToznug
Message-ID: <CA+04=DbF9REEz8ArNyy9p5=Z=bD0-4s6Md-sCi3z3T9cnOrt1Q@mail.gmail.com>
Subject: Re: [PATCH] efi/tpm: call get_active_pcr_banks() only with TCG2 1.1
 or newer
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TG9va3MgZ29vZCB0byBtZSwgdGhhbmsgeW91LgoKUmV2aWV3ZWQtYnk6IEFuZHJldyBIYW1pbHRv
biA8YWRoYW1pbHRAZ21haWwuY29tPgoKCgoKT24gU2F0LCBTZXAgMjAsIDIwMjUgYXQgODoxOOKA
r0FNIDxsdWNhLmJvY2Nhc3NpQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBMdWNhIEJvY2Nh
c3NpIDxsdWNhLmJvY2Nhc3NpQGdtYWlsLmNvbT4KPgo+IFRoZSBjYWxsIHdhcyBhZGRlZCBpbiB0
aGUgMS4xIHJldmlzaW9uIG9mIHRoZSBzcGVjLCAxLjAgZG9lcwo+IG5vdCBoYXZlIGl0LCBhbmQg
dGhlcmUgYXJlIHNvbWUgbWFjaGluZXMgb3V0IHRoZXJlIHdpdGggYSBUUE0yCj4gYW5kIGEgVUVG
SSBmaXJtd2FyZSB0aGF0IG9ubHkgc3VwcG9ydHMgdmVyc2lvbiAxLjAsIHNvIHRoZQo+IGNhbGwg
ZmFpbHMgaW4gdGhvc2UgY2FzZXMuCj4gQ2hlY2sgdGhlIHJlcG9ydGVkIHZlcnNpb24gYmVmb3Jl
IGNhbGxpbmcgZ2V0X2FjdGl2ZV9wY3JfYmFua3MoKS4KPgo+IFNlZSBUYWJsZSA0IGluIHNlY3Rp
b24gNi4yIG9mIHRoZSBUQ0cgRUZJIFByb3RvY29sIFNwZWNpZmljYXRpb246Cj4KPiBodHRwczov
L3RydXN0ZWRjb21wdXRpbmdncm91cC5vcmcvd3AtY29udGVudC91cGxvYWRzL0VGSS1Qcm90b2Nv
bC1TcGVjaWZpY2F0aW9uLXJldjEzLTE2MDMzMGZpbmFsLnBkZgo+Cj4gRm9sbG93LXVwIGZvciBm
MzI2YzVjNDc1M2MzNmE5MDY4YmE2NjAzNjU2NjIyOWEwOTc1OTA4Cj4KPiBTaWduZWQtb2ZmLWJ5
OiBMdWNhIEJvY2Nhc3NpIDxsdWNhLmJvY2Nhc3NpQGdtYWlsLmNvbT4KPiAtLS0KPiBGb3VuZCBv
dXQgdGhlIGhhcmQgd2F5OiBodHRwczovL2dpdGh1Yi5jb20vc3lzdGVtZC9zeXN0ZW1kL2lzc3Vl
cy8zODkzMgo+Cj4gIGdydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMgfCAzMSArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKystCj4gIDEgZmlsZSBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90
cG0uYyBiL2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMKPiBpbmRleCA1OWQwYjY3MDguLjdi
NDkzYzg5MCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCj4gKysr
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYwo+IEBAIC0zOSw2ICszOSw3IEBAIHN0YXRp
YyBncnViX3VpbnQ4X3QgZ3J1Yl90cG1fdmVyc2lvbjsKPgo+ICBzdGF0aWMgZ3J1Yl9pbnQ4X3Qg
dHBtMV9wcmVzZW50ID0gLTE7Cj4gIHN0YXRpYyBncnViX2ludDhfdCB0cG0yX3ByZXNlbnQgPSAt
MTsKPiArc3RhdGljIGdydWJfaW50OF90IHRwbTJfcGNyX2JhbmtzX3JlcG9ydGluZ19wcmVzZW50
ID0gLTE7Cj4KPiAgc3RhdGljIGdydWJfZWZpX2Jvb2xlYW5fdAo+ICBncnViX3RwbTFfcHJlc2Vu
dCAoZ3J1Yl9lZmlfdHBtX3Byb3RvY29sX3QgKnRwbSkKPiBAQCAtODksNiArOTAsMzQgQEAgZ3J1
Yl90cG0yX3ByZXNlbnQgKGdydWJfZWZpX3RwbTJfcHJvdG9jb2xfdCAqdHBtKQo+ICAgIHJldHVy
biAoZ3J1Yl9lZmlfYm9vbGVhbl90KSB0cG0yX3ByZXNlbnQ7Cj4gIH0KPgo+ICtzdGF0aWMgZ3J1
Yl9lZmlfYm9vbGVhbl90Cj4gK2dydWJfdHBtMl9wY3JfYmFua3NfcmVwb3J0aW5nX3ByZXNlbnQg
KGdydWJfZWZpX3RwbTJfcHJvdG9jb2xfdCAqdHBtKQo+ICt7Cj4gKyAgZ3J1Yl9lZmlfc3RhdHVz
X3Qgc3RhdHVzOwo+ICsgIEVGSV9UQ0cyX0JPT1RfU0VSVklDRV9DQVBBQklMSVRZIGNhcHM7Cj4g
Kwo+ICsgIGNhcHMuU2l6ZSA9IChncnViX3VpbnQ4X3QpIHNpemVvZiAoY2Fwcyk7Cj4gKwo+ICsg
IGlmICh0cG0yX3Bjcl9iYW5rc19yZXBvcnRpbmdfcHJlc2VudCAhPSAtMSkKPiArICAgIHJldHVy
biAoZ3J1Yl9lZmlfYm9vbGVhbl90KSB0cG0yX3Bjcl9iYW5rc19yZXBvcnRpbmdfcHJlc2VudDsK
PiArCj4gKyAgaWYgKCFncnViX3RwbTJfcHJlc2VudCAodHBtKSkKPiArICAgIHJldHVybiAoZ3J1
Yl9lZmlfYm9vbGVhbl90KSAodHBtMl9wY3JfYmFua3NfcmVwb3J0aW5nX3ByZXNlbnQgPSAwKTsK
PiArCj4gKyAgc3RhdHVzID0gdHBtLT5nZXRfY2FwYWJpbGl0eSAodHBtLCAmY2Fwcyk7Cj4gKwo+
ICsgIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VDQ0VTUyB8fCBjYXBzLlN0cnVjdHVyZVZlcnNp
b24uTWFqb3IgPCAxCj4gKyAgICAgIHx8IChjYXBzLlN0cnVjdHVyZVZlcnNpb24uTWFqb3IgPT0g
MSAmJiBjYXBzLlN0cnVjdHVyZVZlcnNpb24uTWlub3IgPCAxKSkKPiArICAgIHRwbTJfcGNyX2Jh
bmtzX3JlcG9ydGluZ19wcmVzZW50ID0gMDsKPiArICBlbHNlCj4gKyAgICB0cG0yX3Bjcl9iYW5r
c19yZXBvcnRpbmdfcHJlc2VudCA9IDE7Cj4gKwo+ICsgIGdydWJfZHByaW50ZiAoInRwbSIsICJ0
cG0yIFBDUiBiYW5rcyByZXBvcnRpbmclcyBwcmVzZW50XG4iLAo+ICsgICAgICAgICAgICAgICB0
cG0yX3Bjcl9iYW5rc19yZXBvcnRpbmdfcHJlc2VudCA/ICIiIDogIiBOT1QiKTsKPiArCj4gKyAg
cmV0dXJuIChncnViX2VmaV9ib29sZWFuX3QpIHRwbTJfcGNyX2JhbmtzX3JlcG9ydGluZ19wcmVz
ZW50Owo+ICt9Cj4gKwo+ICBzdGF0aWMgZ3J1Yl9lZmlfYm9vbGVhbl90Cj4gIGdydWJfdHBtX2hh
bmRsZV9maW5kIChncnViX2VmaV9oYW5kbGVfdCAqdHBtX2hhbmRsZSwKPiAgICAgICAgICAgICAg
ICAgICAgICAgZ3J1Yl9lZmlfdWludDhfdCAqcHJvdG9jb2xfdmVyc2lvbikKPiBAQCAtMzU1LDcg
KzM4NCw3IEBAIGdydWJfdHBtMl9hY3RpdmVfcGNyX2JhbmtzICh2b2lkKQo+ICAgICAgICByZXR1
cm4gMDsKPiAgICAgIH0KPgo+IC0gIGlmIChncnViX3RwbTJfcHJlc2VudCAodHBtKSkKPiArICBp
ZiAoZ3J1Yl90cG0yX3Bjcl9iYW5rc19yZXBvcnRpbmdfcHJlc2VudCAodHBtKSkKPiAgICAgIHsK
PiAgICAgICAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzID0gdHBtLT5nZXRfYWN0aXZlX3Bjcl9i
YW5rcyAodHBtLCAmYWN0aXZlX3Bjcl9iYW5rcyk7Cj4KPiAtLQo+IDIuNDcuMwo+Cj4KPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
