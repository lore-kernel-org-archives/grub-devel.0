Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98C60C67861
	for <grub-devel@archiver.kernel.org>; Sat,  6 Apr 2024 19:13:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rtBTT-0005WF-IP; Sat, 06 Apr 2024 15:13:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rtBTR-0005W3-Pg
 for grub-devel@gnu.org; Sat, 06 Apr 2024 15:13:09 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rtBTQ-0000AF-48
 for grub-devel@gnu.org; Sat, 06 Apr 2024 15:13:09 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2d485886545so57673111fa.2
 for <grub-devel@gnu.org>; Sat, 06 Apr 2024 12:13:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1712430786; x=1713035586; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=cocwlIA3bnmWdMRAGgssG1jtEBnvPN3jpk8SLvUHVbY=;
 b=PkyiE6iifVKjQI7lxHyHHAwOcLd15umqE8RfpDUKYj6YaZm4HSGq1Cpl07Cw05pGeF
 3tid6eWNEeCiAk/2SjF2Dm1KHbrIOjd5W1Y0dR9tkty47unsn1aT+zWutilvQusFRRuM
 O1t9T7ZAOj9pg7p79sB+uzHlQmUAzcgwKMLPwYRcZUx0rCcVSM20EQ2wmxi0Ooct5wNd
 9JyuTMLCcYm3cynlBcaJGnQdFuiOwM7YCzCWT2ffEuKC4pUueEkSyJf0muIuE6WsFjs4
 EoFD8LpyJUdVyMqekF/oXZch4fLPnie6oXGXRYLD+udhzoJW4mEfY+nszJ7adi1orCAU
 CQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712430786; x=1713035586;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=cocwlIA3bnmWdMRAGgssG1jtEBnvPN3jpk8SLvUHVbY=;
 b=trdmAVkyCbQPg/A9HjqSnWYKiPIPNwhljYGNAH+qDOESxjjfzasPwvqGu8Zk9wvCsE
 dWJQyCSiNYuqPYd4aAuipYq7nhV64x0jW4KT4eL4lDGaz+7cx8XoKnUBV58xfQuI8+r2
 7kzT6/aTWh3eKsLF6TiQYVr3xShbQ/z65bpwI2owa04hlmrBIg0fRJ7lMBxZq0d4pbq+
 6CzjlUwClQCPoC2thqlNyPyLYjxlG6OJ7WUVaBc/M1377Zn71rhdV2kCimAd9QggL4Qq
 lEAZy6hhn0a/gBnLuHVGWVxQEfuA7ACKk97oD/F1+tsIp4ba1b+UPCn34JT6HOvj2g9A
 Gi5A==
X-Gm-Message-State: AOJu0Yxj5ongu9J+NDB+FJtv5XO/h+wjEHSC/XtrIbqh3ftBM1ALuQGo
 8G7VxTgEPImw9x1Asgx/LeLjGma3UEpdC3ylzGHn4v/MIlWYRJQCIPgm0NE4RdNB8WeB9qbOfl3
 ERuunh3PeCwMeALXySFMNeOH44qk2WybWeir1dw==
X-Google-Smtp-Source: AGHT+IHhDyE4JDgT5sgIDvTdSeWXXCgmOa3HGJIcP0xZJP8Z8ZgY/0aYacxpZLFmArCe49cB9lu0DWLwerlKWnrPXoM=
X-Received: by 2002:a2e:a684:0:b0:2d5:bfe4:4ebe with SMTP id
 q4-20020a2ea684000000b002d5bfe44ebemr4117952lje.30.1712430785709; Sat, 06 Apr
 2024 12:13:05 -0700 (PDT)
MIME-Version: 1.0
References: <001701da878d$def9eaf0$9cedc0d0$@gmail.com>
In-Reply-To: <001701da878d$def9eaf0$9cedc0d0$@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 6 Apr 2024 22:12:53 +0300
Message-ID: <CAEaD8JMqbN+FuD0VRmQPdAZXG8uPnAM3cXPSk0FZ2i_z+GxApw@mail.gmail.com>
Subject: Re: New italian language for Grub 2.00-pre1 - 2.06-pre2 - 2.12-rc1
To: bovirus@gmail.com
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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

U29ycnkgYnV0IHdlIGRvbid0IG1hbmFnZSB0cmFuc2xhdGlvbiByZXBvc2l0b3J5LiBQbGVhc2Ug
Y29udGFjdAp0cmFuc2xhdGlvbnByb2plY3QuIGh0dHBzOi8vdHJhbnNsYXRpb25wcm9qZWN0Lm9y
Zy90ZWFtL2l0Lmh0bWwKCk9uIEZyaSwgQXByIDUsIDIwMjQgYXQgMTA6MTjigK9QTSBib3ZpcnVz
IChnbWFpbCkgPGJvdmlydXNAZ21haWwuY29tPiB3cm90ZToKPgo+IEhJLgo+Cj4KPiBBdHRhY2hl
ZAo+Cj4KPgo+IEl0YWxpYW4gdHJhbnNsYXRpb24gZm9yIGdydWIgMi4wNi1wcmUxIC0gVHJhbnNs
YXRlZCAxMDAlCj4KPiBJdGFsaWFuIHRyYW5zbGF0aW9uIGZvciBncnViIDIuMDYtcHJlMiAtIFRy
YW5zbGF0ZWQgMTAwJQo+Cj4gSXRhbGlhbiB0cmFuc2xhdGlvbiBmb3IgZ3J1YiAyLjEyLXJjMSAt
IFRyYW5zbGF0ZWQgMTAwJQo+Cj4KPgo+IFBsZWFzZSB1cGRhdGUgaW4gbGFuZ3VhZ2UgcmVwb3Np
dG9yeS4KPgo+Cj4KPiBUaGFua3MuCj4KPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2
ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwKCgoKLS0gClJlZ2FyZHMKVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
