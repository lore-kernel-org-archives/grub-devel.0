Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F1C0AC7EE2A
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:28:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQAX-00072I-5C; Wed, 25 Jun 2025 09:28:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQAV-000724-Rg
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:28:03 -0400
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQAT-0004LZ-TW
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:28:03 -0400
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-2ea83f382c3so831080fac.0
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:28:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858080; x=1751462880; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=v4eMjpMvH9cFcIv9qCr9yaUZPe8Tr2do3aihyEJiIe4=;
 b=STBiPcZJZpfFLOKkKeD5tGxwPBhSTgjhQi37GIYdBwb1iBwG/sdbQXwEtZXh1LlPTT
 padzwws8il0GL2N3Mnv+Rs7wyZr3m6VxfLtwjKr3BYrddLqp0mNzq0SwRQhOo6vOiZvi
 cMoJRqr68y/9jGICqPR8pwf6mR1TQ74ZS+5Pg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858080; x=1751462880;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=v4eMjpMvH9cFcIv9qCr9yaUZPe8Tr2do3aihyEJiIe4=;
 b=q2BsM93pMGN3eblcM59s3JL5LWPO3fmPU3/EoHJZKhpL7k2+Wsq2eKZHBiEQIR5LMX
 luSRCPe4WWUbw3tmRb1POjt2jVa8JQRH+c4T/F7mXotHVW9uIiM8BsuiMSliTFxAcntk
 9GqDCqtZpOS27762Xy7UKKQy7rZHNbA3ZjlAGiJtLOWZrAESdfOLdgDlhLIbumMWbP7k
 xTzTeeYXRieBc+w/yfSilMgo2LcSG44+mRKbZR4iVI+dNKwevkX1y6jHHjVQZa0OFsXc
 BF/Cf+a8dosDXJg/ZTSYhkY0zFGHpsyOrP9GGV4wFwwFJhBTCmyuvdO5FRe1AdNp916X
 twjg==
X-Gm-Message-State: AOJu0YyuJen793JgYGc1eKHXvaypjA/c3DKeSHxVD+sQWyx7xfwDnzE8
 idRDEk6aTpFPyfQjkLvZSv9McSWMMb0aIEXCoOyPjp2fQ5nZusfTH7jjjtuhZDO1e9Qsgm+lBtn
 Wtm3v1TFjsFc6GVSaSPB0TeglbdMtDC8EZH6ZjuwZT+vW/UmUjsXfu/4TIA==
X-Gm-Gg: ASbGnctK3S7XftU6UfKmvdsfI+Ng+HS283CtnE9K4MzEmHKhyN5/HDWpCxLb2+47U+0
 tTfAq/6Fp5qbkmwB8m9s2R6A4uaIAYdOr5q3jNqqjm8+CpGClZTiAZdL0jshQ1epoQUzxf1AWPA
 7uJk3RAGu5DcqZ9krBolxaB0i6FdD/FZ2p1f0ujuH1
X-Google-Smtp-Source: AGHT+IFH9M39TVhULPh2X3xR6mu0EiVvls7al90fCT1MEY/aOSO2c3aEqhz3dvAcZAakasBlULrnkD0OUtCoqKSPiVo=
X-Received: by 2002:a05:6871:42cd:b0:2d4:d820:6d82 with SMTP id
 586e51a60fabf-2efb2ca945fmr2055735fac.26.1750858075971; Wed, 25 Jun 2025
 06:27:55 -0700 (PDT)
MIME-Version: 1.0
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
 <20250625064229.17960-6-frediano.ziglio@cloud.com>
 <20250625124142.bw6yg5ciq545n6te@tomti.i.net-space.pl>
In-Reply-To: <20250625124142.bw6yg5ciq545n6te@tomti.i.net-space.pl>
Date: Wed, 25 Jun 2025 14:27:39 +0100
X-Gm-Features: Ac12FXzZ-iQGg7ePg8KHsR56tm4XMMl_VOoiNprf3qoVD6U6Ce-SymlovQ9QQYM
Message-ID: <CACHz=Zgq=Pz8vfQOgAbVqoEeYO+Pn4ArJ0xjMDnPq1GoAHZhsg@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] loader/efi/linux: Correctly terminate LoadOptions
 field
