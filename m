Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 871C9C48BF6
	for <grub-devel@archiver.kernel.org>; Thu, 29 Feb 2024 21:30:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfnyZ-00044O-1p; Thu, 29 Feb 2024 16:29:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rfnyW-00043p-Jm
 for grub-devel@gnu.org; Thu, 29 Feb 2024 16:29:56 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rfnyU-0003i4-Nz
 for grub-devel@gnu.org; Thu, 29 Feb 2024 16:29:56 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-60925c4235eso14892587b3.3
 for <grub-devel@gnu.org>; Thu, 29 Feb 2024 13:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1709242193;
 x=1709846993; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Z4hGqstH3+jo6dB5StlaOBxGz4d80bB2n13/A9y9dEw=;
 b=OTbE5oKJipkc2q3PoObzB4tvHZv9M5JmwdIV6xwSyjvuRHu5BOT6JeyQh5V4romReI
 wtfzaqQGQtGIEnzT6WNNU+005t80ohxaRO1LyIk8qp4EOxDGQ1xSwA8obhQE+AgqAsUy
 whsTQzeXdaMKu0HoUcpf4wQgwmuyvsgAo3Dr0lT6Y85DZYHxQR3cll/UZOn2AuqI4C0Y
 rsEbIVhbj102ZkI3rTv49VKOsbXHm4ofzGe6LaBn+bgQjFgYm7MC3YfeI5Jp84pt3GBl
 d1K96ndQBSzWAMyclC0lvV8KVyC5Xk1hunhatJQoMO5u8zVf9CiM6caHoso9L1c7Bm3K
 p4Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1709242193; x=1709846993;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Z4hGqstH3+jo6dB5StlaOBxGz4d80bB2n13/A9y9dEw=;
 b=a/+OsNXuQzdhHtxBP9msL7SspuU/kqw5Cc0ICxebhQcOA+qndeU8BxvmUxTdYnEIDY
 AjEAXzLuUatId658TS1ovxlTKffAjvdIwfIRDycGctEt9n5M1mfDeb2GletrLMEKGioR
 XdAbI/ysrBSnu9w0CVsrRzJ67eeVeq4FP+7HuipD69TIOWtf35FKR78+KRDazeRdYTSJ
 0EAcqQARw7Et2NEd2BvyDovSjzgzNZ1QyF6zC3UnvmoOJSlwJjpLtQVx+eA+jwSvxEkZ
 LmvpOfJgfJ5bdpHUZHHHylbp8voskJy4C9mlkfTXsM3yfiMjQioln+09H/E6dUMQRJjA
 BbGQ==
X-Gm-Message-State: AOJu0YyxqscQQdrG9n3eC/9UjtxU90vmVD3IGlBz6LbZk7LJBH7CEaOL
 T/fxCK4YZdTuEQxkbC7zN1ERz6MtUXNVbivbhQbaRMokdkSUF/BTqvzd/+Q47Q==
X-Google-Smtp-Source: AGHT+IF+/IAr89hPWST9sJuU+VpxeFP8e3LTAxModJw94AsC/65Tew632bEGsf6aJDmU5QyjasFjGw==
X-Received: by 2002:a0d:eb4c:0:b0:608:718c:c4e7 with SMTP id
 u73-20020a0deb4c000000b00608718cc4e7mr307278ywe.43.1709242192945; 
 Thu, 29 Feb 2024 13:29:52 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 w5-20020a81e345000000b006094ac70480sm616241ywl.51.2024.02.29.13.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Feb 2024 13:29:52 -0800 (PST)
Date: Thu, 29 Feb 2024 15:29:47 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Ard Biesheuvel
 <ardb@kernel.org>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2] efi: Fix stack protector issues
Message-ID: <20240229152947.2232d8b1@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JNxBZXw+reQUCatLRbRdtY6GdGB4bKfd1AS=MJdXi4U0w@mail.gmail.com>
References: <20240112174218.1076052-2-ardb+git@google.com>
 <CAEaD8JNxBZXw+reQUCatLRbRdtY6GdGB4bKfd1AS=MJdXi4U0w@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=development@efficientek.com; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCAxNyBKYW4gMjAyNCAwNjoxMDoyOSArMDMwMAoiVmxhZGltaXIgJ3BoY29kZXInIFNl
cmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IExvb2tzIGdvb2QuIEEgc21h
bGwgY29tbWVudCBpbmxpbmUKPiAKPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9tYWlu
LmMgYi9ncnViLWNvcmUva2Vybi9tYWluLmMKPiA+IGluZGV4IDczMWMwN2MyOS4uNWRiNTA0ZTZl
IDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gPiArKysgYi9ncnViLWNv
cmUva2Vybi9tYWluLmMKPiA+IEBAIC0yNjUsNiArMjY1LDExIEBAIHJlY2xhaW1fbW9kdWxlX3Nw
YWNlICh2b2lkKQo+ID4gIHZvaWQgX19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKPiA+ICBncnVi
X21haW4gKHZvaWQpCj4gPiAgewo+ID4gKyNpZmRlZiBHUlVCX1NUQUNLX1BST1RFQ1RPUgo+ID4g
KyAgLyogVGhpcyBjYWxsIGNhbiBvbmx5IGJlIG1hZGUgZnJvbSBhIGZ1bmN0aW9uIHRoYXQgZG9l
cyBub3QgcmV0dXJuLiAqLwo+IFBsZWFzZSBhZGQgYSBiaXQgb2YgcmVhc29uaW5nIGhlcmUgbm90
IGp1c3QgaW4gdGhlIGNvbW1pdCBtZXNzYWdlCgpJIHN1c3BlY3QgQXJkIGRpZG4ndCBzZWUgdGhp
cyBhcyBoZSB3YXNuJ3QgQ0MnZC4gSXQgd291bGQgYmUgZ29vZCB0bwpnZXQgdGhpcyBwYXRjaCBp
biAoc28gSSBjYW4gcmViYXNlIHNvbWUgb2xkIHNlcmllcyBhbmQgc3VibWl0IHRoZW0gdG8KdGhl
IGxpc3QpLiBEYW5pZWwgd291bGQgeW91IGFjY2VwdCB0aGlzIGFzIGlzPyBPciBBcmQgY2FuIHlv
dSB1cGRhdGUKdGhlIGNvbW1lbnQgaW4gdGhpcyBwYXRjaD8gTXkgcHJlZmVyZW5jZSBpcyBmb3Ig
YWRkaW5nIGRldGFpbHMgdG8gdGhlCmNvbW1lbnQsIGJ1dCBhcyBteSByZXZpZXcgc3VnZ2VzdHMg
SSdtIGZpbmUgd2l0aCBpdCBhcyBpcy4KCkdsZW5uCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
