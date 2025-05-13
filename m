Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1BDBDC3ABCC
	for <grub-devel@archiver.kernel.org>; Tue, 13 May 2025 11:04:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEnQU-0000GM-3O; Tue, 13 May 2025 07:03:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEnQT-0000GD-1j
 for grub-devel@gnu.org; Tue, 13 May 2025 07:03:57 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEnQR-000502-H4
 for grub-devel@gnu.org; Tue, 13 May 2025 07:03:56 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-43cf848528aso47364725e9.2
 for <grub-devel@gnu.org>; Tue, 13 May 2025 04:03:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747134234; x=1747739034; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=PMQO4/UjZUB0qKBLVQZ1L1aByaAi171uM3NA/NRVrMY=;
 b=LA4mailvvxaeqsDB1vZM+7Clwui96Ky1Oy3AmehsP6v1NXHWGrJsVoRD8yEfhS/ezC
 qzOiKR7PLvAJDgZ/Q2zIh5ExBDViIDb6a0W/JBV+FlndPSEXFfNwqGyjrHlNq7YCHzRh
 YNX04UOIWyg8WdZjOTt8qfHjq0mzHLJsxLhipRUr+OFWhb93rzYyPsZg8C4xc/1ep1Pf
 lA3Fk67VntW6aHgSAEnm/7SHCL9f9T2sXg33yZOitQ7T11j4cvscSQm/LfsQ7ANBiMwM
 XWbACTwNqPB6cFPzlvQ+8PhVi7ouAkpapkbnKXLp5XM6COjBw9XcEhPwtMmUNezZFZ6S
 nyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747134234; x=1747739034;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=PMQO4/UjZUB0qKBLVQZ1L1aByaAi171uM3NA/NRVrMY=;
 b=OCvTdGAXHjHUtxsZoXS8oVQWMgcYRgm3lv+qpG2pjA3twmXzagxRMHXwmbtLF1aqfu
 BMj5c125W3IZdCPn6IDc7x1wnbPVRLVMxU7iI7jYadDnHacCI/vYG15ykSHKbTZYNFea
 zKsCS3Bgk79kUIPFONpV9eunffUFcPgRXy2JaARebcGxs7jjbs7I8HT76CFgK2c9MTpX
 91jGsITCPhI//uqW0/8yU9lRyFsC8/JSV9GXrj0k5SmZYi8iBI6ltzsqavcNJGLkF7YE
 7S1z72tuiOZ1ui1zO0KsgZMaNb8/68qaWZ7rmE3cDS2uEsE5NB8HdICrE9ijs088HdOO
 tQ0A==
X-Gm-Message-State: AOJu0Yyqzjqpjwe5ZtRj//b6e4aYYiyMRbASFOj9/rggJ75B2f4ojGIm
 SzPQrrsUKj4cnvn88DgxoS33PELTL9tXd7WpdPmAi8UboxGyYj0UU/W2TIoN
X-Gm-Gg: ASbGncvZ3SwvR+3jFkROnyepNfRyzjTraeBQ3yfiTtdtZWrYwUfPM3ev3OyxKi4/a34
 /YuiRQVmCU62zR4fTSyX6mn57Q1U0/qrfdG97yPLmnL6/v6c5N4XT6ro3Dv9jCWRtw+SIO60cI1
 tDRnOzZ6k0VoLUbklombo7qAl8G7rUTqnuiZPbfgoXoffiDlT8FrAFypa4bc9KJfmxmUdTzrbl9
 6u260/t3qkMzYajRm4BnDXsMtX6E9giErp4V6W9TAt37nKTQ4xK+S5Yb9jdgbyF2GL+9sslKavf
 MOqB5x2OJPuTjOssxk5kFpPX0xKu0ntd4Lu0o3pOXFF3zLPcCNfnIMiVmHttQ7tshg==
X-Google-Smtp-Source: AGHT+IH7un/VQ3cmeF9rKaFg9+9RN5We0lBdBW+sSS08M7oJwhVRlUEDgEsT29ik0Lrz4DbGqaar8w==
X-Received: by 2002:a05:600c:548d:b0:43c:f64c:44a4 with SMTP id
 5b1f17b1804b1-442d6d3710amr144597235e9.8.1747134233342; 
 Tue, 13 May 2025 04:03:53 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-442cd2b2050sm206661645e9.0.2025.05.13.04.03.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 13 May 2025 04:03:52 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH 1/2] loader/efi/linux: Fix memory leak
Date: Tue, 13 May 2025 11:03:25 +0000
Message-ID: <20250513110325.1586-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x32a.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkl0IHdhcyBmb3Jnb3R0ZW4g
dG8gZnJlZSBtZW1wYXRoIGVudGlyZWx5LgoKU2lnbmVkLW9mZi1ieTogS2hhbGlkIEFsaSA8a2hh
bGlpZGNhbGl5QGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwg
OSArKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvbGludXguYwppbmRleCBiNDVhM2NjNjEuLjdjN2RiM2UzYSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2Vm
aS9saW51eC5jCkBAIC0yMTIsOCArMjEyLDExIEBAIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9p
bWFnZSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKIAkJ
CSAgKGdydWJfZWZpX2RldmljZV9wYXRoX3QgKikgbWVtcGF0aCwKIAkJCSAgKHZvaWQgKikgYWRk
ciwgc2l6ZSwgJmltYWdlX2hhbmRsZSk7CiAgIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VDQ0VT
UykKKyAgeworICAgIGdydWJfZnJlZShtZW1wYXRoKTsKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UgMHglbHgiLCBzdGF0dXMpOwotCisg
IH0KKyAgICAKICAgZ3J1Yl9kcHJpbnRmICgibGludXgiLCAibGludXggY29tbWFuZCBsaW5lOiAn
JXMnXG4iLCBhcmdzKTsKIAogICAvKiBDb252ZXJ0IGNvbW1hbmQgbGluZSB0byBVVEYtMTYuICov
CkBAIC0yMjgsNyArMjMxLDEwIEBAIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1
Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKICAgbG9hZGVkX2lt
YWdlLT5sb2FkX29wdGlvbnMgPQogICAgIGdydWJfZWZpX2FsbG9jYXRlX2FueV9wYWdlcyAoR1JV
Ql9FRklfQllURVNfVE9fUEFHRVMgKGxlbikpOwogICBpZiAoIWxvYWRlZF9pbWFnZS0+bG9hZF9v
cHRpb25zKQorICB7CisgICAgZ3J1Yl9mcmVlKG1lbXBhdGgpOwogICAgIHJldHVybiBncnViX2Vy
cm5vOworICB9CiAKICAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9CiAgICAgMiAq
IGdydWJfdXRmOF90b191dGYxNiAobG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsIGxlbiwKQEAg
LTI0Miw2ICsyNDgsNyBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRk
cl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgIGdydWJfZWZpX2ZyZWVf
cGFnZXMgKChncnViX2FkZHJfdCkgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsCiAJCSAgICAg
ICBHUlVCX0VGSV9CWVRFU19UT19QQUdFUyAobGVuKSk7CiAgIGxvYWRlZF9pbWFnZS0+bG9hZF9v
cHRpb25zID0gTlVMTDsKKyAgZ3J1Yl9mcmVlKG1lbXBhdGgpOwogdW5sb2FkOgogICBiLT51bmxv
YWRfaW1hZ2UgKGltYWdlX2hhbmRsZSk7CiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
