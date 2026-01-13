Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 729C7D29DE4
	for <grub-devel@archiver.kernel.org>; Tue, 13 Jan 2026 08:05:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfZOL-0003UL-EA; Tue, 13 Jan 2026 03:04:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vfZOJ-0003TT-F3
 for grub-devel@gnu.org; Tue, 13 Jan 2026 03:04:39 -0500
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vfZOH-0002ot-Tf
 for grub-devel@gnu.org; Tue, 13 Jan 2026 03:04:39 -0500
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-64b9b0b4d5dso15255160a12.1
 for <grub-devel@gnu.org>; Tue, 13 Jan 2026 00:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1768291475; x=1768896275; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Spv4+OC637Twi49xNwDvfeQHcirN8ya7Mqu9QYH4lsA=;
 b=SuhppapHs5Zlxf9T7gAIGc66a+2tLMtScs2Z3da5Q2jMdVoBmh0jps7qwIEaeDasgg
 Mtt9+d9VLE//Wj7gQCgWx8ks/FXDSHULDmGoI62u8X7KkqeJ7Xb2q7dhAa8Ecs/I2uL9
 g8c+VPqCLL3HMhgQM+auIns6X5dZD46JSa+BkTXhNLaGcQqg4KKXMKk9LUHyS0DC2m5+
 iKAxmvgDa/+RuHYrecdkNefhsnA8XwGxJ8Je1aDhpMdJQscoWSBmkkRapQdcNRpCmG2P
 uk9ZThCoZVa/gRA/rtUFeVWxnjiHvn/vcTv9C/J+KpyTIDkEVpzGrfK59+HTMFymeX5v
 RQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768291475; x=1768896275;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Spv4+OC637Twi49xNwDvfeQHcirN8ya7Mqu9QYH4lsA=;
 b=TJLR6TC8hl6WcvAor1qtnk9Yi/18r/i/sd2DDDmAZxuZWWh8zPRUcKKo65T187zaIf
 SYSC8pz8VDgjVnDU0U58HvAZ/6b35Z33KlPyj8g6tHoJz+DfdK/n9a4+JkHZ4UHB+w+b
 vz29BFrtsn8LVNNCjWLwzafhTVRn86djEOidh4YRgvnhUyZbYoOQKaZOt0cWSOHWX2uh
 mBLS8VXvWogbgZZSLo06Vy8BzQ6wVT9IOJaJgyV6JIZ8Qam2ypd4NDPrpbReTTzZ6HaU
 BwgrEFp/7vWkDk+tKr7oFYNFJKoUJa7flztQoESrr4AdNPq9gF3InafQ4rX0XbX9putd
 39VA==
X-Gm-Message-State: AOJu0Ywvh7LFRhQASlsPOwkKRylIxPH5TylBiOcEyNHZj6zrEpexUsIN
 eF3I4pt/dFp39WQXwAr6BJAHjKGpj2PPAqs9viGD4p8W1K9WqcudJ0zPFeZb5IjsSxQ=
X-Gm-Gg: AY/fxX6Xyybmr5mwm4ehYgYPmqbL59gJrozrrad5mYHkin53cV/JZgceBgF9jHCgeq4
 SBHr0u0+dyqUA2gCUSUI0dZCyHG4FIkGU2Nl7ouOUmrkm19HnyMmxq2Ky/u5Olqwp20MTYjSsq9
 EH7Tuwt2NtlG2ncE/4XchLJA9l1Ul0g+gTk0hpUHZ47xw9SwpVQMpacb8SwqKa+mTkuHcveoSJ1
 vHSgZqGmTsOya9+UvapS15OuESrXtvh+leRQQQcwUQPS2bwxPC9gElvI0hetQuqnwMY8I383gAo
 Um9BgGXr9zbYvXk2I26CEpldpSePXWfRkHhCNg+VH2oafJDz87fYpNNo0oFu96RkwvF5U6YYZiK
 yoKJZMn1p1pJaTBZ2rvAV9FNR55jFO7V1MFgDiukMoD6PhKCRAUv1X06CT57WMu60TId0ytLkWi
 RQpcSGb7ml/1dftLixx35taLMCJGPaTA==
