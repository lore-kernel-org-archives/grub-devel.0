Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F1E79C36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 19:06:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1rnF-0005GQ-UW; Mon, 07 Apr 2025 15:06:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u1rnE-0005G2-Lh
 for grub-devel@gnu.org; Mon, 07 Apr 2025 15:06:00 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u1rnC-0008Kj-U8
 for grub-devel@gnu.org; Mon, 07 Apr 2025 15:06:00 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4394a823036so44174305e9.0
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 12:05:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744052755; x=1744657555; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=eiF0tqikn2SYOqTCMSD7sLD1vGeN3JvFRNcXo+MlaoA=;
 b=RC7WHQdDAfdlmMgzplSe+Mbg8fJFa4bigk+qJdKbbMc1VGJmeFv0jnnPjkrejsFOiB
 3B3U91QcEZVmi3yp6rwk7Vk/RAn/lOpIU6xmDF8sy8Aq5dvuXKgskrnlfuzSszNsezcr
 V5b80Fu/4tv8fEUeZXYJzqCTYRUXSYq8podWU4xR6UvE9ym/QpZ4Egnd79gWVz1ePai9
 4ya4ukm+wfzB2e5hMC0QsJkIdaT4FM4D26XwF1O7jM/hBenX75HpAw5kddUeDqI0GYn0
 ZDeyDagLOfVdULVzb1zoThp1ZtWw8RthCJ6rNqFfh4Vi8nx2+Sphj3bScI+xtmogkesU
 axYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744052755; x=1744657555;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=eiF0tqikn2SYOqTCMSD7sLD1vGeN3JvFRNcXo+MlaoA=;
 b=JNxqOHi2CyGD4+KANl+jxFAA5dq66ISB6ibsySEy1RegptQPRJ+FD7dQwPNSKuQD8J
 te92vPhn3SIw28wkXl4PaUpRP87B0xNKQeYtkvFg4DAq3kCsKczVpb6lMPT/qCwmqyee
 0qcJ18wD2Qn3YNgv5iSfT89/ZRr3ra+MuOfo0gOQd9vqGMx7BufFEnCcI9+OLPlMh2lo
 VgD+rKY0u6BfTQpXq4Liy3FWjIJ/BUK++vDVdtm2o2ebrpg9sMTb3ugNzstKgFCKWgmF
 Nzv6s8F709xDhAw0KA/UZKEB5I1sqSTTPMUzNRkEAYI91JkAoWl8IjD30t28izS9PX0D
 wozg==
X-Gm-Message-State: AOJu0Yx9zcWsQCdV3GkDFiAOVHoIFrQeVEsRWcpi5EPMGz7JVcMNnACe
 kGQr6paQlziubtXNbEbXf2ZyLwHXi1cGUIy0TqJMyuGK36x2UL7SeyLgjw==
X-Gm-Gg: ASbGnctq/lQG+T4dyG0hEyEOM6je/91Z4VrHUGtjzz21US9Fu0id3hQ3KB9pIFaoifB
 eOSljSEmS0pKidMUVvkUPb1adM5hB28ULWjExGYbYW7tZwMheaY1R3/8ESLhOzdp5J3pP3EG/y2
 dqWAbILORmPQgRe/L5QBlcza7aVqfelk6Sq2M674EsgtJ/Na8YXRlrjkukf4z4TUcH1nZHJMu6b
 10Yd6e0fMwE2nmDKPdEs38Bdok7ZZDT/yXiADymGqu6szyojAefphTYaXrMOV49NTfm9DlZ6lvU
 4jaPp9hZHhWpeWWFdwdT7+iiJZFOMQE3Kc+5Q378qtQVbO3tLltwMc9WinNHE8eZs5P8xdsvJOo
 =
X-Google-Smtp-Source: AGHT+IFknPJT0Mo8I+ketE1nMA+GMk+sOGrGncioGpCqdp0aqkEZESDQu2QjNq1Vc80ZvN2ocjqRig==
X-Received: by 2002:a05:6000:40c8:b0:399:6d53:68d9 with SMTP id
 ffacd0b85a97d-39d6fd18e6fmr7627741f8f.38.1744052754984; 
 Mon, 07 Apr 2025 12:05:54 -0700 (PDT)
Received: from localhost (95-25-219-158.broadband.corbina.ru. [95.25.219.158])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43ec34a895fsm138260855e9.13.2025.04.07.12.05.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 12:05:54 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] ia64: Reset grub_errno on failure to allocate
Date: Mon,  7 Apr 2025 22:05:40 +0300
Message-ID: <20250407190549.2241164-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x333.google.com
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

VGhlIGNvZGUgZ29lcyBvbiB0byBhbGxvY2F0ZSBtZW1vcnkgaW4gYW5vdGhlciByZWdpb24gb24g
ZmFpbHVyZSwgaGVuY2UKaXQgc2hvdWxkIGRpc2NhcmQgdGhlIGVycm9yLgoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2xvYWRlci9pYTY0L2VmaS9saW51eC5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2lhNjQvZWZpL2xpbnV4LmMgYi9n
cnViLWNvcmUvbG9hZGVyL2lhNjQvZWZpL2xpbnV4LmMKaW5kZXggM2RkMmU4MjM2Li45OWNiMjQ0
ZDggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvaWE2NC9lZmkvbGludXguYworKysgYi9n
cnViLWNvcmUvbG9hZGVyL2lhNjQvZWZpL2xpbnV4LmMKQEAgLTM4Myw2ICszODMsNyBAQCBncnVi
X2xvYWRfZWxmNjQgKGdydWJfZmlsZV90IGZpbGUsIHZvaWQgKmJ1ZmZlciwgY29uc3QgY2hhciAq
ZmlsZW5hbWUpCiAgICAgewogICAgICAga2VybmVsX21lbSA9IGdydWJfZWZpX2FsbG9jYXRlX2Zp
eGVkIChsb3dfYWRkciwga2VybmVsX3BhZ2VzKTsKICAgICAgIHJlbG9jX29mZnNldCA9IDA7Cisg
ICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKICAgICB9CiAgIC8qIFRyeSB0byByZWxv
Y2F0ZS4gICovCiAgIGlmICghIGtlcm5lbF9tZW0gJiYgKCFyZWxvY2F0ZSB8fCBncnViX3N0cmNt
cCAocmVsb2NhdGUsICJvZmYiKSAhPSAwKSkKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
