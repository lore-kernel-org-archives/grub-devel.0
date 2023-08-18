Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6EF8FEE4980
	for <grub-devel@archiver.kernel.org>; Fri, 18 Aug 2023 17:16:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qX34l-0003qB-HX; Fri, 18 Aug 2023 13:15:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qX34j-0003lh-8W
 for grub-devel@gnu.org; Fri, 18 Aug 2023 13:15:53 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qX34g-0000PU-Ok
 for grub-devel@gnu.org; Fri, 18 Aug 2023 13:15:53 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-4ff9abf18f9so1636999e87.2
 for <grub-devel@gnu.org>; Fri, 18 Aug 2023 10:15:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692378947;
 x=1692983747; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=9iNV8nYGyck7tpwSKbnFPws233SUGraxNgMb2sKgdTk=;
 b=iJLIGdI8HRHZYswRx/+/LEeqVFHMn5Rxye0j01q3HbSQohxYpSo3jeGcb8Vt0iiFez
 szVxosSkskUg82S45JQf/FYMgomxJ8Y/NnvJR7z+vXGYm5tvheXC8KBumMv1bD7buXFm
 5ZkuWUmPEI1YUq8djPStDggkPF2+M8WUPkhPtlq5C4/dPicRgtKJ7hHiGVeY+1x70vM+
 OwFD3w4wg3XhsK0InSayDMSMIwpzjGgYy57MvJw9enkQNifWUAzHxV0bK9zyLd4ElqHY
 eef8emKV+Ct5Id40zgX7Fx2K+W2edvml/3f6UlW0d7C5aQopGJ4klHmW2iC1xSvn/jxA
 6btQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692378947; x=1692983747;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9iNV8nYGyck7tpwSKbnFPws233SUGraxNgMb2sKgdTk=;
 b=SsEIR4XHHB0300YNBeXR+isKtkINorBQGaFmK9rcePjlo6K0LAo3hGsMKyjypX0tee
 bv7zgoA5igiBjX3j6kTooufVgL5rb0BINktUmtso6Y5Xqb4sh8LdkeEgegvAteDsThpB
 bDUFkGWCVwlcUJgrnnIt8t4CTi+gpbcI9yyYmPyW+AJLle+J6SH91RhHMd+oL7BmepwV
 tvu03IwKz9CM2mQ72Fxgz6/3r1giHVKAsuVBmFE0g7mw7w54WUTZUBzA4aphB3OkVjyV
 EHIb4sRUYyb0SkMwaATyFgyQ3ptc8e4Fo4EA6fQQ4FrHIbunVMY5dl/wGypaJ28gpazd
 WrAQ==
X-Gm-Message-State: AOJu0YxcWar9z1IZPaBBkDdiw9gTsd3VuAZD7JYKj/1BF5t+8Tgkk3Pj
 DZiX7jUad9HdSO9Hi3I+StdsWF/fVptzjYa2Mys=
X-Google-Smtp-Source: AGHT+IE8Gb7IJ4zfoorUQLe5LOO3URZ+QmdxIhYHcGVKJwASYzJ8FEsTQjR9GTNy0RLGrKDIR/++TA==
X-Received: by 2002:a05:6512:4015:b0:4fb:fe00:49c2 with SMTP id
 br21-20020a056512401500b004fbfe0049c2mr2947165lfb.32.1692378947344; 
 Fri, 18 Aug 2023 10:15:47 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 q22-20020ac24a76000000b004ff9f88b86esm420053lfp.308.2023.08.18.10.15.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Aug 2023 10:15:46 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] misc: Make grub_vsnprintf C99/POSIX conformant
Date: Fri, 18 Aug 2023 12:15:27 -0500
Message-Id: <20230818171527.2697491-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=development@efficientek.com; helo=mail-lf1-x134.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

VG8gY29tcGx5IHdpdGggQzk5IGFuZCBQT1NJWCBzdGFuZGFyZHMsIHNucHJpbnRmIHNob3VsZCBy
ZXR1cm4gdGhlCm51bWJlciBvZiBieXRlcyB0aGF0IHdvdWxkIGJlIHdyaXR0ZW4gdG8gdGhlIHN0
cmluZyAoZXhjbHVkaW5nIHRoZQp0ZXJtaW5hdGluZyBOVUxMIGJ5dGUpIGlmIHRoZSBidWZmZXIg
c2l6ZSB3YXMgYmlnIGVub3VnaC4gQmVmb3JlIHRoaXMKY2hhbmdlLCB0aGUgcmV0dXJuIHZhbHVl
IHdhcyB0aGUgbWluaW11bSBvZiB0aGUgc3RhbmRhcmQgcmV0dXJuIGFuZAp0aGUgbGVuZ3RoIG9m
IHRoZSBidWZmZXIuIFJhcmVseSBpcyB0aGUgcmV0dXJuIHZhbHVlIG9mIGdydWJfc25wcmludGYK
b3IgZ3J1Yl92c25wcmludGYgdXNlZCB3aXRoIGN1cnJlbnQgY29kZSwgYW5kIHRoZSBmZXcgcGxh
Y2VzIHdoZXJlIGl0IGlzCnVzZWQgZG8gbm90IG5lZWQgdG8gYmUgY2hhbmdlZC4KClNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIv
Z3J1Yi1jb3JlL2tlcm4vbWlzYy5jCmluZGV4IDk1YmY3ODYwZjNkYS4uYWZiNDFiZDYzYTZhIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9taXNjLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlz
Yy5jCkBAIC0xMjAxLDcgKzEyMDEsNyBAQCBncnViX3ZzbnByaW50ZiAoY2hhciAqc3RyLCBncnVi
X3NpemVfdCBuLCBjb25zdCBjaGFyICpmbXQsIHZhX2xpc3QgYXApCiAKICAgZnJlZV9wcmludGZf
YXJncyAoJmFyZ3MpOwogCi0gIHJldHVybiByZXQgPCBuID8gcmV0IDogbjsKKyAgcmV0dXJuIHJl
dDsKIH0KIAogaW50Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
