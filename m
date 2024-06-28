Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92481C2BD09
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 11:57:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sNAEK-0000sc-Er; Fri, 28 Jun 2024 07:57:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sNAEE-0000ru-3p
 for grub-devel@gnu.org; Fri, 28 Jun 2024 07:57:23 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sNAEC-0001Um-4T
 for grub-devel@gnu.org; Fri, 28 Jun 2024 07:57:21 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2ebed33cb65so5289841fa.2
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 04:57:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1719575837; x=1720180637; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4qbKLf8xUIWrUP7RF2BrH3pzUNoB7PC0BBd4zGP09WA=;
 b=jiPMubzJ5oDeEkU6rrXo/fr3+CYxZCdKDRAM1sRBF1F023B6NRTDVkStTVqvw3e8CU
 YBBVkBCJBMu0B7XNNXjdBd93hd80fl0fDtub1cpbyEjOW9Omd8C9VTrTQaHN+E7BOTa8
 UyMvn2G4KDDYPddbKIDYrnOIEEG+RMVm1bRasdbdqRaIdwkjYLvm6nJ7qDzZOI0NMxvM
 4Qnno3zwtwj7G6lUYD3i+ea9IAdu8Ngf01Nd/Q4KL54mFbBMNhCogPkhMHZ7BjdyHw/G
 yhKcBg1tDHPh2juq2k5gbmHYxBTqMuiDjpiKGgJsbikd40VxO8nizAqUNZ/cvPtZ+TVD
 Lw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719575837; x=1720180637;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4qbKLf8xUIWrUP7RF2BrH3pzUNoB7PC0BBd4zGP09WA=;
 b=bUUU1L9ZA20xNRhJoDD/Jdt7c5alg2SObtO4aTkEeVkTwtK06bSJ0/GgbZlnQYCjZQ
 t4/s1NxCLkSHjgcR6jZHTuVIcj64i07BRxl1ifsoj0YEQBA/T0ndvp+e3joAi6G6Dziv
 L86TljpZ0C8wjQojd57Jxc9FVyP9m5lrJULzbYAFt9pUjlnxShO0O554qfmC35zIS/0U
 x8K/fLtXmoxueeGE7gGphJOABGLzVs6wegQVjjiKSdQ5VlsYviO7M16cRszayaukLYXl
 DtQ009f3tFHCYoD0tIqx4OrzgKZMFCbpJMocO+gLi8vgSZsAVsXVZ9StXdUQbl5wPo58
 hT8w==
X-Gm-Message-State: AOJu0YxLt697YryVizEUneb/DbMYfkjvwiSedNQrpV8RkTrBWCcUZT+7
 vpZRk7DuD0OfSD7FL2oU7eNuhB4lP1DPum7GPAqA82Juq1VApbBd44ZOVJiLsNAOfhBsuj1zwac
 gL9M2oG8BpZcUt/mI2kij//z/IrmQZWp++DkDOw==
X-Google-Smtp-Source: AGHT+IGKA/S+wIQUKcHJGmopEYNz0BZAEGN06ft9nT/8qHpaQ8qWl4qdLeDbKgO2iWeUUDOb5evQkZ9THGTiilQdIZw=
X-Received: by 2002:a2e:86cb:0:b0:2ec:1a8b:c377 with SMTP id
 38308e7fff4ca-2ec59310262mr119522041fa.5.1719575836647; Fri, 28 Jun 2024
 04:57:16 -0700 (PDT)
MIME-Version: 1.0
References: <20240628111334.485205-1-rmetrich@redhat.com>
In-Reply-To: <20240628111334.485205-1-rmetrich@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 28 Jun 2024 14:57:05 +0300
Message-ID: <CAEaD8JPwgUXjBAUQ=pgpWpRNZQPpPE30mFQjywU0yVMB7t=2mg@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] lsefi: fixed memory leaks
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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

UmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgoKT24g
RnJpLCBKdW4gMjgsIDIwMjQgYXQgMjoxNOKAr1BNIFJlbmF1ZCBNw6l0cmljaCA8cm1ldHJpY2hA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBTaWduZWQtb2ZmLWJ5OiBSZW5hdWQgTcOpdHJpY2ggPHJt
ZXRyaWNoQHJlZGhhdC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmku
YyB8IDQgKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2VmaS9sc2VmaS5jCj4gaW5kZXggN2I4MzE2ZDQxLi5iZGEyNWEzYTkgMTAwNjQ0Cj4gLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2VmaS9sc2VmaS5jCj4gQEAgLTEyNyw4ICsxMjcsMTIgQEAgZ3J1Yl9jbWRfbHNlZmkgKGdydWJf
Y29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gICAgICAgICAgICAgZ3J1
Yl9wcmludGYgKCIgICVwR1xuIiwgcHJvdG9jb2xzW2pdKTsKPiAgICAgICAgIH0KPgo+ICsgICAg
ICBpZiAocHJvdG9jb2xzKQo+ICsgICAgICAgZ3J1Yl9lZmlfZnJlZV9wb29sIChwcm90b2NvbHMp
Owo+ICAgICAgfQo+Cj4gKyAgZ3J1Yl9mcmVlIChoYW5kbGVzKTsKPiArCj4gICAgcmV0dXJuIDA7
Cj4gIH0KPgo+IC0tCj4gMi40NS4yCj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVs
QGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCgoKCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
