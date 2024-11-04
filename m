Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3CACCD11194
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 01:01:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7lSy-0003Zk-9t; Sun, 03 Nov 2024 20:01:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t7lSw-0003Zb-Jj
 for grub-devel@gnu.org; Sun, 03 Nov 2024 20:01:10 -0500
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t7lSt-0006u4-LZ
 for grub-devel@gnu.org; Sun, 03 Nov 2024 20:01:10 -0500
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-a9abe139088so561496366b.1
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 17:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730682064; x=1731286864; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mjRI8nEYAZS7dn8Ctn07wemCBeAhhJ8+R8MQ/b+0Aec=;
 b=GTgyUg8FlSL8cL8iVfytITjWSlLoMVlRExGwD1e9viqQHEdN1/u89Sxq9VC0bBbbRM
 unf0wdBVOBJbbJE5RY4FTArFgW563sL3iYo62fVPXYj6KMF2mU1A6gPhfl0kP9D9MLpl
 miwJjaRHuRKIAR2ZvlbJUVinSaqKLI0hdJuFY4X1ocw6j4wkCU0oxLlnFnvzCw3QWGqv
 5fWO6RFiPi7P19sIzH/m75k+hcLzQiRJuhWOolQTDL/Rdje4zstkcNW47Ud5VXr7xW6o
 fFD2NYzdNsJIqIL4KlBWBcLNhByK1lvVeaiQwPjBvqCjXkwkFQlmgPhYoHFvKZYKKtrY
 JkGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730682064; x=1731286864;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mjRI8nEYAZS7dn8Ctn07wemCBeAhhJ8+R8MQ/b+0Aec=;
 b=TwQuNyB9yVP9yx8C6q4LnvKJk63FmD02Dg1kiERQNLsl1Xa88FLbw1KeQKFSXSdr6+
 wAL7Z/8s8OK7VVZfhJ2SYjt4Xdv0FHwc80RGE+avKqzei5tAKuS7lCZRG5NNEvjAtTWu
 DTA2ds///pNAdEVJWav/i65Xb1zJvuEWh/XaVJXbZImnPKYAfdlcbyAXORuIs6NruGPD
 yCS3PusE9Ln+DGyF4uf9t07uNboXDU8iIArT16FJyedFFVmab7FkQGfidaWQ1UpiFjIm
 Ofjx8tut6y5E2Vq3En+0+9ADo7c8fCL0z2CV6hLuRkFjNCz7R1SeGKp3SSCwzXNDg/Ax
 iV9w==
X-Gm-Message-State: AOJu0YyUwkWIBqY9roRi70x82oWxqgfZDMiOx34T9Qc+I3GgJHz0Tkj5
 +k1mI9WzeZhIlXdS3kNk7nlE8jne7NUN/kv34qQFoxfPBBrIRio/XJ7RkRy/LNcJ+c6fZViSuzV
 waJS+BeBCZ+XTVd9E/YAdV3TK74ZSDz14
X-Google-Smtp-Source: AGHT+IH3y7toMLtZdLUu70kpNDxXtZwVUCisVMvSQAfvtm3J9FKH3LvVDSW9UG4Q1AvyicGylkC/F1QtNocLMIGU9Lw=
X-Received: by 2002:a17:907:9407:b0:a9a:4d1:c628 with SMTP id
 a640c23a62f3a-a9de6166babmr3232088766b.45.1730682064465; Sun, 03 Nov 2024
 17:01:04 -0800 (PST)
MIME-Version: 1.0
References: <20241031194219.246397-1-lsandova@redhat.com>
In-Reply-To: <20241031194219.246397-1-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sun, 3 Nov 2024 20:00:27 -0500
Message-ID: <CAEg-Je9u1fG8bjBa3O11x-rXOdKm0dJw2GHCuN+bpiHVC2g0KQ@mail.gmail.com>
Subject: Re: [PATCH v1 0/5] Fedora Rawhide BTRFS patches
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x62b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gVGh1LCBPY3QgMzEsIDIwMjQgYXQgMzo0M+KAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBUaGlzIHNlcmllcyBjb250YWlucyBCVFJGUyBwYXRjaGVz
IHRha2VuIGZyb20gRmVkb3JhIFJhd2hpZGUgWzFdLiBTb21lIG9mCj4gdGhlc2UgcGF0Y2hlcyBo
YXZlIGFscmVhZHkgYmVpbmcgc2VudCBbMl1bM10gaG93ZXZlciwgYXMgc3VnZ2VzdGVkCj4gYnkg
RGFuaWVsIEtpcGVyLCB0byBtYWtlIHRoZSByZXZpZXcgZWFzaWVyLCBJIHRvb2sgb25seSBCVFJG
UyByZWxhdGVkIHBhdGNoZXMKPiBmcm9tIFsxXVsyXVszXSBhbmQgY3JlYXRlIHRoZSBzZXJpZXMu
Cj4KPiBbMV0gaHR0cHM6Ly9zcmMuZmVkb3JhcHJvamVjdC5vcmcvcnBtcy9ncnViMgo+IFsyXSBo
dHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0xMC9tc2cw
MDE0NS5odG1sCj4gWzNdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1k
ZXZlbC8yMDI0LTEwL21zZzAwMTkyLmh0bWwKPgo+IEplZmYgTWFob25leSAoMSk6Cj4gICBidHJm
czogQWRkIGFiaWxpdHkgdG8gYm9vdCBmcm9tIHN1YnZvbHVtZXMKPgo+IE1pY2hhZWwgQ2hhbmcg
KDIpOgo+ICAgYnRyZnM6IGV4cG9ydCBidHJmc19zdWJ2b2wgYW5kIGJ0cmZzX3N1YnZvbGlkCj4g
ICBidHJmczogQWxsb3cgc3BlY2lmeWluZyBidHJmc19yZWxhdGl2ZV9wYXRoIHRvIGZvbGxvdyB0
aGUgZGVmYXVsdAo+ICAgICBzdWJ2b2x1bWUKPgo+IFBldGVyIEpvbmVzICgyKToKPiAgIGJ0cmZz
OiBmaXggYSBiYWQgbnVsbCBjaGVjawo+ICAgYnRyZnM6IEZpeHVwIGZvciBuZXdlciBjb21waWxl
cgo+Cj4gIGdydWItY29yZS9mcy9idHJmcy5jIHwgNjI5ICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKystLS0KPiAgaW5jbHVkZS9ncnViL2J0cmZzLmggfCAgIDEgKwo+ICAy
IGZpbGVzIGNoYW5nZWQsIDU5NSBpbnNlcnRpb25zKCspLCAzNSBkZWxldGlvbnMoLSkKPgo+IC0t
Cj4gMi40Ni4yCj4KClNlcmllcyBMR1RNLgoKUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21w
YTEzQGdtYWlsLmNvbT4KCgoKCi0tCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlz
LCB0aGVyZSdzIG9ubHkgb25lIHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
