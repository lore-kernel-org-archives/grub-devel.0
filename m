Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57AD8CD128A
	for <grub-devel@archiver.kernel.org>; Wed,  3 Apr 2024 22:00:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rs8eS-00024c-3b; Wed, 03 Apr 2024 18:00:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rs8eQ-00024R-4E
 for grub-devel@gnu.org; Wed, 03 Apr 2024 18:00:10 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rs8eN-0006IJ-Vq
 for grub-devel@gnu.org; Wed, 03 Apr 2024 18:00:09 -0400
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-78c609a533eso127905585a.0
 for <grub-devel@gnu.org>; Wed, 03 Apr 2024 15:00:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1712181606;
 x=1712786406; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=R4BJOd5H24lsJhnupY5SRCgIy9TKcRl/5YgiJAKZQmc=;
 b=xzyMz0h++uz0yLS6b1bhUBO88VbpC5qHarWnZ0If2St0/q5gVATM1JtOZUeKCFs49F
 hTxg6OI4A1xxpTW/6IFf+bpEbZ8gxJBFKAvlaxS47KX8+0ZMWHoRzaLge4CS8Szpjf3c
 kmnVQC6KkZOeBn4FBIjmCND8kr9+TvfJm5SpdKMAHgv2fvrCUNeJZmEzAMxtdEpWB7VZ
 up1Kb87FDDHIVUC8MVg2+VE/SkWS2+D1JUxrlHRfQNx+huagoyfm/aBdOpMPKeGACQLl
 G0w9Ru2JxhtCSIW9lw+KJj546f6o/HZ3owyJB6jkxDGag7AyEj0E3vFuTe53PYcY1fIc
 3Pkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712181606; x=1712786406;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=R4BJOd5H24lsJhnupY5SRCgIy9TKcRl/5YgiJAKZQmc=;
 b=lVKjg5uJPZCOpOJ7hJ6MmXAIvVtF/C9oPNkJtpLs4ee4TvealbJ+ZRuD4Sibrq22ez
 M7TzlWXCs8xhBvM6v35jwql4M+9GuntJmSxURZfeieP8JhgoY3NqbN9gEV10Gh9LgNwz
 fMiFjsdcVKYSUS830jmMDiaVL+PKhS8/4XY0ciTfo2mwZNURIrssjZZ49s7H+3oZuO3y
 i5zEgiEC1VgGpadfcJ+qDXqHoP2nlXhO66gViGUa2b/qcB+r/vXYVE5JGo8XkTE3rfh9
 lR4UsFCJiaGNPx/3yuC9a5hV5EHI0V6yDjcDkcbBhE2p5Cb51E0cn7Oji4d4AuXLo7Y0
 LhVQ==
X-Gm-Message-State: AOJu0Yz8Fxmg3j9RuWGqChsoEY7NgsqzhWyZGb+31urf/F/4BwohUqvZ
 Sz8+Byt2OjKXZVO/vwPc36fL1PlAirM/FnsFV5w1LEZ6fMIeihECjTzkA7kNew==
X-Google-Smtp-Source: AGHT+IG7wCBvOIEs1SbICEzFJBaueRcoocfemI6DqMmZifp07pGUt6wE/BGTopHu3T1a9Wo1aqLKLw==
X-Received: by 2002:a05:622a:44d:b0:432:c8a8:7ba2 with SMTP id
 o13-20020a05622a044d00b00432c8a87ba2mr1546642qtx.6.1712181606554; 
 Wed, 03 Apr 2024 15:00:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 et16-20020a05622a4b1000b00430b385f721sm6928832qtb.15.2024.04.03.15.00.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Apr 2024 15:00:06 -0700 (PDT)
Date: Wed, 3 Apr 2024 16:59:57 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add commands for reading and writing raw bytes to CMOS
Message-ID: <20240403165957.058fb402@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JNkDWSxO+FA3SFsnWJZwLH5QZ48Axie0M4R-J0wKrNWsw@mail.gmail.com>
References: <CAEaD8JNkDWSxO+FA3SFsnWJZwLH5QZ48Axie0M4R-J0wKrNWsw@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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

T24gRnJpLCAxNSBNYXIgMjAyNCAyMjo0NTo1MyArMDMwMAoiVmxhZGltaXIgJ3BoY29kZXInIFNl
cmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFdpdGggc29tZSBjb3JlYm9v
dCBjb25maWdzIHNldHRpbmcgYSBieXRlIHRvIGEgbWFnaWMgdmFsdWUKPiBjaGFuZ2VzIGJlaGF2
aW91ciBvbiBuZXh0IGJvb3QuIFNldHRpbmcgYml0LWJ5LWJpdCBpcwo+IHBvc3NpYmxlIGJ1dCBu
b3QgY29udmVuaWVudC4gQWRkIGNtb3NyZWFkIGFuZCBjbW9zd3JpdGUgZm9yCj4gY29udmVuaWVu
Y2UuCj4gCj4gU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFp
bC5jb20+Cj4gCgpTbWFsbCBuaXQsIEkgdGhpbmsgaXRzIGN1c3RvbWFyeSB0byB1c2UgJy1zJyBp
biBjb21tYW5kcyBmb3Igc2V0dGluZwp2YXJpYWJsZXMuICctdicgd291bGQgaW50dWl0aXZlbHkg
YmUgZm9yIHZlcmJvc2l0eS4gQWxzbywgaXQgd291bGQgYmUKbmljZSBpZiB5b3UgcGVybWFuZW50
bHkgY29uZmlndXJlIHlvdXIgc3lzdGVtIHRvIHNlbmQgcGF0Y2hlcyBhcyBpbmxpbmUKYW5kIG5v
dCBhcyBhdHRhY2htZW50cy4gQXJlIHlvdSBub3QgdXNpbmcgZ2l0LXNlbmQ/CgpHbGVubgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
