Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D716BCCD185
	for <grub-devel@archiver.kernel.org>; Fri, 10 Oct 2025 22:09:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v7LHh-0008IL-1e; Fri, 10 Oct 2025 18:08:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v7LHe-0008I0-Vt
 for grub-devel@gnu.org; Fri, 10 Oct 2025 18:08:19 -0400
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v7LHY-0008D8-9C
 for grub-devel@gnu.org; Fri, 10 Oct 2025 18:08:18 -0400
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-7c0dd405c38so1659556a34.0
 for <grub-devel@gnu.org>; Fri, 10 Oct 2025 15:08:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760134088; x=1760738888; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IfXZ5NkmUB/hZGnvpm4YVxkYcYm8J9sMr6yd8NyQnsY=;
 b=ZnvLiGLKP+kHqvgqc1qKwAE2YvSbjBBp2NLe4WzSyIdE9rE6eRkk0J2RhPk+pV5iED
 kxUtujqITIuw9trxyaWwuH+Q/0qjF5D6fQf8sjG7/VeJ6M2sKonNP40InE4R2zqWcrp8
 Sb0+lL9/WLljfPYsQh+IDlaGQa5ndgfBehEBKL5+LU9Mkuw+xliJBpK7VSGpYTe9B5EF
 wh0zo9sHgfVYINZWa3OqGQoUO8NQr7Nqk7i++pdMiw4WG8a+ry0vDSuX560hMh6d1Nae
 j/DwivuIe5IfV1H13c4CbVYdKwOpiu1Bkzy2SscrxExyCIyxmkXBLGEL/kqglX6A7GoP
 CbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760134088; x=1760738888;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IfXZ5NkmUB/hZGnvpm4YVxkYcYm8J9sMr6yd8NyQnsY=;
 b=C268vRMQy2ADgBwiSF3BpynEqrKaW0AUHGzdpxps8QfyQPC5dsoQznV0cacroukKrP
 ZgpwIYGXG1jDELXPo++Bi4Cz1ctOqEEzNSNmlTex4TzE9IsOKNMW9HSIDgJNEHOJxNio
 9z4a4cp+7nhXdN/Y+zFoLkqVarNHBFlL5tXN6KAKrDgeRf9i5TQSaWFPu9ICxsbJVf3H
 E7+LwJKC4m6iIgzeB3E3jEPunO9uyZFo5R4eSO98bdMmPOek5kRw9zMhmoFJz58g+4Vo
 wmXON+vsD/05TT7JgFAnhXZZrTF+pAgNGBwWexHytWTdN4/6Y1t5sLgRjh3Nz9UEtq1W
 vNLQ==
X-Gm-Message-State: AOJu0YwIOj/yXdyUd02+TZgZ9ndaMGJKtGnkAtApthpeR/VIdUw8ubO7
 EbBqvcDz56G0f/r0ZUOBStpDkuY9U3SyxrlFl+qRbWxPHPz0ZBH6C1O8om6HxuVFQPtDbjo8duD
 FbElqD3nyUbak722jEi4par9Gv/f6zN/EEPFtYFA=
X-Gm-Gg: ASbGncvt4YP4qL2V0H6DHBAR+rzbwgA0z+aqXoSWjil6RMMQ2m0Vko4VuBQcJQyyUsG
 cAwgcpgKxQ+ykGtFZ8UbmfwL9kQf1FRyt646wzqFbdhpI1vfnt3UWe+2H87caeZ3cSKX4yWlyVC
 7h3lSP8Z/FfO2LLY7B4W9fY5pkx+ahwultLFgzfdYWA3kur/DAUEbKpSh6Ow8VOj0a7tWt93qgB
 +8KyNwXRGkWh2HNSDLrWgDAoirnEYUiSXRhE0APU5nn5V5tb4/13l+ZWsWJdTZ5gyVbDdk=
X-Google-Smtp-Source: AGHT+IGJky294yHz5QfT2BkNvQgLMXITZ/TGIEHEpycgbumftwrFevVIxUKELLX5TaEc/+S6tIBWSgPmtw8oU9nDgS4=
X-Received: by 2002:a05:6830:67d9:b0:7bc:f74e:aa06 with SMTP id
 46e09a7af769-7c0df6bce29mr6988507a34.19.1760134088622; Fri, 10 Oct 2025
 15:08:08 -0700 (PDT)
MIME-Version: 1.0
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-2-mchang@suse.com>
In-Reply-To: <20251009071845.318828-2-mchang@suse.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 10 Oct 2025 18:07:32 -0400
X-Gm-Features: AS18NWA8okgNFzyPNirq1RUywBTmG-11QHWYeEBBRJKLPNZxjlhrFsrFHOmzKX8
Message-ID: <CAEg-Je-yo7ARUMwAAkYw_SgnhKd2GA77mjNbu=jbSNwbKdJ7Zw@mail.gmail.com>
Subject: Re: [PATCH v4 01/12] misc: add z length modifier support
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::332;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x332.google.com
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

T24gVGh1LCBPY3QgOSwgMjAyNSBhdCAzOjE44oCvQU0gTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPiB3cm90ZToKPgo+IEFkZCBzdXBwb3J0IGZvciB0aGUgJ3onIGxlbmd0aCBtb2RpZmll
ciBpbiB0aGUgcHJpbnRmIGNvZGUuIFRoaXMgYWxsb3dzCj4gcHJpbnRpbmcgb2Ygc2l6ZV90IGFu
ZCBzc2l6ZV90IHZhbHVlcyB1c2luZyAlenUsICV6ZCBhbmQgcmVsYXRlZAo+IGZvcm1hdHMuIFRo
ZSBwYXJzZXIgbWFwcyAneicgdG8gdGhlIGNvcnJlY3QgaW50ZWdlciB3aWR0aCBiYXNlZCBvbgo+
IHNpemVvZiAoc2l6ZV90KS4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFu
Z0BzdXNlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMjAgKysrKysrKysr
KysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKPgoKTG9va3Mg
Z29vZC4KClJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5jb20+CgoKLS0g
Cuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkgb25lIHRy
dXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
