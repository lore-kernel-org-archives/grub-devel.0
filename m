Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0EE3C83F27
	for <grub-devel@archiver.kernel.org>; Wed, 16 Jul 2025 08:01:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubx4v-0005Vg-Q2; Wed, 16 Jul 2025 04:01:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ubx1D-0001xZ-Ms
 for grub-devel@gnu.org; Wed, 16 Jul 2025 03:57:41 -0400
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ubx1A-0005rc-UN
 for grub-devel@gnu.org; Wed, 16 Jul 2025 03:57:35 -0400
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-615a256240bso166443eaf.3
 for <grub-devel@gnu.org>; Wed, 16 Jul 2025 00:57:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752652648; x=1753257448; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3Qla7mqcIgSsaD2JMbd2PwlpKd0hJchx00w4s6w9XVc=;
 b=CopznMXq8PyBheay8HdmJ7IvwhmX1utRvR/O1NP6LcbWYpXYmHcJFvrJ1UXPbxiBKA
 zrWBC7kkZ59GmQ9fathsDfTxoSrjatisyh7xer+srPxVQGBwSec0UqDfdpNYOeOxgZUW
 /Ldcbgy17VHQlbhxS7+f4a+SWFrcEbN1PQdOQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752652648; x=1753257448;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3Qla7mqcIgSsaD2JMbd2PwlpKd0hJchx00w4s6w9XVc=;
 b=ignNnBAOMjvLddGzX3cEfNEz+z25Clo4dLd8xWpXWFv5fMoN2kXhIEI50HMl+yAD+F
 O5pYiBxj4toeBghUTNdjbAjZa+NvdLqDLy4Lbmol1vT2x2MK1w9n/YAbU7cNdWHoIugC
 u4CEMaAGlsxVTL03pacSBzF/1NAnbAaKW2wCc//uT+XDMqTLSl4fVP2NoZrbQPAFCSBN
 l3EU1MqNJWTLfd9gPl6hwGduUy90lP+2ztdE04k2FBmImIwKuqNkjM5+l8KJCdZuoUp5
 QYnaukt8eYBrpldtoeTzDEOaDd7POyfAZTY/GQyc4afvR3eOTh141Pvew9tFYwsntxum
 Cb2A==
X-Gm-Message-State: AOJu0YxZhFQLhzUEP5FmW1+J7ywF7tM6fovj9/zsmKpKtgWIm+CtFQcr
 iwom6ZuVhMdvpJWaX9Ip30xTcLQ+O5XIFMHMmsvR5942NDcQKqxh784LW7yHKCwzor0HFxHs14r
 qLH0zTq6XnpXGjKzGy2MWzpthKLD2O6YpyYekOBQF8A==
X-Gm-Gg: ASbGnctxO+6xt/2RxO1rMYMHWriUR0Zdvg9scV2vxd791DAflwhqGm3qLgpwoqjWCnW
 DVkYC1b8VQsWqe6XuqGem6dDBtt51ZCBwjQRiIQVo+vybCGiEBoZSuomcss04e0UqGVqs3G7k4D
 kgKTcgUb/n/mx3cw5eKJkMqzGaP2WXfgiWkrzCIkOvK8u/oHnEIazvxBGsk/KQQN+rHzBUy5+xo
 1lMyMI=
X-Google-Smtp-Source: AGHT+IF/EeOKwDhFq7OsKUprXrkHxOA0ljT4Q5Qs8nhGVqyHmY3K6ovEZPjmlNB5hsdwHsovf+x5zEmwOpCwD+25JmQ=
X-Received: by 2002:a05:6820:c8c:b0:611:a81d:bdf1 with SMTP id
 006d021491bc7-6159fec7e6amr1715256eaf.6.1752652648209; Wed, 16 Jul 2025
 00:57:28 -0700 (PDT)
MIME-Version: 1.0
References: <20250714080859.621875-1-frediano.ziglio@cloud.com>
 <20250715123733.vkmir52vzbkniztc@tomti.i.net-space.pl>
