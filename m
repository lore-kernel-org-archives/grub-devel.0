Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4024EE4983
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:40:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoL-0004yG-Dk; Wed, 11 Sep 2024 05:38:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoJ-0004rq-Rw
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:51 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoI-00061Z-8I
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:51 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2f75f116d11so47841111fa.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:38:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047528; x=1726652328; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EST2cbkSHg6Z6Qo+NLddA4e/9rFM88aLAXI8eh7/TVU=;
 b=nVFBGG9oWgIRJ7kiDnvNyF6yC9Zli8UjIzCzI0nZaxcV7Rki3hkfnlLxRObigfPmH6
 5ycaf1T/59KuMRhiy8dcudHAvz3/W85URHM37ZbhZKA6CAcfl7Y5wW/CBtRrQWFdNGlP
 0+fg8IWsJG0YPbC32hDsM16xEr1dySCP8RTlqMnehvq/RBSYEPunllOrxlni2T5aSElj
 dXSdFR79/NQqu+sSW7OPWHLwwfSudkNNldzW34TPjLVOoZKGymERbu0IuhRPB5JXPUxg
 0j3jX9bH/hXgl/J0NBqEJQMWo5n69HgbbzjsppjI9Hk9DIxwcITq97/zff6qT5DGrJpU
 X6rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047528; x=1726652328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EST2cbkSHg6Z6Qo+NLddA4e/9rFM88aLAXI8eh7/TVU=;
 b=NzbXWyTC4Ua8bEOUS2yDTEEMhrM0JTJJ7TmBjDRfA2sbUOpZebs/pAppD1x697Zesq
 cDYgb9gUT59izplO1M0MjCrOUsHBSn3bLGWl27zgFG4ho8fP2HG8F9V8pFuw2gf2QXEW
 n52974I7eI9Tpg0xj25CxrtLdgwnZN0dlCj3MhcT+uO5ij5ADcfnvG+pZxV8/hOz88zd
 0lrB0ypwCtUTh7Hy8iaGz1KgvEeRl+1czw6vzpSZzaJQ1oTH6cXr+qrfG7ieI7w2pDsP
 v2uCycTzJNKaPz5VhUyXsf8/ugjjF0yMf4JFCYHS2yzhoDxSwjG/uCxR6S+JNO4jo0Xz
 +JXw==
X-Gm-Message-State: AOJu0Ywyt9nAw0AwQxEy9HSfhpgbJzT0yzKxlnmiAdQkPXbszq0luLoI
 DIoDLEcJybi5fv7BHm8m/pF8KQw79HYBC+7x6/cXSnH6yWSkyx9xl5He5A==
X-Google-Smtp-Source: AGHT+IETeuReRJQjbkztWwkvf+pZsANMSpaVpkM+QId9CPdJr4r32VnAthRjLKmjLBwlEbEWP8rvmg==
X-Received: by 2002:a05:651c:1546:b0:2f7:5b47:ac1f with SMTP id
 38308e7fff4ca-2f75b47aee9mr81516921fa.29.1726047527433; 
 Wed, 11 Sep 2024 02:38:47 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f75bfe7f08sm14845191fa.16.2024.09.11.02.38.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:46 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/9] grub-shell: Support Fedora path for ovmf32