To: Daniel Kiper <dkiper@net-space.pl>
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
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMjUsIDIwMjUgYXQgMTo0MeKAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBJbiBnZW5lcmFsIHBhdGNoZXMgIzEsICMyLCAjNCBhbmQg
IzUgbWFrZSBzZW5zZSBmb3IgbWUuIFNvLCB5b3UgY2FuIGFkZAo+IG15IFJCIHRoZXJlLi4uCj4K
PiBPbiBXZWQsIEp1biAyNSwgMjAyNSBhdCAwNzo0MjoyN0FNICswMTAwLCBGcmVkaWFubyBaaWds
aW8gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBJZiBhIHNpbXBsZSBzdHJpbmcgZm9yIGFyZ3Vt
ZW50cyBhcmUgcGFzc2VkIGl0IHNob3VsZCBiZSBOVUwKPiA+IHRlcm1pbmF0ZWQuIFRoaXMgaXMg
dHJ1ZSBmb3Igb3RoZXIgY29kZSBidXQgbm90IGZvciAibGludXgiCj4gPiBjb21tYW5kLgo+ID4K
PiA+IFNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlvQGNsb3Vk
LmNvbT4KPiA+IC0tLQo+ID4gQ2hhbmdlcyBzaW5jZSB2MQo+ID4gLSByZW1vdmUgdXNlbGVzcyBh
c3NpZ25tZW50Lgo+ID4KPiA+IENoYW5nZXMgc2luY2UgdjIKPiA+IC0gc3BsaXQgY2hhbmdlczsK
PiA+IC0gY29ycmVjdCBzcGFjaW5nLgo+ID4gLS0tCj4gPiAgZ3J1Yi1jb3JlL2xvYWRlci9lZmkv
bGludXguYyB8IDIgKysKPiA+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCj4gPgo+
ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jCj4gPiBpbmRleCA5ZGY0OTE1MGUuLmU1MzU5MzQwOCAxMDA2NDQK
PiA+IC0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiA+ICsrKyBiL2dydWItY29y
ZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiA+IEBAIC0yMzEsNiArMjMxLDggQEAgZ3J1Yl9hcmNoX2Vm
aV9saW51eF9ib290X2ltYWdlIChncnViX2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCBj
aGFyICphcmdzKQo+ID4KPiA+ICAgIGxlbiA9IGdydWJfdXRmOF90b191dGYxNiAobG9hZGVkX2lt
YWdlLT5sb2FkX29wdGlvbnMsIGxlbiwKPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgKGdy
dWJfdWludDhfdCAqKSBhcmdzLCAoZ3J1Yl9zaXplX3QpIC0xLCBOVUxMKTsKPiA+ICsgIC8qIE5V
TCB0ZXJtaW5hdGUgKi8KPiA+ICsgICgoZ3J1Yl9lZmlfY2hhcjE2X3QgKikgbG9hZGVkX2ltYWdl
LT5sb2FkX29wdGlvbnMpW2xlbisrXSA9IDA7Cj4KPiBJdCBzZWVtcyB0byBtZSB0aGlzIGlzIGR1
ZSB0byBsYWNrIG9mIHRlcm1pbmF0aW9uIGluIHRoZSBlYXJsaWVyIEdSVUIgYXJncwo+IGNvcHku
IFNvLCBwcm9iYWJseSB0aGlzIHNob3VsZCBiZSBmaXhlZCB0aGVyZS4gZ3J1Yl9zdHJuY3B5KCkg
aW5zdGVhZCBvZgo+IGdydWJfbWVtY3B5KCk/IElmIHlvdSBkbyB0aGF0IHRoZW4gcHJvYmFibHkg
bXkgY29tbWVudCBmb3IgIzMgZG9lcyBub3QKPiBtYWtlIGEgbG90IG9mIHNlbnNlLgo+CgpJIHdv
dWxkIHNheSB0aGUgaXNzdWUgaXMgdGhhdCBncnViX3V0ZjhfdG9fdXRmMTYgaXMgbm90Ck5VTC10
ZXJtaW5hdGluZyB0aGUgc3RyaW5nLiBXZWxsLCBub3QgYW4gaXNzdWUgaXRzZWxmLCBqdXN0IHRo
YXQgaW4KdGhpcyBjYXNlIHdlIHdhbnQgdGhlIGJ1ZmZlciBOVUwtdGVybWluYXRlZC4KCj4gQW5k
IHBhdGNoIHNldCBtaXNzZXMgY292ZXIgbGV0dGVyLi4uCj4KCkRvaW5nIGl0LgoKPiBEYW5pZWwK
CkZyZWRpYW5vCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
