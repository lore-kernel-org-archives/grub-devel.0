Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50BF5E77199
	for <grub-devel@archiver.kernel.org>; Thu,  9 Jan 2025 03:59:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tVjhB-0002n4-Km; Wed, 08 Jan 2025 22:58:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tVjhA-0002ma-4J
 for grub-devel@gnu.org; Wed, 08 Jan 2025 22:58:56 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tVjh8-0004jJ-F8
 for grub-devel@gnu.org; Wed, 08 Jan 2025 22:58:55 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-aa692211331so95614166b.1
 for <grub-devel@gnu.org>; Wed, 08 Jan 2025 19:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1736395133; x=1736999933; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xxEaqS/dNyOlfOF8GSN3x0fuAfOcSPGQhJ5pGgzT58Y=;
 b=GvT34eDZXw0Xp4s7OdBMntelrOGIyKzPLxkUZQvvckL28ovUJhBSQgypDujCIas2mN
 um6NbAAW0xIJ/0X/8dvjmbPovnawzmjCl6dK8rOt8G7JuRRQIh33dN34gYPjQQtAtF39
 zDS2TgoXLQLv0PW1D5XC5mwAfHvk7iByAIyD0KAaY4YD1mT+1OnXIQ26ZxV2kA7MfPqa
 vIB7g6Dwg7lLhQdiJB2S30UlkE2linAiehD0N312aABuxLNNy3Kg9pccVZmfzrp5Cc2C
 aJ6XTQtMc0/KxJJNLuMwaL+ynzBG9q7WHrteib552StdSAEE83Nfote+nA2spi1iqKy6
 KSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736395133; x=1736999933;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xxEaqS/dNyOlfOF8GSN3x0fuAfOcSPGQhJ5pGgzT58Y=;
 b=M8kUsqaddr9ZRruVMRJqtgOR9VKvTeBpMzailbDrfkbHc02MTErN7i0/6MrTFoietV
 NEuor2Kg8pHOhjpxXWIGBDDtM5fAuzOuSkItGKVq6XiVMCqY5feSfhdpwF9YKcIzHc33
 WOMb2Zd629Jd5RAKS7i2QhREzVLNFJ87lMCe6GdeOGERZWqwz08Am2lsVgycu174FAG1
 JYaW5lYOpn5SOg0k7aKZNKUH3TxlJg05WAVtMlG/KX4OA+82UFRJqUMLH3CMiDu3eGQ7
 uJKpzAaIBZfe54pIObEUmbDL8BUTmamH1FITzH3GSPyhuIod5QUaHofqOtKdRkxCaB9U
 SZ4w==
X-Gm-Message-State: AOJu0Yx7DK2uFmb5js5Yq7mZkq/7mOcgnHPeS8/f2YCGe1Um+fPitUw+
 Eh5cM+eDVqcvHYs7Z6FQyMcmuVwVuxMx3BWBRGjCfu/LClZ2zGJ9OqxqG1p8NzywIXLik4U1W8z
 k5VY=
X-Gm-Gg: ASbGncsKvDyprbZlnHebk6EBAcQ8eZKxEC+XsNts57RvwQoHF/M9/vJxMlEVXL4zynT
 HMCDyVEwSBvLTZtE9StP2D50nFKeMHoCRFob3x4K3JNyC2NKaJPvGrMqooVAztdzLx8+ZyFlcb9
 T5xyeSAcDHzTbMyo4ZO6rGSg8EEmnUqRXCpTNjJm3NX3D8jv8swFVv1StYtxCgdE34lKMKnl2nD
 3Qmmo9vC7iCxnCWP4KOQAsQjSlaYl41igKNxZj9NOe3qwZJDCC3g+Y7siFfKRFusK/Rnr5iv8nt
 MiApEzEYTC4=
X-Google-Smtp-Source: AGHT+IFu0pkv+laug82RhAVYKQsKK7gpJtxWRyND5Vhx+c0GRh+X3oOWDwAKANRAxFnmYuXfwGbu9A==
X-Received: by 2002:a17:907:7ea9:b0:aab:9341:e1bd with SMTP id
 a640c23a62f3a-ab2c3c45251mr118247166b.11.1736395132744; 
 Wed, 08 Jan 2025 19:58:52 -0800 (PST)
Received: from localhost (111-240-139-233.dynamic-ip.hinet.net.
 [111.240.139.233]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2f54a2ad291sm2424246a91.23.2025.01.08.19.58.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 08 Jan 2025 19:58:52 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 04/10] tss2: Fix the missing authCommand
