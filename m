Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7547AC4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 21:59:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r07cy-00064h-Oa; Mon, 06 Nov 2023 16:59:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1r07cx-00063G-D9
 for grub-devel@gnu.org; Mon, 06 Nov 2023 16:59:23 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1r07cv-00052E-Tb
 for grub-devel@gnu.org; Mon, 06 Nov 2023 16:59:23 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-5b8f68ba4e5so3095007a12.1
 for <grub-devel@gnu.org>; Mon, 06 Nov 2023 13:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1699307960; x=1699912760; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=KPWNvGo5T0jgaCU2r35qJrX7it0brFGb1fYNVP0MOW8=;
 b=LXlYah2FYvMcvDe/BKgrI3pOFGHCCnchdmUumhcGix8hoTjZ1x5h3SFT6nY03CQOUW
 0ONf4L7rY0XD+tn4sLrz3ysD9M9RrXWLwCuqaWYIOkOxtjwvJ0wQrWaVJkHjP5rPl0eL
 m6GX/OpQYIiycdGbTlLwSq2m8RJ57URYtzHxtQB3zDiMI7RQaDUmyPC51/54eAA5Lpm0
 HZ5yaUpK7FK7qU8ry0gHX+E00jELp1BcDsLolefHDa9ZggaWmMaYWJN3ZYOlG1/39oYi
 T/nz5tYTdluKPykoPa/+65a+N2nbnqeSEnlee1jQM4UDB7qEofCk9smcfMoBApeAyHfu
 ECXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1699307960; x=1699912760;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=KPWNvGo5T0jgaCU2r35qJrX7it0brFGb1fYNVP0MOW8=;
 b=pOTghbpPpo6JGKcmFzZ+etZP/5E+6heKdX6cX1WdAEEMfql8ZeRRuLgLs/QBfePdxh
 Ub8//cMmUIjyP1c8ETFS3SaTlyyRoHD3X1UaW675n//gJM9W263wiwsg3GZNU23N4trx
 xBb8Pq5N6Tt/rKo7F+3NZ3W5mSb9HKSEJMqY/djyln0WkZx3p6sqTs6tn2h6m2SRQZzT
 plXJPw+taAUpbm89EKrT3sFtan9817IeBq3PXEqp67lEPQeK4anAt+kNX8MnKJqqrG9C
 nLZadsIa9R6J7knmfj6PXVNZ4eA1pTldcQKr11HHs9CVDEaQDjwKCeyJl+9BFlxfwZww
 IbEw==
X-Gm-Message-State: AOJu0Yx5iNEoR84YR8vU3RdFESkgjhydKEOJoKXoUaE91vZOZtAnvH3m
 sHTyNElQ0g0Z089nc+iPoLXDQfBj63tQ4h34SXjNq/5oNeL5zAQ/
X-Google-Smtp-Source: AGHT+IFj0HD/28vLG82qUO5sKRoRmbs7UcMCVZBbMoGZH1gYuwlqnUcM8Yisnd86qaOqgKMstVnP5w0+Lfh1wdQ7bQw=
X-Received: by 2002:a17:90b:fd7:b0:280:c576:31bc with SMTP id
 gd23-20020a17090b0fd700b00280c57631bcmr14236500pjb.32.1699307960448; Mon, 06
 Nov 2023 13:59:20 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JP5GAcjvk7g+sWOr+gRwZH16Mmd0Ar2wk=JvLtKczFozw@mail.gmail.com>
 <20231106174924.erii4stwkjaio5fa@tomti.i.net-space.pl>
In-Reply-To: <20231106174924.erii4stwkjaio5fa@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 6 Nov 2023 22:59:08 +0100
Message-ID: <CAEaD8JMr2OWbD6JWHVDtYuvv3KPXpP=LK4AvUfe9M1vjy0eKbA@mail.gmail.com>
Subject: Re: [PATCH 3/4] types: Split aligned and packed guids
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x52e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

PiBUaGVzZSBjYXN0cyBsb29rcyBzdHJhbmdlIGZvciBtZS4gQ291bGQgbm90IHdlIGNoYW5nZSB0
aGUgZnVuY3Rpb25zCj4gZGVjbGFyYXRpb25zIGluIHRoZSBncnViX2VmaV9ydW50aW1lX3NlcnZp
Y2VzPyBJZiBub3QgSSB0aGluayB0aGlzCj4gY2hhbmdlIHNob3VsZCBiZSBleHBsYWluZWQgaW4g
dGhlIGNvbW1pdCBtZXNzYWdlLgoKTmV3IGNvbW1pdCBtZXNzYWdlOgoKICAgIHR5cGVzOiBTcGxp
dCBhbGlnbmVkIGFuZCBwYWNrZWQgZ3VpZHMKCiAgICBPbiBpYTY0IGFsaWdubWVudCByZXF1aXJl
bWVudHMgYXJlIHN0cmljdC4gV2hlbiB3ZSBwYXNzIGEgcG9pbnRlciB0bwogICAgVVVJRCBpdCBu
ZWVkcyB0byBiZSBhdCBsZWFzdCA0LWJ5dGUgYWxpZ25lZCBvciBFRkkgd2lsbCBjcmFzaC4KICAg
IE9uIHRoZSBvdGhlciBoYW5kIGluIGRldmljZSBwYXRoIHRoZXJlIGlzIG5vIHBhZGRpbmcgZm9y
IFVVSUQsIHNvIHdlCiAgICBuZWVkIDIgdHlwZXMgaW4gb25lIGZvcm1vciBhbm90aGVyLiBNYWtl
IDQtYnl0ZSBhbGlnbmVkIGFuZCB1bmFsaWduZWQgdHlwZXMKCiAgICBUaGUgY29kZSBpcyBzdHJ1
Y3R1cmVkIGluIGEgd2F5IHRvIGFjY2VwdCB1bmFsaWduZWQgaW5wdXRzCiAgICBpbiBtb3N0IGNh
c2VzIGFuZCBzdXBwbHkgNC1ieXRlIGFsaWduZWQgb3V0cHV0cy4KCiAgICBFZmllbXUgY2FzZSBp
cyBhIGJpdCB1Z2x5IGJlY2F1c2UgdGhlcmUgaW5wdXRzIGFuZCBvdXRwdXRzIGFyZQogICAgcmV2
ZXJzZWQgYW5kIHNvIHdlIG5lZWQgY2FyZWZ1bCBjYXN0cyB0byBhY2NvdW50IGZvciB0aGlzCiAg
ICBpbnZlcnNpb24uCgogICAgU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhj
b2RlckBnbWFpbC5jb20+CgoKCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5l
bmtvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
