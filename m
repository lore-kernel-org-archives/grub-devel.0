Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4880C77B7F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 13:47:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uThVT-0005pR-Ob; Mon, 23 Jun 2025 09:46:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uThVS-0005pJ-Hn
 for grub-devel@gnu.org; Mon, 23 Jun 2025 09:46:42 -0400
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uThVP-0005WP-Cp
 for grub-devel@gnu.org; Mon, 23 Jun 2025 09:46:41 -0400
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-40791b6969bso2908262b6e.3
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 06:46:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1750686394; x=1751291194; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IRPEVcZUlML2ZmHIyDZg7tVtelwjVJUnIxLU/waBpDs=;
 b=jVKaRuj3F1laZwmiRTfzad6l0+PZdjsFVtzUfTMdZor1sH8DGdUvKh0NDyo072MBgU
 bpvJtjbiz7JCerqq6QrgGvSnIFRLJGpRGzMpBAl98mHgChP9Gl8F52kEiHBTJIiIyIKa
 D9BklLTitQHAx8RroMj4BRga3OGsvm+T8XDpc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750686394; x=1751291194;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IRPEVcZUlML2ZmHIyDZg7tVtelwjVJUnIxLU/waBpDs=;
 b=T1tei9XquYf5yvvDxyZMYqKAnxvEHKtf6rvPQIdOIryblcxnyOZG+yANzDunXMNI6J
 dIh8KKEvSHaMMzByn5MAvjY5aSsHsaPpb1Wq26JCJvH19va/+hRFZsEGKbna5wnoO6NR
 Li1q5cuRprJIy7hED4aWh4RkkkG/sRgH6iWX5zXl4J506RhrfmW3zd00NUwJoADwu4zJ
 YjT+qSm8wIbIcLDrYGfzsELzTWdvrTKdK52hEBlFjP+AFLR1DmDpwVmmev6b5iRQmunR
 E9pCKwwcUbTI/hFdditAFRmZX/FBMqrUF0XKYChonQs3sjFt1WoCM3p6a5emapWIDzAh
 QbFg==
X-Gm-Message-State: AOJu0YwjkhX/AQqEwlaiTw35xwBarzIUfTp7mAlxh23chxZkmrVfdNI0
 A1KboOB+0ba5qy9X081bR+OXFy5zVqFn6bTU7GAP/3tAdyOIafh0hbSaqxwqzNi6HEV4U37Dsmm
 Na1QIG7G9S3En8kG2+ydrlOLiQKayV6jRoxGNUk5nn1lSXJSp1C8rwA==
X-Gm-Gg: ASbGncs801EzeG/kaCInoZpodEPlFUZA+9jKjdBnay+zlKDsZgkVvc5Iai2M9Cu0UAj
 Tf8APSV0eID0d8sKzuiomCAhYANOMDK9KjRp2C7ZVV+0XBBycn2Tdb+9VsI0WHUl/qYCBY3Yju+
 6EiNkNs2WUlPDJToH402NQBTFLy1Bn9006V2g2+YXsdQ==
X-Google-Smtp-Source: AGHT+IG8X5+8+ckNhj8nlKr1wdOlq0iQ0qx9kyezrdXtAqZH3mVHkpD0TKDWahk1lpYmLoKB6hKBFNASmANl0hmftws=
X-Received: by 2002:a05:6808:2395:b0:406:765a:d99d with SMTP id
 5614622812f47-40ac6f5268cmr9430966b6e.3.1750686394409; Mon, 23 Jun 2025
 06:46:34 -0700 (PDT)
