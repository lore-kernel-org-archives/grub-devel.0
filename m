Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D50D2C54FC6
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 00:24:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skuqX-000107-Ay; Sun, 01 Sep 2024 20:23:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqW-0000zp-6w
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:04 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqU-0005Zv-Gc
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:03 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2f025b94e07so35408191fa.0
 for <grub-devel@gnu.org>; Sun, 01 Sep 2024 17:23:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725236579; x=1725841379; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=XBbCbDYisuoct3aVeBtAFNxt0FQnnL6HXkdMcBD6yhI=;
 b=D3HBeioRcFq84dyH/dzMThjSVqZ6AGOKjEHFB9AmVBAAMBC1ktz5pRPsoT1PAyHZu4
 NQiHpigY+/LBxvHyLj5wITxHTnVfW+ZHXp14h0kPBPH2kR/vxosmpKtMY0NTLZDP0zdB
 SIULfVZa5hn6i9fO0yBtNMwJ1A+VlnrsqsADF1Xg14DD953gTLgrsTwb54fvBnK2jqw1
 gLEJLJt2krcBv6ryBn29dY4oiTSg0t9/TwkVq4wjXsOgoMG5ShYkTIdNEda8scOC8JAi
 T8gqSALrO+rM/vF18Wp4B8P95VYznUqqqJMC9CYIxg2LFLkvaaoXhU6qjhReBIhKT2zp
 Qwhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725236579; x=1725841379;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XBbCbDYisuoct3aVeBtAFNxt0FQnnL6HXkdMcBD6yhI=;
 b=oOY7mYSEQRVgkGPDq+LuJQQ6d4t4aWIlDdIzjnHwdcsABP6YJ6cnsZ4WPbQhnuUE/z
 tCE5pIfLSvXLdVZXWAarbAlp+gpgQkBkVLBzWEOvtPtKFdjeVByp5olmXjLm51cV+xNQ
 R7JmugM95RLpvPBrTe1p+7g9eJlnANaM9zMj03gj9wBETGKFwG7UKQEptvKfUtWx2rwG
 /19+wvJCd5g50oBv6IrCrdVrzULkTG+YhfKjVRvLp00fiNpB9qeS5hTKu1Q490Jpg70t
 IFnXuxKfGcql+3z9jZ84a0haV13WeRGFm+VB8pDwIDXd0FGe9hkYaeJB6gmnrQOD26kk
 Z78g==
X-Gm-Message-State: AOJu0YxoIX9jAnqho1rvZiMPBapB7q2XGbm9rMDg+RIL5SbSclOKF6or
 +CPGUt5A4rZUx0FmSbJ6HtApA43u82NcXuWHb8JILHp6D1ub58a417epkQ==
X-Google-Smtp-Source: AGHT+IFAX+LTfFnerJXMQxj5iSJ9TicxEW1XELPfPw4rOmkzt4rACnzy9hJjN10ClM4IpbHvopSRyQ==
X-Received: by 2002:a05:6512:12d1:b0:52c:e4bf:d55d with SMTP id
 2adb3069b0e04-53546afd5ffmr6602315e87.8.1725236578151; 
 Sun, 01 Sep 2024 17:22:58 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354079bb75sm1375378e87.10.2024.09.01.17.22.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 01 Sep 2024 17:22:57 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 1/6] configure: Look for .otf fonts
Date: Mon,  2 Sep 2024 03:22:49 +0300
Message-Id: <20240902002254.1008-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogY29uZmlndXJlLmFjIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmlu
ZGV4IGQ0YTE0YmY5My4uZmU1NDkzMjQ2IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIv
Y29uZmlndXJlLmFjCkBAIC0xODc1LDcgKzE4NzUsNyBAQCBBQ19BUkdfV0lUSChbdW5pZm9udF0s
CiAKIGlmIHRlc3QgIngkd2l0aF91bmlmb250IiA9IHg7IHRoZW4KICAgIyBzZWFyY2ggaW4gd2Vs
bC1rbm93biBkaXJlY3RvcmllcwotICBmb3IgZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0
dGYgdHRmLmd6OyBkbworICBmb3IgZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0dGYgdHRm
Lmd6IG90ZiBvdGYuZ3o7IGRvCiAgICAgZm9yIGRpciBpbiAuIC91c3Ivc3JjIC91c3Ivc2hhcmUv
Zm9udHMvWDExL21pc2MgL3Vzci9zaGFyZS9mb250cy91bmlmb250IC91c3Ivc2hhcmUvZm9udHMv
dW5pIC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5cGUvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL21p
c2MgL3Vzci9wa2cvc2hhcmUvZm9udHMvWDExL21pc2MgL3Vzci9sb2NhbC9zaGFyZS9mb250cy9n
bnUtdW5pZm9udCAvdXNyL2xvY2FsL3NoYXJlL2ZvbnRzL3VuaWZvbnQ7IGRvCiAgICAgICBpZiB0
ZXN0IC1mICIkZGlyL3VuaWZvbnQuJGV4dCI7IHRoZW4KICAgICAgICAgbWQ1PSIkKG1kNXN1bSAi
JGRpci91bmlmb250LiRleHQifGF3ayAneyBwcmludCAkMTsgfScpIgotLSAKMi4zOS4yCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
