Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CEAC3C7115B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 11:33:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTfQ5-0000ox-Gu; Mon, 23 Jun 2025 07:33:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uTfQ2-0000ni-Q8
 for grub-devel@gnu.org; Mon, 23 Jun 2025 07:32:58 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uTfPz-0002hu-D5
 for grub-devel@gnu.org; Mon, 23 Jun 2025 07:32:57 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-60bf5a08729so98764a12.0
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 04:32:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750678371; x=1751283171; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=L+M/Jm3dhGiDAD7OT51GRLD6rIcGlC179sj8T+R1oB0=;
 b=kbZ9Sy1qJZKrKmc0paEcmd+ymDaQY1W9bv4+RRzCjJAAFS32gUB/kwVzWma6eqPciN
 c9iobBkvGqznL0f9uMysajfPxDNr+LxrqQLWCJTFwg5ccOXJI/NuKq+KMonS3SO8/xsW
 DgyNcJNs2kKI7NW4ZR8otYwqYb1EbCK3NKY+A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750678371; x=1751283171;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=L+M/Jm3dhGiDAD7OT51GRLD6rIcGlC179sj8T+R1oB0=;
 b=sh117gBqsPebxDnYx8dTNqkWhyYnLSRslsrvnkzIi5Lsb36dn2E7XmIE1k+8iV4w1b
 j+ckGyS8yZN2tSNPE0UZtAjy5KeZv2MzWi3nCTjPOBsK6XA22PIRezKuypDqGoSPwxwW
 taCJYTw2U0RiDuXI5WK34PquJ/lOTwEEDnFnlxXagMXxbpLuwtApuf1JCzHcNK428wQv
 T9asjMF85GLJdjn967NPw3eG/30jFOgXOFpqa+2REwZOO5rgobb1M8Xr80Y2D8GlVboe
 FqCLBLfdX4GQfqpE7c+JExZh6Zjnl/Jeay6I90SXLre3DMwU6hNhML9XGz0azDV4jbMy
 fY8Q==
X-Gm-Message-State: AOJu0Yx3Twkw+KfmzpPhwRx2r5VHXsSsz0g8PIM8Kz3Q2PxnDM8ZK/NI
 GgavBxO/rZntcQUCF5GnnlRUUedj2moq/jgp3x/JsvGmWzLWyV6coAVsV9VEaM6zk0Blw43FUec
 vCbsk+C9Q7A==
X-Gm-Gg: ASbGncuPDQ/OKnN+/jeMftpFL/doOp49iHgdGoKsVI1EbnrA12QC1Rv7qJ8cOLHCOsO
 dqmFLbSR9/imWCITmICYQFwI6EZw6fPQIJRkNTwi0YHlufFKQ5zp4VohLrKDfIzon7MmaqoziCd
 4GAQkakRaYSoKD8P0wA1ZLaQcnJs3FaTFjg01PcBw1IBBdWREnT4G6dDpbmM6WuARRRNtIpyhER
 1hqeAnypn9Ao4SXzSsm1Ncn57WlQgUcFylJlv+PkhDTji6pplatsHlQmWPD3SE9UUnOZFgEhZra
 iYjin+sNeZAy6hrbekhhPGNBEk3Gjecw+eGD9O2zPHmQVBF79FGBhdlQ1osHrWQ2M8YyYwdhQZK
 lgbPlywW6F6IaPkGUAUwt4/4P7g==
X-Google-Smtp-Source: AGHT+IG59MZSrlummzlzJS/Cclyk7SOffx3H4KmDa+zfshVhJ1upQt28sBHQGW7G0aZcSNv/BAsOQw==
X-Received: by 2002:a17:906:c14b:b0:ade:3bec:ea40 with SMTP id
 a640c23a62f3a-ae057953a0fmr1265288566b.10.1750678370706; 
 Mon, 23 Jun 2025 04:32:50 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ae053e7f2cesm707855566b.10.2025.06.23.04.32.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 23 Jun 2025 04:32:50 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] loader/efi/linux: Correctly terminate LoadOptions field
Date: Mon, 23 Jun 2025 12:32:25 +0100
Message-ID: <20250623113244.129527-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x534.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SWYgYSBzaW1wbGUgc3RyaW5nIGZvciBhcmd1bWVudHMgYXJlIHBhc3NlZCBpdCBzaG91bGQgYmUg
TlVMCnRlcm1pbmF0ZWQuIFRoaXMgaXMgdHJ1ZSBmb3Igb3RoZXIgY29kZSBidXQgbm90IGZvciAi
bGludXgiCmNvbW1hbmQuCgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5v
LnppZ2xpb0BjbG91ZC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDkg
KysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDc4ZWEwN2NhOC4uYWZkYTZlZjhmIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMKQEAgLTE5MCw3ICsxOTAsNyBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1h
Z2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgIGdy
dWJfZWZpX2Jvb3Rfc2VydmljZXNfdCAqYjsKICAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOwog
ICBncnViX2VmaV9sb2FkZWRfaW1hZ2VfdCAqbG9hZGVkX2ltYWdlOwotICBpbnQgbGVuOworICBn
cnViX3NpemVfdCBsZW47CiAKICAgbWVtcGF0aCA9IGdydWJfbWFsbG9jICgyICogc2l6ZW9mIChn
cnViX2VmaV9tZW1vcnlfbWFwcGVkX2RldmljZV9wYXRoX3QpKTsKICAgaWYgKCFtZW1wYXRoKQpA
QCAtMjMwLDkgKzIzMCwxMCBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJf
YWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgIGlmICghbG9hZGVk
X2ltYWdlLT5sb2FkX29wdGlvbnMpCiAgICAgcmV0dXJuIGdydWJfZXJybm87CiAKLSAgbG9hZGVk
X2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9Ci0gICAgMiAqIGdydWJfdXRmOF90b191dGYxNiAo
bG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsIGxlbiwKLQkJCSAgICAoZ3J1Yl91aW50OF90ICop
IGFyZ3MsIGxlbiwgTlVMTCk7CisgIGxlbiA9IGdydWJfdXRmOF90b191dGYxNiAobG9hZGVkX2lt
YWdlLT5sb2FkX29wdGlvbnMsIGxlbiwKKwkJCSAgICAoZ3J1Yl91aW50OF90ICopIGFyZ3MsIChn
cnViX3NpemVfdCkgLTEsIE5VTEwpOworICAoKGdydWJfZWZpX2NoYXIxNl90Kilsb2FkZWRfaW1h
Z2UtPmxvYWRfb3B0aW9ucylbbGVuKytdID0gMDsgLyogTlVMIHRlcm1pbmF0ZSAqLworICBsb2Fk
ZWRfaW1hZ2UtPmxvYWRfb3B0aW9uc19zaXplID0gbGVuICogc2l6ZW9mIChncnViX2VmaV9jaGFy
MTZfdCk7CiAKICAgZ3J1Yl9kcHJpbnRmICgibGludXgiLCAic3RhcnRpbmcgaW1hZ2UgJXBcbiIs
IGltYWdlX2hhbmRsZSk7CiAgIHN0YXR1cyA9IGItPnN0YXJ0X2ltYWdlIChpbWFnZV9oYW5kbGUs
IDAsIE5VTEwpOwotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
