Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37A06C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 13:00:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJBxv-0008Vu-NN; Mon, 17 Jun 2024 09:00:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJBxt-0008VA-Um
 for grub-devel@gnu.org; Mon, 17 Jun 2024 09:00:05 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJBxr-00041w-Px
 for grub-devel@gnu.org; Mon, 17 Jun 2024 09:00:05 -0400
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-a6f7b785a01so176210466b.1
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 06:00:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718629202; x=1719234002; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=TZP3H8t+ZZPEskQYaVO3Qr4JRuVX6xWox+p0u8MaFSs=;
 b=hhwWHsMjB0m08Rke2yL5d1kE5TXiYOYYIeR7CACFlvlqCszeJ414UBNawUYocq5ouh
 Gc2mfVZEsT+oI+wq6tRT7493vdDOFjTcFK8grLOuQLS8mk7WfRDZC2LAgPFW/3MmYXCZ
 Hn24ING9ciVHr0ztefNIJhtdc3YoXhK3SQuxf5CdrfHtJOwcS+i4RMAdAqipP7rVkv8w
 6cydzyztUgBpNMDM0qQ/pV/5Oo+DyXqI3DpL+aflKHbAFMFoq2H9j9/rp+CBoiiaFxl0
 PylonM5kt6Yf7Ti8l0762XMQKUPb362TJHHhPPjDvb3noK/EkqUN4yfCjdYZFJI1OJEv
 TruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718629202; x=1719234002;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TZP3H8t+ZZPEskQYaVO3Qr4JRuVX6xWox+p0u8MaFSs=;
 b=CqHTCoDrTnwMBFN8IqLHH29CCB+2lI0qpGlAJseDiu+XjTuE7YcuD4tP1hONiHBnhh
 cA9kjCu6Ukzgj0UL4XucewbiXY/twgEuLc1k+tIKDv5nQdiUEgVQC6BrGw8vYf5t0Vga
 kJSoYNzOrL7o8ChOo5J3gS3BEH7MkXqxnCWGROVfj2yRbcb3PBK89eQVD//Ct+R73BoE
 Bcc96Hc2z+qh1/lp/DwXZlUp+8mbqo/YELHnVhRd0Nlg4h2NoVIrVJe1t6yMBjxiCvuK
 jwb1xni4b2i6WiESwBujqrXaN40sIpcuJ9LrEL6SwDy2vtBlYHC3DNmKKI9S6OV5TAbA
 z1bw==
X-Gm-Message-State: AOJu0Yz+C71CjlukRnLvOryk/7xlMID1IeEQ/W9czB8IZoV5ncx0/UYd
 ZRWWQ2bnGuUDt8E5bYMkvWcasrZJO9Hv0WWd08xFsdVePniYPl6vKF6609ZIpP3c0g==
X-Google-Smtp-Source: AGHT+IGHT+ariNkPw7nsKEXfxevdqpFSpnaPvsy58Z9Y5d6RjosAL0BbPYXI/B81+F1IXEdf692u2A==
X-Received: by 2002:a17:906:2697:b0:a68:a137:d041 with SMTP id
 a640c23a62f3a-a6f60cf384bmr566045466b.12.1718629201497; 
 Mon, 17 Jun 2024 06:00:01 -0700 (PDT)
Received: from localhost ([37.252.83.172]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a6f56ecd5bfsm510162566b.113.2024.06.17.06.00.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 06:00:01 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] getroot: Unmark 2 strings for translation
Date: Mon, 17 Jun 2024 15:59:56 +0300
Message-Id: <20240617125956.10944-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x635.google.com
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

