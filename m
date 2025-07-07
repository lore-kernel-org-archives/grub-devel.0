Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41CABC83F07
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 08:44:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYhRm-0003sD-Hp; Mon, 07 Jul 2025 04:43:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uYhRi-0003rN-0n
 for grub-devel@gnu.org; Mon, 07 Jul 2025 04:43:31 -0400
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uYhRa-0004D0-Dn
 for grub-devel@gnu.org; Mon, 07 Jul 2025 04:43:29 -0400
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-6118b000506so755708eaf.0
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 01:43:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1751877792; x=1752482592; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=VRFCGf0oAvLZQ99f3IzbhvVWxKB+7Kw8aL+T0E7GiFU=;
 b=MVnZ+1Xj8deGUME5meGYN+apglmGo3slBGfsZnsCzYd/o8zZgB/jV54N9eMwwZ27Vw
 nSCW+gGxuKNpmWMqG3LuV4vrXz3TysJHJVDssNaaI5hvGEg5lS003lXK42ZF0PWwUckT
 mCbgnU69Cd1/eYj6AMcmZ7i4jNT0yTOZLBlSc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751877792; x=1752482592;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=VRFCGf0oAvLZQ99f3IzbhvVWxKB+7Kw8aL+T0E7GiFU=;
 b=Mww2amOayZtKnQJmM23xp/j2EDWzQZTczynE66mzvlvDmRxeqMqFYJhlqTU/cXl/78
 Xq1ZPtPdRC/pueFQ2EK+PJLSm6i4v6P6h/xrpwXXvWuk0OhTvbGvTua+FV6bZ0LoGSxA
 Ho8XbOCRF3JHZVGKvQwRIQijW0JSvT9fyJ1+iuGZZXW/UZsLjRP2HRAX8gqOOr1uFCGM
 aJmJXAWWOnDbGgJPXs0eUvNR65Xwo2ywdvF+VFl/s/AE61HPzDrNb5suhLIkqIiN5IeG
 zClrHgpbjvki+ivFlwRU1MNJhyNN+12zuSKDDYLU9xde5YixSv6wI4ZOtyi7sS0Jsz1x
 gEKw==
X-Gm-Message-State: AOJu0Yyn3ja1c9YJUZpB9yFpBO9nnMjPMxlL3/MM59yvSFwpCYQ2kkGk
 aUaROFmX/0csR2rUQkQsmjdHaRIuQejMqvMV1TuXwAsKoDGzYhC8Pf4yVukOupydj1ocSWfjmG8
 Ob/jYjSNlIhGQCI+l5krKMTN0qz1Rq1xvCsM+LW/jVQ==
X-Gm-Gg: ASbGnctjt+jaGijuNhWmbA5COvtrvmtEo4/He4qQttWJ7soigtLhcmkd/cir26xasBd
 ogawggXT7W8PtGTxp0p/sERFpU5SjMdL5RawZCDnIzfV6JmOBBj6aA7muIC406tQsecsiOEJSo/
 KBBeO+Mf8jIxC0wtz+wtGjsM8IbNC9poKdCtKXLloorg==
X-Google-Smtp-Source: AGHT+IF7QCjzxZ2AxsEuI588XGblGq/KBPJ6vbjvptW5KmE78Mh4+X0NGljT6lNtNrmth8bfuzATp1UTcfthOpOytBs=
X-Received: by 2002:a05:6820:201b:b0:611:80f3:eb44 with SMTP id
 006d021491bc7-613a0062e85mr5661993eaf.3.1751877792448; Mon, 07 Jul 2025
 01:43:12 -0700 (PDT)
MIME-Version: 1.0
References: <20250704140619.352303-1-frediano.ziglio@cloud.com>
 <FA2AF272-3E7D-44FB-98B3-3404DEE4F89C@linux.ibm.com>
In-Reply-To: <FA2AF272-3E7D-44FB-98B3-3404DEE4F89C@linux.ibm.com>
Date: Mon, 7 Jul 2025 09:43:01 +0100
X-Gm-Features: Ac12FXwR9GGAnQn5B5XY9dC1-kEzAGtwiqdx0NKGrxdGBYVOEPZP_d_1ZK4WpZs
Message-ID: <CACHz=Zje+QoN=z-=34skasDHrEaMni-W2+BW6nL0W8yPnziiiQ@mail.gmail.com>
Subject: Re: [PATCH] arm64/xen: Consider alignment calling
 grub_arch_efi_linux_boot_image
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2f;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oo1-xc2f.google.com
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

