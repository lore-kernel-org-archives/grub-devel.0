Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29166C369A6
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 15:17:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2AhV-0001IN-T5; Tue, 08 Apr 2025 11:17:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2AhT-0001Hu-40
 for grub-devel@gnu.org; Tue, 08 Apr 2025 11:17:19 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2AhR-0008E4-2E
 for grub-devel@gnu.org; Tue, 08 Apr 2025 11:17:18 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-43cf06eabdaso53274725e9.2
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 08:17:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744125434; x=1744730234; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5A4GHyONiz4fAJUeVQ0qP4n+TgvtWJQ9HvAIlr90Pl4=;
 b=EMGRkavtnacMePp4sGKzX9PGjN9VLIRJvpC9B7N0S39TZfoYO/SRhDJH4RSu68MsTG
 J7Twy01+EZP/PxwGZxlFLxVHQjmQVLuxEb3ZWrifAnUB56DM64vP1QGZAc/sblCyvvds
 20hGQCrQJQA0u6/c7iKyQzIQSCpY636aizD/TXVqmfwsdXCwzM80mVe/IUxAfl0jRodh
 xsCMycsE6+E9pX5EM/2rklz6unHWRZPSSBksqfMr93bJBS1qroMbdhFkbrCxKWvdPYaH
 ScGmbyJu5wrbLunDCRNo00xBE7KF6zo2s5nusBxNdMnN3pxV0h5j3I/8U3hQRVQxVHiQ
 lOpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744125434; x=1744730234;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5A4GHyONiz4fAJUeVQ0qP4n+TgvtWJQ9HvAIlr90Pl4=;
 b=nnRUeQ9PAUh3peocOA+1/lPNerezEumrUN0JyvSUVn+QDVuThfBorkukQcX8/sHP/g
 mL5NfptPHRnMla/0OEfHGiYOK5mBnI7jagNmYD2WTkFa1tUL68Nbm7PFS4a/MD4f/AXL
 syJ7AwpGQPdj7O1tL2q3RjotPHnodoyvoleNg0AOHHnjUeE6ikxY51i7tDtMd/9xnvmk
 b6zTAs1belb4WOy8Pq5EIw7s3LBB+DfUcRRiFVdHrdZuph9WvqF0BUEKo6G3MNuJQNVy
 c+aDRSPx2IjsajoQq8mFxruIptcY7sv1UJMP876JCgzahpoYismf+EAOMsGqC4lmtnIY
 AeaQ==
X-Gm-Message-State: AOJu0Yy+uxykii2cc1mcHch3WG5sWMp3Qq0Dd5oeXeWI6lS4xf8X8++D
 B+J4c9dvJwmvNSnuOWx/WkooRjkuBS58TS9udA3iG1H/hLIakZU2DkdUhkRd
X-Gm-Gg: ASbGncuSFCUY8BbWqWxGbWW8/+JtfzBEOwXJUBOUoaqTuTKQT1JkDklpnwdfek194FF
 Mk9K6auB7dbjaGp/4P0ZU1cScC1MMrMJECHLBnUwAeHhK43OSIouEKoGZKqQpPElAXcL1sfgEyP
 L9iRIdgWank3H4dit2URa9J///grWGQ9J364Qw/ak85+Emj73mUiYjGmBRDvTPBK5ZcJJ40qSNa
 WXKdpUT6QtQFxO/TmrwcG4gQMBIcP76va7ZMXixS+Mb0NmOgQ4pY0KUHON3yTa6vubsDTuuHHBz
 6p1o8cpDTxlwCLjxWCdxYfWxvibuQYQGMO0=
X-Google-Smtp-Source: AGHT+IGvHatqkbGsd5WqWGVRxvIchYERheVlxX/G9j6eGZRCArk+pWXV6PXCeSyhk0i2jX5zsDJEkg==
X-Received: by 2002:a05:600c:1e13:b0:43c:fc0c:7f33 with SMTP id
 5b1f17b1804b1-43ecf842aa5mr162545375e9.2.1744125434108; 
 Tue, 08 Apr 2025 08:17:14 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c3020da22sm15509942f8f.68.2025.04.08.08.17.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 08:17:13 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/3] loongarch64: Use la.pcrel instead of la.
Date: Tue,  8 Apr 2025 15:16:24 +0000
Message-ID: <20250408151657.3303174-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408151657.3303174-1-phcoder@gmail.com>
References: <20250408151657.3303174-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x335.google.com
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

bGEucGNyZWwgdW5saWtlIGxhIHNob3VsZCB3b3JrIGV2ZW4gYWJvdmUgNEdpQiBtYXJrLgoKU2ln
bmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2tlcm4vbG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUyB8IDQgKystLQogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9sb29uZ2FyY2g2NC9lZmkvc3RhcnR1cC5TIGIvZ3J1Yi1jb3JlL2tlcm4v
bG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUwppbmRleCA4N2NmYjIzZWEuLmE2NDc2YjM2MCAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUworKysgYi9n
cnViLWNvcmUva2Vybi9sb29uZ2FyY2g2NC9lZmkvc3RhcnR1cC5TCkBAIC0yNiw5ICsyNiw5IEBA
IEZVTkNUSU9OKF9zdGFydCkKIAkgKiBFRklfU1lTVEVNX1RBQkxFIGFuZCBFRklfSEFORExFIGFy
ZSBwYXNzZWQgaW4gJGExLyRhMC4KIAkgKi8KIAotCWxhIAkJJGEyLCBFWFRfQyhncnViX2VmaV9p
bWFnZV9oYW5kbGUpCisJbGEucGNyZWwJJGEyLCBFWFRfQyhncnViX2VmaV9pbWFnZV9oYW5kbGUp
CiAJc3QuZAkJJGEwLCAkYTIsIDAKLQlsYQkJJGEyLCBFWFRfQyhncnViX2VmaV9zeXN0ZW1fdGFi
bGUpCisJbGEucGNyZWwJJGEyLCBFWFRfQyhncnViX2VmaV9zeXN0ZW1fdGFibGUpCiAJc3QuZAkJ
JGExLCAkYTIsIDAKIAogCWIJCUVYVF9DKGdydWJfbWFpbikKLS0gCjIuNDkuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