Rmlyc3QgdGhleSdyZSB1c2UgbWFjcm9zIHNvIHRoZXkgY2FuJ3QgYmUgdHJhbnNsYXRlZCBhcy1p
cy4KU2Vjb25kIHRoZXJlIGlzIG5vIHBvaW50IGluIHRyYW5zbGF0aW5nIHRoZW0gYXMgdGhleSdy
ZSB0b28gdGVjaG5pY2FsLgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhj
b2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL29zZGVwL2Rldm1hcHBlci9nZXRyb290LmMg
fCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29zZGVwL2Rldm1hcHBlci9nZXRyb290LmMgYi9ncnVi
LWNvcmUvb3NkZXAvZGV2bWFwcGVyL2dldHJvb3QuYwppbmRleCAzYjM3MzM2YmMuLjVmYjIxYWZm
OSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2Rldm1hcHBlci9nZXRyb290LmMKKysrIGIv
Z3J1Yi1jb3JlL29zZGVwL2Rldm1hcHBlci9nZXRyb290LmMKQEAgLTI2Miw3ICsyNjIsNyBAQCBn
cnViX3V0aWxfcHVsbF9kZXZtYXBwZXIgKGNvbnN0IGNoYXIgKm9zX2RldikKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHBhcmFtcyk7CiAgICAgICAgICAgICAgIGNpcGhlciA9IGdy
dWJfc3RybmR1cCAoYywgc2Vla19oZWFkIC0gYyk7CiAgICAgICAgICAgICAgIGlmIChjaXBoZXIg
PT0gTlVMTCkKLSAgICAgICAgICAgICAgICBncnViX3V0aWxfZXJyb3IgKF8oImNvdWxkIG5vdCBz
dHJuZHVwIGNpcGhlciBvZiBsZW5ndGggYCUiIFBSSXVHUlVCX1NJWkUgIiciKSwgKGdydWJfc2l6
ZV90KSAoc2Vla19oZWFkIC0gYykpOworICAgICAgICAgICAgICAgIGdydWJfdXRpbF9lcnJvciAo
ImNvdWxkIG5vdCBzdHJuZHVwIGNpcGhlciBvZiBsZW5ndGggYCUiIFBSSXVHUlVCX1NJWkUgIici
LCAoZ3J1Yl9zaXplX3QpIChzZWVrX2hlYWQgLSBjKSk7CiAgICAgICAgICAgICAgIHJlbWFpbmlu
ZyAtPSBzZWVrX2hlYWQgLSBjICsgMTsKICAgICAgICAgICAgICAgYyA9IHNlZWtfaGVhZCArIDE7
CiAKQEAgLTI3Myw3ICsyNzMsNyBAQCBncnViX3V0aWxfcHVsbF9kZXZtYXBwZXIgKGNvbnN0IGNo
YXIgKm9zX2RldikKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBhcmFtcyk7CiAg
ICAgICAgICAgICAgIGNpcGhlcl9tb2RlID0gZ3J1Yl9zdHJuZHVwIChjLCBzZWVrX2hlYWQgLSBj
KTsKICAgICAgICAgICAgICAgaWYgKGNpcGhlcl9tb2RlID09IE5VTEwpCi0gICAgICAgICAgICAg
ICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjb3VsZCBub3Qgc3RybmR1cCBjaXBoZXJfbW9kZSBvZiBs
ZW5ndGggYCUiIFBSSXVHUlVCX1NJWkUgIiciKSwgKGdydWJfc2l6ZV90KSAoc2Vla19oZWFkIC0g
YykpOworICAgICAgICAgICAgICAgIGdydWJfdXRpbF9lcnJvciAoImNvdWxkIG5vdCBzdHJuZHVw
IGNpcGhlcl9tb2RlIG9mIGxlbmd0aCBgJSIgUFJJdUdSVUJfU0laRSAiJyIsIChncnViX3NpemVf
dCkgKHNlZWtfaGVhZCAtIGMpKTsKIAogICAgICAgICAgICAgICByZW1haW5pbmcgLT0gc2Vla19o
ZWFkIC0gYyArIDE7CiAgICAgICAgICAgICAgIGMgPSBzZWVrX2hlYWQgKyAxOwotLSAKMi4zOS4y
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