Date: Wed, 11 Sep 2024 12:37:28 +0300
Message-Id: <20240911093735.1701-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIHwgNyArKysrKystCiAxIGZpbGUgY2hhbmdlZCwg
NiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9n
cnViLXNoZWxsLmluIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCmluZGV4IDA0NDA1YTc4OS4u
ZTc5Mjk2Y2NkIDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KKysrIGIvdGVz
dHMvdXRpbC9ncnViLXNoZWxsLmluCkBAIC0xOTIsNiArMTkyLDExIEBAIGNhc2UgIiR7Z3J1Yl9t
b2RpbmZvX3RhcmdldF9jcHV9LSR7Z3J1Yl9tb2RpbmZvX3BsYXRmb3JtfSIgaW4KIAkgICAgaWYg
WyAtZiAiJHBmbGFzaF92YXJzIiBdOyB0aGVuCiAJCXFlbXVvcHRzPSItZHJpdmUgaWY9cGZsYXNo
LGZvcm1hdD1yYXcsdW5pdD0xLHNuYXBzaG90PW9uLGZpbGU9JHBmbGFzaF92YXJzICRxZW11b3B0
cyIKIAkgICAgZmkKKyAgICAgICAgZWxpZiBbIC1mIC91c3Ivc2hhcmUvZWRrMi9vdm1mLWlhMzIv
T1ZNRl9DT0RFLmZkIF07IHRoZW4KKwkgICAgcGZsYXNoX2NvZGU9L3Vzci9zaGFyZS9lZGsyL292
bWYtaWEzMi9PVk1GX0NPREUuc2VjYm9vdC5mZAorCSAgICBwZmxhc2hfdmFycz0vdXNyL3NoYXJl
L2VkazIvb3ZtZi1pYTMyL09WTUZfVkFSUy5mZAorCSAgICBxZW11b3B0cz0iLWRyaXZlIGlmPXBm
bGFzaCxmb3JtYXQ9cmF3LHVuaXQ9MCxyZWFkb25seT1vbixmaWxlPSRwZmxhc2hfY29kZSAkcWVt
dW9wdHMiCisJICAgIHFlbXVvcHRzPSItZHJpdmUgaWY9cGZsYXNoLGZvcm1hdD1yYXcsdW5pdD0x
LHNuYXBzaG90PW9uLGZpbGU9JHBmbGFzaF92YXJzICRxZW11b3B0cyIKIAllbHNlCiAJICAgIHBm
bGFzaD0vdXNyL3NoYXJlL3FlbXUvT1ZNRjMyLmZkCiAJICAgIHBmbGFzaF9jb2RlPS91c3Ivc2hh
cmUvT1ZNRi9PVk1GMzJfQ09ERV80TS5zZWNib290LmZkCkBAIC0yMDIsNyArMjA3LDcgQEAgY2Fz
ZSAiJHtncnViX21vZGluZm9fdGFyZ2V0X2NwdX0tJHtncnViX21vZGluZm9fcGxhdGZvcm19IiBp
bgogCQlxZW11b3B0cz0iLWRyaXZlIGlmPXBmbGFzaCxmb3JtYXQ9cmF3LHVuaXQ9MCxyZWFkb25s
eT1vbixmaWxlPSRwZmxhc2hfY29kZSAkcWVtdW9wdHMiCiAJCXFlbXVvcHRzPSItZHJpdmUgaWY9
cGZsYXNoLGZvcm1hdD1yYXcsdW5pdD0xLHNuYXBzaG90PW9uLGZpbGU9JHBmbGFzaF92YXJzICRx
ZW11b3B0cyIKIAkgICAgZWxzZQotCQllY2hvICJGaXJtd2FyZSBub3QgZm91bmQsIHBsZWFzZSBp
bnN0YWxsIGVpdGhlciB0aGUgYXBwcm9wcmlhdGUgRGViaWFuIHBhY2thZ2Ugb3IgYW4gYXBwcm9w
cmlhdGVseSBuYW1lZCBjb3B5IGluIHRoZSBzb3VyY2UgZGlyZWN0b3J5LiIgPiYyCisJCWVjaG8g
IkZpcm13YXJlIG5vdCBmb3VuZCwgcGxlYXNlIGluc3RhbGwgZWl0aGVyIHRoZSBhcHByb3ByaWF0
ZSBEZWJpYW4gb3IgRmVkb3JhIHBhY2thZ2Ugb3IgYW4gYXBwcm9wcmlhdGVseSBuYW1lZCBjb3B5
IGluIHRoZSBzb3VyY2UgZGlyZWN0b3J5LiIgPiYyCiAJCWV4aXQgMQogCSAgICBmaQogCWZpCi0t
IAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
