Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D419C71141
	for <grub-devel@archiver.kernel.org>; Sat, 14 Jun 2025 09:12:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQMw0-0001cS-8G; Sat, 14 Jun 2025 05:12:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uQMvz-0001c4-1e
 for grub-devel@gnu.org; Sat, 14 Jun 2025 05:12:19 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uQMvx-0003EU-Gv
 for grub-devel@gnu.org; Sat, 14 Jun 2025 05:12:18 -0400
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-607b59b447bso5031408a12.1
 for <grub-devel@gnu.org>; Sat, 14 Jun 2025 02:12:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749892335; x=1750497135; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mm3/8Q0QyvJZNcnIdyMY+TgG0eDeTkFpLdhegAG+wg8=;
 b=UoS6MtGWDMw8cXiPttIy9XGQDNpPnAU8TtDhGD2zKDuYdt3jUoySEVePV+LQy5y/Wu
 DEWEKsNzd0Exd3YhMdvxmts5BH1Wibn+y+KD7qATJa90OQmsnkVgLUUi/ExhR/48MBwm
 gNGwIcbzc2hejxbwomOeiV6sf1sWqxto2AXaVWGX6HmY/mJ4xM4DVyaUHS4MJwgCUe66
 5IU2FQTy0CLCI5kN/b+xNob6iD/HHTqD4O4Q3Kg8be/vOxA8tgFYhq71JKzLhN5PnAon
 cvsnYqs/PX8/0dv8j0O/aO5GyUKQDXaxP71UqiwBcsf4YcHVJBSFvIPceB3DJ+cotbpn
 fkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749892335; x=1750497135;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mm3/8Q0QyvJZNcnIdyMY+TgG0eDeTkFpLdhegAG+wg8=;
 b=j1RArWbPHtUGx5hNGdkh9tzNlDeHBrH88zlxt+4MhA6awiCE9vznqQs4bx5vLdY7KL
 eAm91T/CFi3Ftk0nz0TZF5dR1st4IZiwQXX2aG/13HYQK+WL0pTzdSJO9L0uIz7/VKJU
 CeZpPOTUPuggJrkxaw6B6b+TFpCF7Xt6w37zYam2I+Ih/M9XYchyYXcVfqWLEotYlaON
 MugQQZQ3YSJB1lODACX4z5TBYYj90UseFRZBf5YCyCyo3X4C+7BvdGJSDn80I0bzu7na
 3OWqEH4F9HMXPCP0cFp1iVaVjcsE38lsdb7dop+dT2+U4hszDDriIgO2TB3m6pi4s1j1
 QMsw==
X-Gm-Message-State: AOJu0YxmZilNDdb5xivki0JYmZL74Tf+82a7qcrQ+OlX9OHHi5Dj/7+E
 J1jk3vCdyp+1qMNC575nBSPFJoq8joV5eKORIpv8OtZ7nnWYKTut4ihFhUqnzL8ef0K7MMoM8T+
 +l3Ar/vd74TdmF1BCkekHob1X+nRJfMfs2EXVtLCw9SqF
X-Gm-Gg: ASbGnctgJw5vpp1l+StPy2tdBJD5CIpq2w1blvmwevEME3GF4wVbo4vC45BDvGM0cEV
 Yx/jd/PWGt+rxozjStK1PjHPLt0GHFdJ68EpOlQLp7jSmsbkRbDEG2bUW86A5JxmPgDDPZAev5r
 XuOP2iUE7bUbI+KniLEbtopO3SKLLRMwIF5ZAfkYqmoZ5x2w==
X-Google-Smtp-Source: AGHT+IHiUkRg8HlT7VGTytp2g04gbDREwi7W9Vk8PbVd3UH5hGC9vrl/H4hV0C0DiSrtQYkXD2zB/aghUZgt4iDINuQ=
X-Received: by 2002:a17:906:9f89:b0:ad8:89f8:3f66 with SMTP id
 a640c23a62f3a-adfad3261ebmr183608466b.21.1749892335342; Sat, 14 Jun 2025
 02:12:15 -0700 (PDT)
MIME-Version: 1.0
References: <20250527193617.71892-1-khaliidcaliy@gmail.com>
 <CAEaD8JPYzk8Yg3qXUA1NMq8sX5LCpFK-TSCwEVTJM=mgn5WU6g@mail.gmail.com>
In-Reply-To: <CAEaD8JPYzk8Yg3qXUA1NMq8sX5LCpFK-TSCwEVTJM=mgn5WU6g@mail.gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sat, 14 Jun 2025 05:11:38 -0400
X-Gm-Features: AX0GCFvAPjAj5xjoCzyFTwHXECftlQ6PPwz4EFAvJHOB7fofK7k1EX23QsTxU74
Message-ID: <CAEg-Je9f9iFOMUSwA1R2xsr4uy1Su5f6v1wy7ELOo_HT7ucSXA@mail.gmail.com>
Subject: Re: [RFC Discussion] Proposing an Unstable Repository for GRUB
 Development
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x530.google.com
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

T24gVHVlLCBNYXkgMjcsIDIwMjUgYXQgMzo1N+KAr1BNIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBJIGFwcHJlY2lhdGUgeW91ciBj
b25jZXJuIGFib3V0IHBhY2Ugb2YgZGV2ZWxvcG1lbnQgYW5kIHNoYXJlIHRoZW0uIEhvd2V2ZXIg
bWFpbnRhaW5pbmcgd2hhdCBpcyBlZmZlY3RpdmVseSAyIHZlcnNpb25zIGlzIHR3aWNlIGFzIG11
Y2ggZWZmb3J0IGFuZCB3b3VsZCBvbmx5IHNsb3cgZG93biBib3RoIHZlcnNpb25zLgo+IFdlIGFy
ZSBhbHJlYWR5IGRpc2N1c3NpbmcgYW1vbmcgbWFpbnRhaW5lcnMgaG93IHdlIGNhbiBpbXByb3Zl
IHRoZSBzdGF0ZSBvZiBhZmZhaXJzIGJ1dCBkb24ndCBoYXZlIGFueXRoaW5nIHJlYWR5IGZvciBh
bm5vdW5jZW1lbnQuCj4KCklzIHRoZXJlIHNvbWV3aGVyZSB0aGUgcmVzdCBvZiB1cyBzdGFrZWhv
bGRlcnMgY2FuIHBhcnRpY2lwYXRlIGluIHRoaXMKZGlzY3Vzc2lvbj8gQXMgYSBkZXZlbG9wZXIg
b2YgaW1hZ2UgYnVpbGQgdG9vbHMgKGtpd2ksIGxpdmVjZC10b29scywKZXRjLikgdGhhdCBuZWVk
IHRvIGludGVyZmFjZSB3aXRoIEdSVUIsIEkgYW0gaGlnaGx5IGludGVyZXN0ZWQgaW4KdGhpcy4K
CgoKCi0tCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkg
b25lIHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