X-Google-Smtp-Source: AGHT+IHivfDamIa726yA9G/umb7V3QUMR8+EoiKslxhCdP1HkvcWvOWuWhGkiWbJIJNCSeFCttiWXQ==
X-Received: by 2002:a05:6402:27c8:b0:64b:5f4e:9e88 with SMTP id
 4fb4d7f45d1cf-65097e4d851mr15636413a12.21.1768291475374; 
 Tue, 13 Jan 2026 00:04:35 -0800 (PST)
Received: from localhost.localdomain ([85.187.230.180])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6507b9d51basm19488499a12.12.2026.01.13.00.04.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 13 Jan 2026 00:04:35 -0800 (PST)
To: dkiper@net-space.pl
Subject: [PATCH] configure: print a more helpful error if autoconf-archive is
 not installed
Date: Tue, 13 Jan 2026 10:04:22 +0200
Message-ID: <20260113080422.734272-1-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20260108155635.uzcu6qucu5p3pbwi@tomti.i.net-space.pl>
References: <20260108155635.uzcu6qucu5p3pbwi@tomti.i.net-space.pl>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=radoslav.kolev@suse.com; helo=mail-ed1-x529.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, grub-devel@gnu.org,
 adhamilt@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QmVjYXVzZSBhbiB1bmRlZmluZWQgbWFjcm8gcmVjZWl2ZXMgYW5vdGhlciBtYWNybyBhcyBwYXJh
bWV0ZXIgYXV0b2NvbmYKaXMgbm90IHNtYXJ0IGVub3VnaCB0byBwcm9kdWNlIGEgdXNlZnVsIGVy
cm9yIG1lc3NhZ2UuCgpTaWduZWQtb2ZmLWJ5OiBSYWRvc2xhdiBLb2xldiA8cmFkb3NsYXYua29s
ZXZAc3VzZS5jb20+Ci0tLQogY29uZmlndXJlLmFjIHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAz
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMK
aW5kZXggYTI4MmJmN2JmLi42YzY2YThlYTkgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysg
Yi9jb25maWd1cmUuYWMKQEAgLTE3OTIsNiArMTc5Miw5IEBAIExJQlM9IiIKICMgRGVmaW5lZCBp
biBhY2luY2x1ZGUubTQuCiBncnViX0FTTV9VU0NPUkUKIGdydWJfUFJPR19UQVJHRVRfQ0MKKyN0
aGUgZXJyb3IgbWVzc2FnZSBwcm9kdWNlZCBieSBhdXRvY29uZiBpZiBhdXRvY29uZi1hcmNoaXZl
IGlzIG5vdCBpbnN0YWxsZWQgaXMKKyNxdWl0ZSBtaXNsZWFkaW5nIGFuZCBub3QgdmVyeSBoZWxw
ZnVsLCBzbyB0cnkgcG9pbnQgcGVvcGxlIGluIHRoZSByaWdodCBkaXJlY3Rpb24KK200X2lmbmRl
ZihbQVhfQ0hFQ0tfTElOS19GTEFHXSwgW200X2ZhdGFsKFthdXRvY29uZi1hcmNoaXZlIGlzIG1p
c3NpbmcuIFlvdSBtdXN0IGluc3RhbGwgaXQgdG8gZ2VuZXJhdGUgdGhlIGNvbmZpZ3VyZSBzY3Jp
cHQuXSldKQogaWYgdGVzdCAieCRUQVJHRVRfQVBQTEVfTElOS0VSIiAhPSB4MSA7IHRoZW4KIEFY
X0NIRUNLX0xJTktfRkxBRyhbLVdsLC0taW1hZ2UtYmFzZSwweDQwMDAwMF0sCiAgICAgW1RBUkdF
VF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0taW1hZ2UtYmFzZSJdLAotLSAKMi41MS4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
