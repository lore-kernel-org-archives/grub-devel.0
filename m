Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6029CC25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 18:38:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7fze-0008QD-9m; Thu, 16 May 2024 14:38:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7fzb-0008OJ-Q2
 for grub-devel@gnu.org; Thu, 16 May 2024 14:38:16 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7fza-0002jI-9K
 for grub-devel@gnu.org; Thu, 16 May 2024 14:38:15 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-572baf393ddso5496092a12.1
 for <grub-devel@gnu.org>; Thu, 16 May 2024 11:38:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715884692; x=1716489492; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=pqVPJYZN8SDXhjKkyc2Bcne0IRviB2+wHTo2WveIIrg=;
 b=lsVZjDqzukYS+275LzqzHD+9RbH5YQcwpQuyN9qOhxY3N2b63HJtKh5ZMwRL644Uys
 W7E6ltMeI/eH3UpDICToe0cK0uQDy1KMu7VhI2IyU88K8yZZX3IFgi7hrHCj0/KAZJvm
 CUN4s1C6iQcnfbHEzNjYQfFjPSifRoedxQ7zkYqfpODBuSD7i4zPaXRC9mbn+nNQe7Rw
 zfnJDhd1Yy2nfB7tdYUUDafQZ8U7HGmYnsgS1cJt64jrWFx6WVImf1e8aEhIypNn3NhL
 r5r5xEUzkhL1cyADdoviLloXwFP44YPsPJwA21qrLCXFjFZdUW0FI6CpUS/IYtRLGXsV
 8m3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715884692; x=1716489492;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=pqVPJYZN8SDXhjKkyc2Bcne0IRviB2+wHTo2WveIIrg=;
 b=lufGZ1MUSX7wnP/PaOYOBVg1taa+lCbLOl/9JNZfRp3d3p2cHmEZM57whMINaZvt8w
 q3RXGg6dlrotcuu1zYsJj5m8+E1fsd2LZarva6201QNTdhybQCPiaeFp4fdeMd8m3e0X
 gps2Vgt2QA77xdMkbmY9m2TlxmWP8LtY94YcgHXr+nZZck4tEX5UXPVD3E3dYMZK7OTj
 wzuMMO2sZvFU6uwanrM1tMHJel6kx0e8zDXm0yYB859zkGeY4OHF80Mhl0PtwiHUKRq7
 nHTPmdXeI0Ut9Ny6ffOgbYrbSgrRPWtkelvhq2oqPkd9y8DMHgFTz7F0wG8dAnM7RNug
 dAhg==
X-Gm-Message-State: AOJu0YxKuLfbrS5On7PdGcRYwtSgWMjFrErU+ibVkUFAsNf51cD96fHP
 LwgjO3nDL6cEdwkSBYX4JaQ7dHG/d8PWW5dxIQO8yiMM+yMAMuZ0DQSvbMwz
X-Google-Smtp-Source: AGHT+IGzubx9u/JSGGpDfeV7hHrwavKxIf6g5pkPdna/c5M38ql6BAr77JlaKANQEZMZCsldCXdttg==
X-Received: by 2002:a50:c342:0:b0:572:a7c8:f12b with SMTP id
 4fb4d7f45d1cf-5734d6f3201mr16243702a12.13.1715884691998; 
 Thu, 16 May 2024 11:38:11 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-574ec273185sm3422898a12.42.2024.05.16.11.38.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 11:38:11 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] bfs: Fix improper free() on non-existing files
Date: Thu, 16 May 2024 21:37:49 +0300
Message-Id: <20240516183749.2474-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52b.google.com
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
LQogZ3J1Yi1jb3JlL2ZzL2Jmcy5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2Jmcy5jIGIvZ3J1
Yi1jb3JlL2ZzL2Jmcy5jCmluZGV4IDA3Y2IzZTNhYy4uOWJjNDc4Y2U4IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvZnMvYmZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2Jmcy5jCkBAIC04MDgsNyArODA4
LDcgQEAgZmluZF9maWxlIChjb25zdCBjaGFyICpwYXRoLCBncnViX2Rpc2tfdCBkaXNrLAogICAg
IC5kaXNrID0gZGlzaywKICAgICAuc2IgPSBzYiwKICAgfTsKLSAgc3RydWN0IGdydWJfZnNoZWxw
X25vZGUgKmZvdW5kOworICBzdHJ1Y3QgZ3J1Yl9mc2hlbHBfbm9kZSAqZm91bmQgPSBOVUxMOwog
CiAgIGVyciA9IHJlYWRfZXh0ZW50IChkaXNrLCBzYiwgJnNiLT5yb290X2RpciwgMCwgMCwgJnJv
b3QuaW5vLAogCQkgICAgIHNpemVvZiAocm9vdC5pbm8pKTsKLS0gCjIuMzkuMgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
