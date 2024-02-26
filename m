Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D246C48BF6
	for <grub-devel@archiver.kernel.org>; Mon, 26 Feb 2024 14:18:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rebC2-0006sw-7n; Mon, 26 Feb 2024 08:38:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rebC0-0006sU-Sl
 for grub-devel@gnu.org; Mon, 26 Feb 2024 08:38:52 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rebBz-0004gJ-9j
 for grub-devel@gnu.org; Mon, 26 Feb 2024 08:38:52 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2d22b8c6e0dso31515281fa.2
 for <grub-devel@gnu.org>; Mon, 26 Feb 2024 05:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1708954729; x=1709559529; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=E4+vyq4CaMY2ZHYy9gfL5Gs4qxK/ZKes+AROle8wQhM=;
 b=Ubxz4yaIAJkihZsnVd/DmXNFH/se0M0X7XNKa4IssotJhpho3jFp7GoCASm9co1EVG
 ppGvbu5aXBqjS+77kDdCjstrWC4u+m5pjcZNaGwIdbhUHUNY+L59CwItl8K0dX3HJJL+
 6fG/zN5udRys8AGICxz1EPjaNxxqTILOIAu+b/iRYYd7cYfVHyCxvUcoOvI9o/0WczH0
 VNj2XgLWWTTA1jRh5p+6BhH+39evH44e9zHNhwcWaymp6EWYoF3HkfNklKBfR33kw+by
 daDdFZOFL/EnOn858AA+mgDsEBnGbqJhbSzLYQ4L8reWWX2zSyQE6pxVKWJKahSJctmt
 lOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708954729; x=1709559529;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=E4+vyq4CaMY2ZHYy9gfL5Gs4qxK/ZKes+AROle8wQhM=;
 b=j0XkYst38Wq9e2nE72hZ/v4u2BRodCrKuTeF63vZyqjeYMO1wZXnnRpmQ98nzj6MNb
 +OmzyFZ2+fXeQguEF3d8vKW025B+RngctTnsHnKtfpiUleFpHiBbpgzFT1z31a3RWAlT
 TSCcHrhJ7sqqdrL7tjUXRHrJaclkHAStJiDADxG2HsKZ60sEg4+N4SXOX2sOjc+8LtbI
 yZTy3LLlMWXum0qj7G/e3H7s+joMpO3qwMvytCEjPzrxMfKDyj5fTuMDhISiMdOuJyse
 V9I+wmKBBxmwl7SNhEijWqdjTnPbKC1uDOHpwMlaurhbS1xCZg8Jq5dV+0JjaXh59I5f
 b/Tg==
X-Gm-Message-State: AOJu0YyDpgjA9tKU1bOimmmceaRDU3Nykh4jGOO3PD4FeyG21nzr+OVD
 eFYaaFeq/Cz1wC97sRDZTvEb+CDEUcPkoJfwg6XFNMLrsomes4LK904L2bg4LAQDCzOyS4tDVB0
 O8XpbCAIXKEdbeos635JdCGUvKYpU6TnoE3o=
X-Google-Smtp-Source: AGHT+IGPXfWx0foCuYAUVATpPpvhxmTNXxlMTYzYAacUaMbpxyZ5370f89ExBX8U4dXeUBzgYrQ0n6qmeZaU+bBKYuU=
X-Received: by 2002:a2e:a9a5:0:b0:2d2:3b6b:2d11 with SMTP id
 x37-20020a2ea9a5000000b002d23b6b2d11mr4905377ljq.8.1708954728677; Mon, 26 Feb
 2024 05:38:48 -0800 (PST)
MIME-Version: 1.0
References: <3de0a942-cf6d-45d6-b60e-031a09b15bb4@gmx.de>
In-Reply-To: <3de0a942-cf6d-45d6-b60e-031a09b15bb4@gmx.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 26 Feb 2024 16:38:36 +0300
Message-ID: <CAEaD8JOiknC_v86zm_OcFMwv=Og0nqnOnq0mZS-YkjUvpGJnbw@mail.gmail.com>
Subject: Re: Need help: alternative module inclusion - duplicate symbols
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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

