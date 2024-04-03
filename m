Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 258ABCD128A
	for <grub-devel@archiver.kernel.org>; Wed,  3 Apr 2024 21:28:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rs89K-0003Jf-PW; Wed, 03 Apr 2024 17:28:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rs89H-0003JP-MW
 for grub-devel@gnu.org; Wed, 03 Apr 2024 17:27:59 -0400
Received: from mail-qv1-xf30.google.com ([2607:f8b0:4864:20::f30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rs89F-0006Jc-LK
 for grub-devel@gnu.org; Wed, 03 Apr 2024 17:27:59 -0400
Received: by mail-qv1-xf30.google.com with SMTP id
 6a1803df08f44-6962e6fbf60so1641276d6.1
 for <grub-devel@gnu.org>; Wed, 03 Apr 2024 14:27:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1712179675;
 x=1712784475; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=abSBeJ5Ku9XJVVhgJDKeZ3fHtAvwrCeUmk/xCLwL2w4=;
 b=vyrKmLSkbg0hx/SMvx6nzf/6r4f3jiWYdhXqoX8Gm/Ev/hEQxqvzDlWiR6IEVkKOOG
 OvXXGHfOGsz77DHSI/jW39YEnZdstn5biyFJdQCemcrPjTWGN9NWpgQOkI2ukO8aPUVT
 EKL4/dTUh1b4qGlRfoDDkKV4209x5BJvTyKt8WLrrMba/iaocwSTC1UoaWk/MHZFtrKg
 3bg3eoC14NIgi4YyYLlbpbneVVzEOhVfSzjluE4GkReh+xXgUq5D46O6NJ7ootIEbFp8
 gYUS8je5GsXclRA/kJ8ne3hrivH/psG2IgQiCtOJLZRcxRDvauptfFAZGay6WOo8m9EW
 UjGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712179675; x=1712784475;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=abSBeJ5Ku9XJVVhgJDKeZ3fHtAvwrCeUmk/xCLwL2w4=;
 b=dKpbHZXr+yP2jPPKCnnVqRCTp2NQHFNaXN03mME5EWXa85CswSqVHQYIn5z2bSp6T1
 y7v3y2cDzQhAdIQ+9kwnlwQrnbgQlvImB2o08OVDFe0yyfevoAJ6Yv2/nLioVPRZPjZc
 28eNH+7MH//3bLWq5wwZ5ys1HQfRSLw4mhdh0O5R8JY3AHdlWnMYpQxy58QCwiNG/rgf
 InJmgFMxa0giDOzU42NcibnqJQ6EaNa8sBqjS8Nzd1F+DNuKlKv/qlzI9SJJ/5064ciS
 i5SxUZMxAQdusiYD8/s52DdWjvZzn5NwVkCX/0bykRHGdPh2nGYgjrANuuAqfuKmYGfO
 v0JA==
X-Gm-Message-State: AOJu0YyOcEFJp6FXj2Zo2hSQzmCv0XVKbyiU9G5vy+ZT3xp9bCc5cLpr
 CBL0wP4Vpm2XvuL2E0CFYmbG6w6iEOEz9YNwlFMf+wrFCEFrz6M7LP6RGox4ZA==
X-Google-Smtp-Source: AGHT+IE5jWO7lg7zfjMZcE6ZllMJ07j5/qL5TI6zV5SeHgZuomKL5XoxWwsD4AEQLfsI2P6l4JUNzg==
X-Received: by 2002:a05:6214:5084:b0:699:2dcb:cac2 with SMTP id
 kk4-20020a056214508400b006992dcbcac2mr720755qvb.0.1712179675030; 
 Wed, 03 Apr 2024 14:27:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 gm13-20020a056214268d00b00696b1696633sm6740720qvb.109.2024.04.03.14.27.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Apr 2024 14:27:54 -0700 (PDT)
Date: Wed, 3 Apr 2024 16:27:39 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] STACK_PROTECTOR: Support symbols emitted by windows
 compiler
Message-ID: <20240403162739.0ba5b688@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JPpGcAaHa0ZpS_tifNDjbRBO6BOQzu135kh+MYq0eUVAA@mail.gmail.com>
References: <CAEaD8JPpGcAaHa0ZpS_tifNDjbRBO6BOQzu135kh+MYq0eUVAA@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f30;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf30.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gRnJpLCAxNSBNYXIgMjAyNCAyMTo0MzoyMiArMDMwMAoiVmxhZGltaXIgJ3BoY29kZXInIFNl
cmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IHN0YWNrIHByb3RlY3RvciBu
ZWVkcyBzeW1ib2xzIHdpdGgganVzdCBvbmUgdW5kZXJzY29yZSBpbiBDCj4gbmFtZSB1bmxpa2Ug
dW5peCB2YXJpYW50IHRoYXQgbmVlZHMgZG91YmxlIHVuZGVyc2NvcmUuCj4gU3VwcGx5IGJvdGgg
c3ltYm9scyBmb3Igc2ltcGxpY2l0eQo+IAo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJp
bmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IAoKSW5zdGVhZCBvZiBlc3NlbnRpYWxseSBkdXBs
aWNhdGluZyBzeW1ib2xzIGFuZCBjbHV0dGVyaW5nIHRoZSBjb2RlLiBXaHkKY2FuJ3Qgd2UgdXNl
IHRoZSBzYW1lIHRlY2huaXF1ZSBpbiBjb21taXQgYjBkYThkM2QzNSB3aGljaCB1c2VzIHRoZQps
aW5rZXIgdG8gZGVmaW5lIGFuIGFsaWFzIHN5bWJvbD8KCkdsZW5uCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
