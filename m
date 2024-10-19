Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6EB57D3C90B
	for <grub-devel@archiver.kernel.org>; Sat, 19 Oct 2024 13:09:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t29Cq-0002VK-5z; Sat, 19 Oct 2024 09:09:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t29Cm-0002V5-Jk
 for grub-devel@gnu.org; Sat, 19 Oct 2024 09:09:16 -0400
Received: from mail-yb1-xb2f.google.com ([2607:f8b0:4864:20::b2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t29Cl-0004Xw-2t
 for grub-devel@gnu.org; Sat, 19 Oct 2024 09:09:16 -0400
Received: by mail-yb1-xb2f.google.com with SMTP id
 3f1490d57ef6-e290200a560so2747226276.1
 for <grub-devel@gnu.org>; Sat, 19 Oct 2024 06:09:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729343353; x=1729948153; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zGf5NRaqkyGn4NVXxl6gB1nBCxuImuxK3lZK8qZdWpQ=;
 b=VQ09p13H20+5A2CcaxAlxCk4RmzCskMKCBMJ3GuQcWKWikASTDzlw1TwHHGdiKsqDL
 JDShauEhyY3u0Ar6tWfjSEgv+FAJ+By1+4eCDczsmWpjgeu1dMuzYIk5Gksw0Xp/kyT8
 54Di6Ay+49WYX88yjgHR6nR/5Ux4WhArrVKZutp/mEJ46mXpywS7DY8QvGSmGQQJTxv/
 E98wFDsqNBSzxKU4yP5uAhnDMs0XHxqCCrZEa4Y3rRvGf60DyWU+ySzaS/wj4Jh5ztku
 sKPJMsmxZ4RsmhUu87KOQNcPM6r0Ngzn0j2++MKEGaGE9auAfP/OaFJ28v6p3FS6ivFd
 5qSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729343353; x=1729948153;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zGf5NRaqkyGn4NVXxl6gB1nBCxuImuxK3lZK8qZdWpQ=;
 b=Ks6XBHrGq3FgmdFWJ6VtLhYI/f/edjnCP4Z7bcoMaYKPZQ3zxraVtYTOIe6D8a9duY
 HNEKRQyiW4Fx6VzG8h7W8KeDwIbnYmR6IPT7t9O0JuyuTloDz5Mml5lrass8lj1RO3CV
 j15WiorZCumh1ySw8C9R+eeOGbgUfCi1tDLxG2L0HhFRr8EeaErHsogtvtkSKnr4bHHt
 nLfzRe83uDdeRNTLIbqsGWz6HRLzd6sxNIJXJKBVp4J2cn6ZysbBD5zUtFEJTwhw3JRj
 5H2k0YDdU1TlUcB4dOFztrTq36JsyX+cEjesqO7HVJBFaA5JobefW21fgYAURMxv7rpG
 tUIg==
X-Gm-Message-State: AOJu0Yy7ZXUr+NgcstAbMla8TgBLNtgNiV6z4Ap5wKhK5RH0bmIVCE4s
 S+h09KX/V4uid6nFOFq2I9HCQlRJ3ajtQyPtiG2PpCpBRdyU7kLyklOhrkbEVDWnC0t1Xow5sR5
 vGq5WS0tM30fK0CfPFgJafWEXQS0=
X-Google-Smtp-Source: AGHT+IGZdmvi1EZEeF8UIPnPjI7PK/yTuVsfzXe73aLStK+W5Oxf6bHXEnIjzskxxZqZ4UnEj7qyWbyElOTpidX4YJE=
X-Received: by 2002:a05:690c:d:b0:6b2:6cd4:7f95 with SMTP id
 00721157ae682-6e5bfee6c09mr57336077b3.38.1729343353333; Sat, 19 Oct 2024
 06:09:13 -0700 (PDT)
MIME-Version: 1.0
References: <20240818162045.4318-1-adhamilt@gmail.com>
 <CA+04=DaTN=73V4OpLTcc4vcQjH1tzyNa98MA-9G5S4nTV_kjxQ@mail.gmail.com>
 <20241009130747.3w2pc5npf3wktfgo@tomti.i.net-space.pl>
In-Reply-To: <20241009130747.3w2pc5npf3wktfgo@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 19 Oct 2024 08:09:02 -0500
Message-ID: <CA+04=DZ6UwPL8aXpfH-uBR1EWhV=A1vm7bUwEeMaKERZdGzN2g@mail.gmail.com>
Subject: Re: [PATCH 0/1] docs: Small Fixes for Network, Secure Boot, PXE
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2f;
 envelope-from=adhamilt@gmail.com; helo=mail-yb1-xb2f.google.com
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

V2lsbCBkbywgc29ycnkgZm9yIHRoZSBkZWxheSAod2FzIG9uIHZhY2F0aW9uKSwgSSB3aWxsIHN1
Ym1pdCBhIHYyIHNob3J0bHkuCgpUaGFua3MsCkFuZHJldwoKT24gV2VkLCBPY3QgOSwgMjAyNCBh
dCA4OjA34oCvQU0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPgo+
IE9uIFRodSwgT2N0IDAzLCAyMDI0IGF0IDA5OjA1OjQ2QU0gLTA1MDAsIEFuZHJldyBIYW1pbHRv
biB3cm90ZToKPiA+IEFueSBmZWVkYmFjayBvbiB0aGlzPyBJZiBuZWVkZWQgYW5kIGNhbiBtYWtl
IGEgbmV3IHZlcnNpb24gYWdhaW5zdCBjdXJyZW50IG1haW4KPiA+IGJyYW5jaC4KPgo+IFllcywg
cGxlYXNlLi4uCj4KPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