Date: Thu,  9 Jan 2025 11:58:29 +0800
Message-ID: <20250109035835.22002-5-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250109035835.22002-1-glin@suse.com>
References: <20250109035835.22002-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=glin@suse.com; helo=mail-ej1-x636.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yl90cG0yX3JlYWRwdWJsaWMoKSBhbmQgZ3J1Yl90cG0yX3Rlc3RwYXJtcygpIGRpZG4ndCBj
aGVjawonYXV0aENvbW1hbmQnIHdoZW4gbWFyc2hhbGluZyB0aGUgaW5wdXQgZGF0YSBidWZmZXIu
IEN1cnJlbnRseSwgdGhlcmUgaXMKbm8gY2FsbGVyIHVzaW5nIG5vbi1OVUxMICdhdXRoQ29tbWFu
ZCcuIEhvd2V2ZXIsIHRvIGF2b2lkIHRoZSBwb3RlbnRpYWwKaXNzdWUsIHRoZSBjb25kaXRpb25h
bCBjaGVjayBpcyBhZGRlZCB0byBpbnNlcnQgJ2F1dGhDb21tYW5kJyBpbnRvIHRoZQppbnB1dCBi
dWZmZXIgaWYgbmVjZXNzYXJ5LgoKQWxzbyBmaXggYSBmZXcgcG9pbnRlciBjaGVja3MuCgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3RzczIvdHBt
Ml9jbWQuYyB8IDEwICsrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyks
IDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21k
LmMgYi9ncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYwppbmRleCBjZDBjNmZkMzEuLjIxMWQ4
MDdkNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKKysrIGIvZ3J1
Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKQEAgLTM0MSw2ICszNDEsOCBAQCBncnViX3RwbTJf
cmVhZHB1YmxpYyAoY29uc3QgVFBNSV9ESF9PQkpFQ1RfdCBvYmplY3RIYW5kbGUsCiAgIC8qIE1h
cnNoYWwgKi8KICAgZ3J1Yl90cG0yX2J1ZmZlcl9pbml0ICgmaW4pOwogICBncnViX3RwbTJfYnVm
ZmVyX3BhY2tfdTMyICgmaW4sIG9iamVjdEhhbmRsZSk7CisgIGlmIChhdXRoQ29tbWFuZCAhPSBO
VUxMKQorICAgIGdydWJfVHNzMl9NVV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsICgmaW4sIGF1
dGhDb21tYW5kKTsKICAgaWYgKGluLmVycm9yICE9IDApCiAgICAgcmV0dXJuIFRQTV9SQ19GQUlM
VVJFOwogCkBAIC0zOTgsNyArNDAwLDcgQEAgZ3J1Yl90cG0yX2xvYWQgKGNvbnN0IFRQTUlfREhf
T0JKRUNUX3QgcGFyZW50X2hhbmRsZSwKICAgLyogTWFyc2hhbCAqLwogICBncnViX3RwbTJfYnVm
ZmVyX2luaXQgKCZpbik7CiAgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIgKCZpbiwgcGFyZW50
X2hhbmRsZSk7Ci0gIGlmIChhdXRoQ29tbWFuZCkKKyAgaWYgKGF1dGhDb21tYW5kICE9IE5VTEwp
CiAgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwgKCZpbiwgYXV0aENv
bW1hbmQpOwogICBncnViX1RzczJfTVVfVFBNMkJfTWFyc2hhbCAoJmluLCBpblByaXZhdGUtPnNp
emUsIGluUHJpdmF0ZS0+YnVmZmVyKTsKICAgZ3J1Yl9Uc3MyX01VX1RQTTJCX1BVQkxJQ19NYXJz
aGFsICgmaW4sIGluUHVibGljKTsKQEAgLTQ2MSw5ICs0NjMsOSBAQCBncnViX3RwbTJfbG9hZGV4
dGVybmFsIChjb25zdCBUUE1TX0FVVEhfQ09NTUFORF90ICphdXRoQ29tbWFuZCwKIAogICAvKiBN
YXJzaGFsICovCiAgIGdydWJfdHBtMl9idWZmZXJfaW5pdCAoJmluKTsKLSAgaWYgKGF1dGhDb21t
YW5kKQorICBpZiAoYXV0aENvbW1hbmQgIT0gTlVMTCkKICAgICBncnViX1RzczJfTVVfVFBNU19B
VVRIX0NPTU1BTkRfTWFyc2hhbCAoJmluLCBhdXRoQ29tbWFuZCk7Ci0gIGlmIChpblByaXZhdGUp
CisgIGlmIChpblByaXZhdGUgIT0gTlVMTCkKICAgICBncnViX1RzczJfTVVfVFBNMkJfU0VOU0lU
SVZFX01hcnNoYWwgKCZpbiwgaW5Qcml2YXRlKTsKICAgZWxzZQogICAgIGdydWJfdHBtMl9idWZm
ZXJfcGFja191MTYgKCZpbiwgMCk7CkBAIC0xMDIzLDYgKzEwMjUsOCBAQCBncnViX3RwbTJfdGVz
dHBhcm1zIChjb25zdCBUUE1UX1BVQkxJQ19QQVJNU190ICpwYXJtcywKICAgLyogTWFyc2hhbCAq
LwogICBncnViX3RwbTJfYnVmZmVyX2luaXQgKCZpbik7CiAgIGdydWJfVHNzMl9NVV9UUE1UX1BV
QkxJQ19QQVJNU19NYXJzaGFsICgmaW4sIHBhcm1zKTsKKyAgaWYgKGF1dGhDb21tYW5kICE9IE5V
TEwpCisgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwgKCZpbiwgYXV0
aENvbW1hbmQpOwogICBpZiAoaW4uZXJyb3IgIT0gMCkKICAgICByZXR1cm4gVFBNX1JDX0ZBSUxV
UkU7CiAKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
