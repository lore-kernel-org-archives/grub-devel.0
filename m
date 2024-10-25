Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41802D10399
	for <grub-devel@archiver.kernel.org>; Fri, 25 Oct 2024 01:38:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t49H0-0004VI-Hl; Thu, 24 Oct 2024 21:37:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Gx-0004Ur-Lq
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:37:51 -0400
Received: from mail-yb1-xb2c.google.com ([2607:f8b0:4864:20::b2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Gw-0000xN-2W
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:37:51 -0400
Received: by mail-yb1-xb2c.google.com with SMTP id
 3f1490d57ef6-e2903a48ef7so1752615276.2
 for <grub-devel@gnu.org>; Thu, 24 Oct 2024 18:37:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729820268; x=1730425068; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=i7NQBgUEAqyAm4nKdaRxcP/e0cSocVwCQqXz7l78yMA=;
 b=bHZqXGX6PjtxhRoy8NeQJHtJx/pELW/zy1wtpWl+B10XSEYK98qgtf3XeoEYc+ic+A
 QbKJTImltjBMix3/SwYOdrGbSxInjqjvuwyovbO7JCwa9MKXOZWdBEaZRm85pal7LWgI
 RiPL/BDQGIQ52GiKLZNWN/lQzk1+J/GvIJSXvsKO/demyH+tYLO9w6lxMw0glvNlZh73
 X3NTgGHJAV9zX9c4zmCfjXm+ciGVyKQQfuP+hUbNDEDxIrU2bymSwEPvx8t52jrPI6b6
 1lkq8vciTU6yKX80/ztEs2gZ7CFDrHXxvh0HmjQr6aEGLxsc/riJlxnGW9M94+Y7kcSa
 aFww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729820268; x=1730425068;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=i7NQBgUEAqyAm4nKdaRxcP/e0cSocVwCQqXz7l78yMA=;
 b=xIPaQ1hbGH7m0L0incy+kTG4Xh1oQYrCO82AQkCb+6nkg8uMCtjqVPOrMac9s4e7y0
 eVTxHMzcA6YXEOcLTMaHgM0PUsHTGbMsKCx3Hdg0hMGbHNKnxjjtJcZE9ufkb6cYHykb
 V8LLkdUumucr1bYtTd/dEAEJKxYRsz1V+85fYY2P8ESQ8bLtSmriOxZTXmYV4IWcAuBo
 BIKHvPJnXYLES/TAIbSWpPZ3ABpshHWUYe7CTNqP8o/SSns71Av32rZD8IyDH9EywMNg
 hkrhTVsB8C0xn0iYfuBk4aFuneJOvVG59fZzpwr6ywyBkz5hxGfvV4XK2AXsgRJzj1wa
 5CJw==
X-Gm-Message-State: AOJu0YzFMtfEOcQxEiIl44730j0CzcalmDifS0AbGgHNFuJVMz1BsByK
 zGDzN4Ug245senqQnWFTSi8rzWrY3KaKQnM53Wt9RaMsPiR2h/IFnmFOKaW5lYC4+dVrwcB4bNi
 ijeXRyxwlPUL3xf9Sb0c9YmWSlYg4Zyqn
X-Google-Smtp-Source: AGHT+IF0CfDSd2T+OjcSYDqZCjVRBFpd/oVzDIfWGNnj5C5Ez3W5bJMXMWd7J2xaTYgyRWXPV11lTSD+C4c96n5Dgak=
X-Received: by 2002:a05:690c:6403:b0:6e3:dbe8:f46e with SMTP id
 00721157ae682-6e7f0fdcbf4mr97930027b3.43.1729820268640; Thu, 24 Oct 2024
 18:37:48 -0700 (PDT)
MIME-Version: 1.0
References: <20241019132857.10004-1-adhamilt@gmail.com>
 <20241019132857.10004-2-adhamilt@gmail.com>
 <20241024171434.i7h5ov3bhuicxygk@tomti.i.net-space.pl>
In-Reply-To: <20241024171434.i7h5ov3bhuicxygk@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 24 Oct 2024 20:37:37 -0500
Message-ID: <CA+04=DbdFqpq+6zm5c4fU9devRZ3cVjU0pjkvbwSLUe2zmrr3A@mail.gmail.com>
Subject: Re: [PATCH v2 1/1] docs: Small Fixes for Network, Secure Boot, PXE
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2c;
 envelope-from=adhamilt@gmail.com; helo=mail-yb1-xb2c.google.com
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

VGhhbmsgeW91IGZvciB0aGUgcmV2aWV3IGFuZCBmZWVkYmFjaywgSSB3aWxsIHNlbmQgYSBjb3Jy
ZWN0ZWQgKHYzKQp2ZXJzaW9uIG9mIHRoaXMgcGF0Y2ggc2VyaWVzIHNob3J0bHkuCgoKVGhhbmtz
LApBbmRyZXcKCk9uIFRodSwgT2N0IDI0LCAyMDI0IGF0IDEyOjE04oCvUE0gRGFuaWVsIEtpcGVy
IDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPgo+IE9uIFNhdCwgT2N0IDE5LCAyMDI0IGF0
IDA4OjI4OjU3QU0gLTA1MDAsIEFuZHJldyBIYW1pbHRvbiB3cm90ZToKPiA+IENsb3NlczogaHR0
cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzU0NDgwCj4gPiBDbG9zZXM6IGh0dHBzOi8vc2F2
YW5uYWguZ251Lm9yZy9idWdzLz82MjAwNAo+ID4gQ2xvc2VzOiBodHRwczovL3NhdmFubmFoLmdu
dS5vcmcvYnVncy8/NjUxNTIKPgo+IHMvQ2xvc2VzL0ZpeGVzLwo+Cj4gPiBTaWduZWQtb2ZmLWJ5
OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KPgo+IFRoaXMgcGF0Y2ggZml4
IHRocmVlIHNlcGFyYXRlIGlzc3Vlcy4gUGxlYXNlIHNwbGl0IGl0IHRvIHRocmVlIHNlcGFyYXRl
cwo+IHBhdGNoZXMgdGhlbi4KPgo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
