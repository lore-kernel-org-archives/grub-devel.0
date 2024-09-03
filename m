Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8738CD37AB
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 17:59:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXoC-0007eb-1Z; Tue, 03 Sep 2024 13:59:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo7-0007dU-JX
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:12 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo4-00085J-83
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:09 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-53560b2b444so1029098e87.1
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 10:59:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725386346; x=1725991146; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=XBbCbDYisuoct3aVeBtAFNxt0FQnnL6HXkdMcBD6yhI=;
 b=P6NjWMdZeulanOC30b/TtWMXy7aboQp4GrrOO9LTrGP6JNOmtYXhsLW7o/XO82Ib2+
 LignNTpQphbdLKFgKiB5gwPGY//rx4TIXrlkVj5ZR+LW3UWXGyX9JnjnApnPAplezwO2
 FfRgGdEYT36VtMasBAMSDdy3JbtwEWA/JHQPetGYpUr4aryM9SWV1Xz1Lfr8o845XhLu
 8PZtS3gGpk/euXfY2131E3hB5hR7Zs4ylF6s3iGiidHWVxyhqzXA1xEv3JoPwDRQbP0s
 ojaiGuPur6Ma8UQRGq/7DNyuzN4/e+qypoD6xztFWGC/NFCnan6AgRY4r6wOOKoUKzt3
 hgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725386346; x=1725991146;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XBbCbDYisuoct3aVeBtAFNxt0FQnnL6HXkdMcBD6yhI=;
 b=cUfBaAO8MPqqYAD/vqVreTRWWgHCuJ9k+eFBLe/WXfmoU6659V8scRhK6MXyrIvtPb
 CoagQJ967we3gFn0bzqZqjfxwQvKvAKgH9zXVaJfIvK7D2F9E2NcR61AqDMosENydITn
 7tGwW4Si733wV5GNZxBpPmBoB7o9VfO9jg3mqJga2T/Y02CFNpKXgQH/X72DDQno9atK
 sCtCScTuSHdSz3B41j/T8QCyrbmHwgK6hWlSiepF/auQHNl59gAKEuJJ9dnZVsE78I34
 EWTIwuOytEu4RbAwa7HLKrHukYw7l6Zd+hB7SsCGki1xQaELr8NX0qu3JlIDAhMaWLtT
 YTSg==
X-Gm-Message-State: AOJu0Yy9dNJPHPhZKYxoqeUAjwpwOVRZjC4UGfTvtmj32XpmWTB9YLfZ
 Gz/Ig58Xm3ZFExOs7IoeMF14z4fl0qBLvuQFz8D9Rxq1cGV7cYPSq0ObeEW1n/U=
X-Google-Smtp-Source: AGHT+IG2y/sg9O3zSd+tRnyYzS10jUOLwOGjzXagGxHVU4ke/DFG+gRBIXshiJstjvUVWZp8XwsuCA==
X-Received: by 2002:a05:6512:10cd:b0:52c:81ba:aeba with SMTP id
 2adb3069b0e04-535462fea91mr4828658e87.14.1725386345360; 
 Tue, 03 Sep 2024 10:59:05 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354079b785sm2088975e87.56.2024.09.03.10.59.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 10:59:04 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 1/7] configure: Look for .otf fonts
Date: Tue,  3 Sep 2024 20:58:46 +0300
Message-Id: <20240903175852.27019-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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
