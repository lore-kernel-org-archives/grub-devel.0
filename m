Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65E4AEE4987
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:42:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJr2-0002U8-70; Wed, 11 Sep 2024 05:41:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqz-0002E2-3Q
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:37 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqw-0006RQ-RU
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:36 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2f75c6ed397so45486341fa.2
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:41:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047692; x=1726652492; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZPKKAZXgbhgAA9fv3p8NwJuWyIt5uWpjcIV3B/e5Lgk=;
 b=MqSmKJ026+ukF5F+ai6nsrVpcMZw2PftiWanWSgtSnyo/eKxn+3upm1M4UHISiXMHO
 lfKgs6LyRjsAOefSBWLlmQvc4sIFOvhnvJ+vpyeLHX7XisLAObxK8JUdLKtOdt+g9kuA
 2iuVbRHigAvxzx5YkPpQKMZwAUrmQA/cpF9BA09mvekJgcPoHS+ti1j8ZkjH+I1NiBdH
 epODDEMoLEmaofQW3uehj4QTd/67VqcHr7D09uthaZhHtiK/N6+RkF8wO1P6yNw/syGK
 NQvQGMkfs7FeO8snwEw8qyse8bl+1LBc/aRSK+Dtw47If1tbfPIJDjvuFYDwLCPa5Tfq
 G8Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047692; x=1726652492;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ZPKKAZXgbhgAA9fv3p8NwJuWyIt5uWpjcIV3B/e5Lgk=;
 b=wW2hP2SaBYjQdzKUUDqdI95kM4ohhAsSrdP8VClp3q777KGLW1BYVnOr6sPueTQj1k
 hdVJeKL1/tKCXwvS3C+BeP7cUXn+4m7mQo+VtmNbcB/oImTmtz/sV/b43spB2dbZdr0Z
 yHZ0oH2wO22nqiC51a1M5/WVgzrfWwgxujmi6ZiwI11HkRysJmYwlgGtfS7EeFj4e6Ld
 NiziBmDy1AhdPYooM4uGR3yEff+eiJgyZPsHLJDRXXEzcx1dZ7Ki8M6C+f5HpCoL4czW
 fysDRf6ioE8gBbrHCboCHmU9HNGe9jEYZIlFZsaipikAJgoQV/4fThDmdtf7jrh5EW0Y
 tGfw==
X-Gm-Message-State: AOJu0YyeSWfql3aN4RyglEnlp9oSJxr1jKt723wZ9K2CK/x5oqq1jn/p
 N5Cazm9GG3C2b4IZ8r12un2vFtWALLSxi9KOh+n1uXpvrpat/Y6KrWYm/g==
X-Google-Smtp-Source: AGHT+IHPWKwmTJ+Sla8QK0guJsiymX1OuwRpSIL+Oy/sHVGBaWd5lmJuCfqYsgUstYM2m4b4bbl2Iw==
X-Received: by 2002:a2e:510a:0:b0:2f3:f193:d2d0 with SMTP id
 38308e7fff4ca-2f751f5f7f5mr94609361fa.33.1726047692532; 
 Wed, 11 Sep 2024 02:41:32 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f75c09a6acsm14708651fa.125.2024.09.11.02.41.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:41:32 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 5/8] efi/linux: Silence warning
Date: Wed, 11 Sep 2024 12:41:22 +0300
Message-Id: <20240911094125.1813-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911094125.1813-1-phcoder@gmail.com>
References: <20240911094125.1813-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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

LS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5j
IGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwppbmRleCBiZmJkOTVhZWUuLmJjYjM5YzQw
YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNv
cmUvbG9hZGVyL2VmaS9saW51eC5jCkBAIC01NSw2ICs1NSw3IEBAIHN0YXRpYyBib29sIGluaXRy
ZF91c2VfbG9hZGZpbGUyID0gZmFsc2U7CiBzdGF0aWMgZ3J1Yl9ndWlkX3QgbG9hZF9maWxlMl9n
dWlkID0gR1JVQl9FRklfTE9BRF9GSUxFMl9QUk9UT0NPTF9HVUlEOwogc3RhdGljIGdydWJfZ3Vp
ZF90IGRldmljZV9wYXRoX2d1aWQgPSBHUlVCX0VGSV9ERVZJQ0VfUEFUSF9HVUlEOwogCisjcHJh
Z21hIEdDQyBkaWFnbm9zdGljIGlnbm9yZWQgIi1XbWlzc2luZy1maWVsZC1pbml0aWFsaXplcnMi
CiBzdGF0aWMgaW5pdHJkX21lZGlhX2RldmljZV9wYXRoX3QgaW5pdHJkX2xmMl9kZXZpY2VfcGF0
aCA9IHsKICAgewogICAgIHsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