In-Reply-To: <20250715123733.vkmir52vzbkniztc@tomti.i.net-space.pl>
Date: Wed, 16 Jul 2025 08:57:16 +0100
X-Gm-Features: Ac12FXz0WmcPsOX5QNpZ3mrVEC2kFgOZSEDEPJbxBf1PfxtEd-z5ScnFvM5VvtY
Message-ID: <CACHz=ZireikKkoFbZPwtq4QAvMEeVCaXHdv303=LE=2ffUYwXQ@mail.gmail.com>
Subject: Re: [PATCH v3] loader/efi/linux: Return correct size from LoadFile
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::c32;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oo1-xc32.google.com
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
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdWwgMTUsIDIwMjUgYXQgMTozN+KAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBPbiBNb24sIEp1bCAxNCwgMjAyNSBhdCAwOTowODo0OEFN
ICswMTAwLCBGcmVkaWFubyBaaWdsaW8gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBGcm9tIFVF
Rkkgc3BlY2lmaWNhdGlvbnMgMi4xMCwgc2VjdGlvbiAxMy4yLjIsCj4gPiAiRUZJX0xPQURfRklM
RTJfUFJPVE9DT0wuTG9hZEZpbGUiIChzZWUKPiA+IGh0dHBzOi8vdWVmaS5vcmcvc3BlY3MvVUVG
SS8yLjEwLzEzX1Byb3RvY29sc19NZWRpYV9BY2Nlc3MuaHRtbCksCj4gPiBmb3IgQnVmZmVyU2l6
ZToKPiA+Cj4gPiAgICAgT24gaW5wdXQgdGhlIHNpemUgb2YgQnVmZmVyIGluIGJ5dGVzLiBPbiBv
dXRwdXQgd2l0aCBhIHJldHVybiBjb2RlCj4gPiAgICAgb2YgRUZJX1NVQ0NFU1MsIHRoZSBhbW91
bnQgb2YgZGF0YSB0cmFuc2ZlcnJlZCB0byBCdWZmZXIuIE9uIG91dHB1dAo+ID4gICAgIHdpdGgg
YSByZXR1cm4gY29kZSBvZiBFRklfQlVGRkVSX1RPT19TTUFMTCwgdGhlIHNpemUgb2YgQnVmZmVy
Cj4gPiAgICAgcmVxdWlyZWQgdG8gcmV0cmlldmUgdGhlIHJlcXVlc3RlZCBmaWxlLgo+ID4KPiA+
IHNvIHNldCAqYnVmZmVyX3NpemUgY29ycmVjdGx5Lgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEZy
ZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KPiA+IC0tLQo+ID4gQ2hh
bmdlcyBzaW5jZSB2MToKPiA+IC0gaW1wcm92ZWQgY29tbWl0IG1lc3NhZ2UKPiA+Cj4gPiBDaGFu
Z2VzIHNpbmNlIHYyOgo+ID4gLSByZXR1cm4gc2l6ZSBvbmx5IGZvciBFRklfU1VDQ0VTUy4KPiA+
IC0tLQo+ID4gIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAyICsrCj4gPiAgMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwo+ID4gaW5k
ZXggMzZkZWEyOTMxLi4zMzQxNTY3NGMgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVy
L2VmaS9saW51eC5jCj4gPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCj4gPiBA
QCAtMzY1LDYgKzM2NSw4IEBAIGdydWJfZWZpX2luaXRyZF9sb2FkX2ZpbGUyIChncnViX2VmaV9s
b2FkX2ZpbGUyX3QgKnRoaXMsCj4gPgo+ID4gICAgaWYgKGdydWJfaW5pdHJkX2xvYWQgKCZpbml0
cmRfY3R4LCBidWZmZXIpKQo+ID4gICAgICBzdGF0dXMgPSBHUlVCX0VGSV9ERVZJQ0VfRVJST1I7
Cj4gPiArICBpZiAoc3RhdHVzID09IEdSVUJfRUZJX1NVQ0NFU1MpCj4KPiAiZWxzZSIgc2hvdWxk
IGJlIGVub3VnaCBoZXJlLi4uCj4KCkknbGwgZG8gaXQKCj4gPiArICAgICpidWZmZXJfc2l6ZSA9
IGluaXRyZF9zaXplOwo+Cj4gRGFuaWVsCgpGcmVkaWFubwoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
