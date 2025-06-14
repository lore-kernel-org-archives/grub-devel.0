Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8FA4C71141
	for <grub-devel@archiver.kernel.org>; Sat, 14 Jun 2025 09:08:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQMsS-0000wg-V8; Sat, 14 Jun 2025 05:08:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uQMsR-0000wT-8c
 for grub-devel@gnu.org; Sat, 14 Jun 2025 05:08:39 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uQMsP-0002ld-TY
 for grub-devel@gnu.org; Sat, 14 Jun 2025 05:08:39 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-607873cc6c4so5893147a12.1
 for <grub-devel@gnu.org>; Sat, 14 Jun 2025 02:08:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749892115; x=1750496915; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DqZSJDnXhiINYzWSb3f2RcmdH5BmVX81jfKlwBHu4+c=;
 b=Qj/xL5BO6GMcwCyljxI8gveCg7teoizKAO8tu/4ppryOk+o9HwTNsirw0vfI4AZ8X7
 k+Z7zWF5aiQ47FUyZETr2QYxPOWK/5J1VCWC/DURmaJ+U8vHDly5ZrofTQwioD2DczSs
 OrJAjEAB4ISyUdWop3MJXMSsCLb5RqM1fPe1kfM/xD6zVmCIkGspe2aBgqekOiAC+4wk
 1VxfVIFEBTEWTpqoHeyijUnZgpgaUZl+ATyr49JFGtbaFTr7we1sXoVwm0CHOrc05Nbo
 R4Zm171SkHKxy7ARg49CPvDj9pszcnrwx4Ygr9gZDrrMJrm/jtsRsj/wZAcnSBUD9jgV
 bGgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749892115; x=1750496915;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DqZSJDnXhiINYzWSb3f2RcmdH5BmVX81jfKlwBHu4+c=;
 b=UfBV1QVyM9+Bn8R4tS5LJSUi8MK4x6uiQe2qitzIAAqYonla1A3tl1kZ5UnEwBEe/c
 06Na+GHgQOybORQgCXwRLEg72a035AKVlv0UGBWcj1aq7eGbNzpa6KjwBu+1xmfWHOCF
 MUK1uCeMQMUr0Vqw9W8dlDk7DScI9mdUrQ/YTbjvdhPQNEStgF7iwGyz2MLeUFZg3gCX
 I8Zfqb2mToqz9NyH6fjfpEq2RiVYX21Zpm1Uk9RXJ4WMtVrlwLddudEq023WIpbxXURr
 uj/tvcq25vwxJ+GrWGmwWOBJcjeuYcbCV2odI9ICX7z8Jt/aJj1AGP0D8NF+LF67Q56T
 o9Lw==
X-Gm-Message-State: AOJu0Yzc4wO86vTW9EBzUUEEF51w0sHma1v8ZldcrJgmToo1ugCPXCbW
 mX6jiItE+QaFIxziRJYWoyJAWPC7aDTnNZ702IN5JhcU3t35pTaj8gx0GSvzF7IzjZnqT8HkneX
 wzsufI5SNc9GLLIBGONDMZcDcV4SRwZn+8I3GfftJJgTN
X-Gm-Gg: ASbGncvDEbqlYVQBuQKtkYVAsT/Ex2CmAGtz/CGl7l+9Xyr4FifF4Nncxi+QM/Rp7TD
 ik/n3f4ryJ6JDVGRIg9GyG64k68XcTdJKQDGdc8yX/IAO5sfi1JuAw8sc0RbDgL92IQA8AoifZu
 SRhtvuIacZED3AZCSztOC0CCW4C5mU/Q7M4DvXZelUqL+jCQ==
X-Google-Smtp-Source: AGHT+IEErqmmvKrxgEnecsWkqaJI8WO93gqsJzLQJHhot4WOrgy+SjvnwQVrCTM2+RlkCALl994zGq+vTGV+30ccgus=
X-Received: by 2002:a05:6402:358b:b0:604:efcc:bf5c with SMTP id
 4fb4d7f45d1cf-608c6de0100mr3517080a12.1.1749892114696; Sat, 14 Jun 2025
 02:08:34 -0700 (PDT)
MIME-Version: 1.0
References: <20250609172354.2158176-1-lsandova@redhat.com>
In-Reply-To: <20250609172354.2158176-1-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sat, 14 Jun 2025 05:07:57 -0400
X-Gm-Features: AX0GCFsjt3Xw9fEYJqnt5p5NW_NkLRTiQP4hCwo3VMUnJ1udrjQ5oj2xc7r4od8
Message-ID: <CAEg-Je_ZQG4NjDkgw71yBA0Z8UnfZsS-ZPpAgYuNhk130Mtdow@mail.gmail.com>
Subject: Re: [PATCH] Skip tests if required tools are not available
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x534.google.com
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

T24gTW9uLCBKdW4gOSwgMjAyNSBhdCAxOjI24oCvUE0gTGVvIFNhbmRvdmFsIHZpYSBHcnViLWRl
dmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gVGhlcmUgaXMgbm8gcmVhc29uIHRv
IGZhaWwgYSB0ZXN0IGlmIHRoZSByZXF1aXJlZCB0ZXN0aW5nIHRvb2wgaXMgbm90Cj4gcHJlc2Vu
dCBvbiB0aGUgc3lzdGVtLCBzbyBza2lwIHRoZSB0ZXN0IGluc3RlYWQgb2YgZmFpbGluZyBpdC4K
Pgo+IFNpZ25lZC1vZmYtYnk6IExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KCkxH
VE0uCgpSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgoKLS0gCuec
n+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkgb25lIHRydXRo
IQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
