Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A79DD3DEA3
	for <grub-devel@archiver.kernel.org>; Fri, 18 Oct 2024 17:42:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1qzr-0002tS-1F; Fri, 18 Oct 2024 13:42:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t1qzm-0002q9-Ac
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:42:39 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t1qzk-0005Tt-7I
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:42:37 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-a9a156513a1so289348566b.0
 for <grub-devel@gnu.org>; Fri, 18 Oct 2024 10:42:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729273354; x=1729878154; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EdLPGRmGa3nQArEPhg0XLhxP8CkQH4nDr8UeE4r5Jes=;
 b=EU5OWMqhrHlN6b1CQEUCbFJO5Ihg292JKPaef6lK4HNFYRZXGGfUCYYT3owEvqdIvG
 LqHrTpsoQPRJ/TpP72HeMhIUfSfH0UuPqCT1f8a62FbDO2qAwUZ4FDMUhul5fsNcP13I
 EWdmlRrUTpWATS5TjvA45WztJ9UYADDrVdhslOShrE8MLGgSHYgrfCK+kPf02WhHT4jC
 zCZEwSS9lrXOSaqTVDr74/fQ7tlG/0ZJT1hYITBJx5zrHiFeoR4vk+01gGMal9jNTfXM
 94ZdUpZ5QgxbqFSTg94sSYudIgMvuJziLzS81oAWcUB9X/Pi0PRJhmEkP7FJ6Ln47ASo
 yEyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729273354; x=1729878154;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EdLPGRmGa3nQArEPhg0XLhxP8CkQH4nDr8UeE4r5Jes=;
 b=W0IrXOrJoFR8XIOPsm55619gH/iR89eMYcFkPHLrYMiDFqA9xhvuKBAkcZvXqP7PAD
 /5NjxYz4WI20/L9N9w+EvQeof2f3cQoQRVA8Qr97LwDbo4+QseLTZ3ZR9QDjifKxRFUx
 vD0u6Chv/RvCg7P0gAr4JpVDy5oiSS3eVppvGHxi/2DOGxtB2SpzIErvIHr0NTrrqRNm
 3h/o9nmGlN3cAoArM9Qc0DYVA4WMxGVlHOwyTWAglMnB3+iLU9UpGRXLUeq59v1A84JU
 6vVGraTcID3mwZRdI/IstXmztesnmhty2cxwT130xsd6WbptjFlJeU4X0Nl6KcNDbcN2
 rsjQ==
X-Gm-Message-State: AOJu0Yz4DpC6DUAaM9eKgVCatWih3eIh+fBNosYXBoaKoncoyaq1RNhm
 EH4lJVwM/26GyNd/uwT/CaXc4psJuI9Art9B3qrXxB8NT31t+BgDYISD9YHLVr98dIgbD/0Tl2j
 nGGGMp818i8C6lyqk7HoxxED9knKW9WTgzFc=
X-Google-Smtp-Source: AGHT+IFwvdExaxQdFA+mTCuws4CHCDNiyApjHXKQ5n7LQPvzrVi3uEBNqRa9GQyMDBPpuy7gKMcMxMmL1jLC6e+8B2c=
X-Received: by 2002:a17:906:f592:b0:a99:ff43:ca8f with SMTP id
 a640c23a62f3a-a9a6995d6camr261641766b.10.1729273354046; Fri, 18 Oct 2024
 10:42:34 -0700 (PDT)
MIME-Version: 1.0
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-7-lsandova@redhat.com>
 <CAEaD8JP3qateZVK-gnRGGnfBd0vgoXmE7deo_dsro_58oofnNw@mail.gmail.com>
In-Reply-To: <CAEaD8JP3qateZVK-gnRGGnfBd0vgoXmE7deo_dsro_58oofnNw@mail.gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 18 Oct 2024 13:41:57 -0400
Message-ID: <CAEg-Je9_pWwFjAk+b0NxhnmgBxJDzy35P1N-uwZ8=b0ezPJCmg@mail.gmail.com>
Subject: Re: [PATCH v3 22/29] btrfs: Add ability to boot from subvolumes
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x631.google.com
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

T24gRnJpLCBPY3QgMTgsIDIwMjQgYXQgMTozOeKAr1BNIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPgo+Cj4gTGUgbHVuLiAxNCBvY3Qu
IDIwMjQsIDIwOjEwLCBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhhdC5jb20+IGEgw6ljcml0
IDoKPj4KPj4gRnJvbTogSmVmZiBNYWhvbmV5IDxqZWZmbUBzdXNlLmNvbT4KPj4KPj4gVGhpcyBw
YXRjaCBhZGRzIHRoZSBhYmlsaXR5IHRvIHNwZWNpZnkgYSBkaWZmZXJlbnQgcm9vdCBvbiBhIGJ0
cmZzCj4+IGZpbGVzeXN0ZW0gdG9vIGJvb3QgZnJvbSBvdGhlciB0aGFuIHRoZSBkZWZhdWx0IG9u
ZS4KPgo+IERvZXMgaXQgbWFrZSBhdmFpbGFibGUgc29tZSBmaWxlcyB0aGF0IGFyZSBjdXJyZW50
bCB5IHVuYXZhaWxhYmxlPyBEbyB5b3UgaGF2ZSBhbiBleGFtcGxlPwoKVGhpcyBpcyBjdXJyZW50
bHkgaW4gdXNlIGJ5IG9wZW5TVVNFJ3MgYm9vdCB0byBzbmFwc2hvdCBtZXRob2QsIGFuZApwZW9w
bGUgYWxzbyBkbyB0aGlzIG9uIEZlZG9yYSBtYW51YWxseSBhcyB3ZSBwcm92aWRlIGFsbCB0aGUg
dG9vbHMgdG8KZG8gaXQuCgoKLS0gCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlz
LCB0aGVyZSdzIG9ubHkgb25lIHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