T24gRnJpLCBKdWwgNCwgMjAyNSBhdCA0OjIw4oCvUE0gU3VkaGFrYXIgS3VwcHVzYW15CjxzdWRo
YWthckBsaW51eC5pYm0uY29tPiB3cm90ZToKPgo+Cj4KPiA+IE9uIDQgSnVsIDIwMjUsIGF0IDc6
MzbigK9QTSwgRnJlZGlhbm8gWmlnbGlvIHZpYSBHcnViLWRldmVsIDxncnViLWRldmVsQGdudS5v
cmc+IHdyb3RlOgo+ID4KPiA+IFRoZSBYZW4gaW1hZ2UgaXMgbG9hZGVkIGFsaWdubWVudCwgbm90
IGFsd2F5cyBhdCAic3RhcnQiLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xp
byA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KPiA+IC0tLQo+ID4gZ3J1Yi1jb3JlL2xvYWRl
ci9hcm02NC94ZW5fYm9vdC5jIHwgMTAgKysrKysrKy0tLQo+ID4gMSBmaWxlIGNoYW5nZWQsIDcg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5f
Ym9vdC5jCj4gPiBpbmRleCA4ZGIxZDlkYjAuLjI2ZmZkOTc5NCAxMDA2NDQKPiA+IC0tLSBhL2dy
dWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9hcm02NC94ZW5fYm9vdC5jCj4gPiBAQCAtMjQ3LDEzICsyNDcsMTcgQEAgZmFpbDoKPiA+IHN0
YXRpYyBncnViX2Vycl90Cj4gPiB4ZW5fYm9vdCAodm9pZCkKPiA+IHsKPiA+ICsgIGdydWJfYWRk
cl90IHN0YXJ0Owo+ID4gKwo+ID4gICBncnViX2Vycl90IGVyciA9IGZpbmFsaXplX3BhcmFtc194
ZW5fYm9vdCAoKTsKPiA+ICAgaWYgKGVycikKPiA+ICAgICByZXR1cm4gZXJyOwo+ID4KPiA+IC0g
IHJldHVybiBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKHhlbl9oeXBlcnZpc29yLT5z
dGFydCwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB4ZW5faHlw
ZXJ2aXNvci0+c2l6ZSwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICB4ZW5faHlwZXJ2aXNvci0+Y21kbGluZSk7Cj4gPiArICBzdGFydCA9IHhlbl9ib290X2FkZHJl
c3NfYWxpZ24gKHhlbl9oeXBlcnZpc29yLT5zdGFydCwKPiA+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgeGVuX2h5cGVydmlzb3ItPmFsaWduKTsKPgo+ICBpdCB3b3VsZCBiZSBiZXR0
ZXIgbGlrZSBiZWxvdwo+Cj4gc3RhcnQgPSB4ZW5fYm9vdF9hZGRyZXNzX2FsaWduICh4ZW5faHlw
ZXJ2aXNvci0+c3RhcnQsIHhlbl9oeXBlcnZpc29yLT5hbGlnbik7Cj4KCkkgY2FuIGRvIGl0LCBp
dCBsb29rcyBsaWtlIHRoZSBsaW5lIGlzIGV4YWN0bHkgODAgY2hhcmFjdGVycy4KCj4KPiA+ICsg
IHJldHVybiBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKHN0YXJ0LAo+ID4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeGVuX2h5cGVydmlzb3ItPnNpemUsCj4g
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB4ZW5faHlwZXJ2aXNvci0+
Y21kbGluZSk7Cj4KPgo+IFNvbWV0aGluZyBpcyBvZmYgd2l0aCBpbmRlbnRpb24gaGVyZQo+CgpJ
J20gbm90IHJlYWxseSBmYW1pbGlhciB3aXRoIEdOVSBzdHlsZSBob3dldmVyIEkgdGhpbmsgaXQn
cyBjb3JyZWN0LgpUaGUgY29kZSBzaG91bGQgYmUgaW5kZW50ZWQgd2l0aCA4IHNwYWNlIHRhYnMu
IFRoZSAieGVuX2h5cGVydmlzb3IuLi4iCmxpbmVzIGFyZSBleGFjdGx5IHVuZGVyICJzdGFydCwi
LgoKPiBUaGFua3MsCj4gU3VkaGFrYXIKPiA+IH0KPiA+Cj4gPiBzdGF0aWMgdm9pZAoKRnJlZGlh
bm8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