MIME-Version: 1.0
References: <20250623113244.129527-1-frediano.ziglio@cloud.com>
In-Reply-To: <20250623113244.129527-1-frediano.ziglio@cloud.com>
Date: Mon, 23 Jun 2025 14:46:22 +0100
X-Gm-Features: Ac12FXyX8MF5U9UAnz1L49MvGExW83JMkJ_sNxB4dZjDuyCac1TWI7-i6Flbz-w
Message-ID: <CAG7k0Er2wVD+yDGr=NhsQD1nzwQ=HW7=wmmKySQXCk338ms+xA@mail.gmail.com>
Subject: Re: [PATCH] loader/efi/linux: Correctly terminate LoadOptions field
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::234;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-oi1-x234.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdW4gMjMsIDIwMjUgYXQgMTI6MzPigK9QTSBGcmVkaWFubyBaaWdsaW8gdmlhIEdy
dWItZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4KPiBJZiBhIHNpbXBsZSBzdHJp
bmcgZm9yIGFyZ3VtZW50cyBhcmUgcGFzc2VkIGl0IHNob3VsZCBiZSBOVUwKPiB0ZXJtaW5hdGVk
LiBUaGlzIGlzIHRydWUgZm9yIG90aGVyIGNvZGUgYnV0IG5vdCBmb3IgImxpbnV4Igo+IGNvbW1h
bmQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0Bj
bG91ZC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA5ICsrKysr
LS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+
Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jCj4gaW5kZXggNzhlYTA3Y2E4Li5hZmRhNmVmOGYgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwo+ICsrKyBiL2dydWItY29yZS9sb2Fk
ZXIvZWZpL2xpbnV4LmMKPiBAQCAtMTkwLDcgKzE5MCw3IEBAIGdydWJfYXJjaF9lZmlfbGludXhf
Ym9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJn
cykKPiAgICBncnViX2VmaV9ib290X3NlcnZpY2VzX3QgKmI7Cj4gICAgZ3J1Yl9lZmlfc3RhdHVz
X3Qgc3RhdHVzOwo+ICAgIGdydWJfZWZpX2xvYWRlZF9pbWFnZV90ICpsb2FkZWRfaW1hZ2U7Cj4g
LSAgaW50IGxlbjsKPiArICBncnViX3NpemVfdCBsZW47Cj4KPiAgICBtZW1wYXRoID0gZ3J1Yl9t
YWxsb2MgKDIgKiBzaXplb2YgKGdydWJfZWZpX21lbW9yeV9tYXBwZWRfZGV2aWNlX3BhdGhfdCkp
Owo+ICAgIGlmICghbWVtcGF0aCkKPiBAQCAtMjMwLDkgKzIzMCwxMCBAQCBncnViX2FyY2hfZWZp
X2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNo
YXIgKmFyZ3MpCj4gICAgaWYgKCFsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucykKPiAgICAgIHJl
dHVybiBncnViX2Vycm5vOwo+Cj4gLSAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9
Cj4gLSAgICAyICogZ3J1Yl91dGY4X3RvX3V0ZjE2IChsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9u
cywgbGVuLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAoZ3J1Yl91aW50OF90ICopIGFy
Z3MsIGxlbiwgTlVMTCk7Cj4gKyAgbGVuID0gZ3J1Yl91dGY4X3RvX3V0ZjE2IChsb2FkZWRfaW1h
Z2UtPmxvYWRfb3B0aW9ucywgbGVuLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAoZ3J1
Yl91aW50OF90ICopIGFyZ3MsIChncnViX3NpemVfdCkgLTEsIE5VTEwpOwo+ICsgICgoZ3J1Yl9l
ZmlfY2hhcjE2X3QqKWxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zKVtsZW4rK10gPSAwOyAvKiBO
VUwgdGVybWluYXRlICovCj4gKyAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9IGxl
biAqIHNpemVvZiAoZ3J1Yl9lZmlfY2hhcjE2X3QpOwo+CgpBY2NvcmRpbmcgdG8gdGhlIGRlc2Ny
aXB0aW9uLCBncnViX3V0ZjhfdG9fdXRmMTYgbWF5IHJldHVybiAtMSB3aGljaAp3b3VsZCBiZSBh
IHByb2JsZW0gaGVyZSBzaW5jZSBpdCBpcyB0aGVuIHVzZWQgYXMgYW4gYXJyYXkgaW5kZXguCgpU
aGUgYXNzaWdubWVudCBvZiBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9uc19zaXplIGp1c3QgYWJv
dmUgKG91dCBvZiB0aGUKcGF0Y2ggY29udGV4dCkgc2VlbXMgdW5uZWNlc3Nhcnkgbm93LgoKUm9z
cwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