WW91IGNhbiBhZGQgYSBkaXNwYXRjaGVyIHdoaWNoIHN3aXRjaGVzIGJldHdlZW4gMiBtb2R1bGVz
LiBFLmcuCnJlYWxfZG9fc3R1ZmYgKC4uLik7CmZha2VfZG9fc3R1ZmYoLi4uKTsKCnN0YXRpYyBp
bnQgKCpkb19zdHVmZikoIC4uLik7CkFuZCBzd2l0Y2ggcG9pbnRlciBiZXR3ZWVuIDIgaW1wbGVt
ZW50YXRpb25zLiBTZWUgdGVybWluYWwgb3V0cHV0IGFuZApncnViX3hwdXRzIGZvciBleGFtcGxl
cwoKT24gTW9uLCBGZWIgMjYsIDIwMjQgYXQgMTo1MeKAr1BNIE1pY2hhZWwgTGF3bmljayB2aWEg
R3J1Yi1kZXZlbAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+IEhpIGdyb3VwLAo+Cj4g
aG9wZSB5b3UgY2FuIGhlbHAgbWU6Cj4gSSBoYXZlIG1vZHVsZXMgcGNpX2ZwZ2EuYyBhbmQgcGNp
X2ZwZ2FfZW11bC5jIHdpdGggc2FtZSBmdW5jdGlvbnMgaW4KPiB0aGVtIGJ1dCBkaWZmZXJlbnQg
aW1wbGVtZW50YXRpb24sIG9uZSBmb3IgdGhlIHJlYWwgZGV2aWNlLCB0aGUgb3RoZXIKPiBvbmUg
aXMganVzdCBlbXVsYXRpbmcuCj4KPiBXaGF0IEkgbm93IHdhbnQgaXMgYmVpbmcgYWJsZSB0byBp
bmNsdWRlIG9uZSBvZiBib3RoIHZlcnNpb25zIHRocm91Z2gKPiBidWlsZCBjb21tYW5kLiBJIHN0
YXJ0ZWQgd2l0aCB0aGlzOgo+Cj4gTWFrZWZpbGUuY29yZS5kZWY6Cj4gLi4uCj4gbW9kdWxlID0g
ewo+ICAgbmFtZSA9IHBjaV9mcGdhOwo+ICAgY29tbW9uID0gc3RhcnRsaWIvYm9hcmQvcGNpX2Zw
Z2EuYzsKPiAgIGVuYWJsZSA9IGVmaTsKPiB9Owo+Cj4gbW9kdWxlID0gewo+ICAgbmFtZSA9IHBj
aV9mcGdhX2VtdWw7Cj4gICBjb21tb24gPSBzdGFydGxpYi9ib2FyZC9wY2lfZnBnYV9lbXVsLmM7
Cj4gICBlbmFibGUgPSBlZmk7Cj4gfTsKPiAuLi4KPgo+IGJ1dCB0aGVuIEkgZ2V0IGR1cGxpY2F0
ZSBzeW1ib2xzIGVycm9yIGV2ZW4gd2l0aG91dCBnaXZpbmcgcGNpX2ZwZ2Egb3IKPiBwY2lfZnBn
YV9lbXVsIG9uIHRoZSBidWlsZC4KPgo+IEZvciB1c2luZyBkaWZmZXJlbnQgcGFja2FnZXMgdGhh
biAnY29tbW9uJyBsaWtlIHRoaXMKPiBtb2R1bGUgPSB7Cj4gICBuYW1lID0gcGNpX2ZwZ2E7Cj4g
ICBwY2lfZnBnYSA9IHN0YXJ0bGliL2JvYXJkL3BjaV9mcGdhLmM7Cj4gICBlbmFibGUgPSBlZmk7
Cj4gfTsKPiBJIGNvdWxkIG5vdCBmaW5kIG1lYW5zIHRvIGdldCBwY2lfZnBnYSBpbmNsdWRlZC4K
Pgo+IFNhbWUgcHJvYmxlbSBpZiB0cnlpbmcgdG8gYXBwcm9hY2ggaXQgdmlhIGRpZmZlcmVudCBl
bmFibGUgZmxhZzogSG93IHRvIGRvPwo+Cj4gQ2FuIGFueWJvZHkgaGVscD8gSW4gZG9jcyBJIGNv
dWxkbid0IGZpbmQgdXNhYmxlIGhpbnRzLgo+Cj4gLS0KPiBLUgo+IE1pY2hhZWwKPgo+IF9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNv
ZGVyJyBTZXJiaW5lbmtvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
