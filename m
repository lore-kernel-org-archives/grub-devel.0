Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86629C3ABCB
	for <grub-devel@archiver.kernel.org>; Mon, 12 May 2025 19:16:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEYcv-0002fx-FY; Mon, 12 May 2025 15:15:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEYcq-0002fI-8z
 for grub-devel@gnu.org; Mon, 12 May 2025 15:15:44 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEYcn-00009d-Hz
 for grub-devel@gnu.org; Mon, 12 May 2025 15:15:42 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-3a1f5d2d91eso2657150f8f.1
 for <grub-devel@gnu.org>; Mon, 12 May 2025 12:15:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747077338; x=1747682138; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=9nS7Nz6hUAx8Khk80bf0uWdXKQa1SR/p/vKWlXyL+fI=;
 b=kT0ffKfwKkIbM/FRx5lrNW2KfBg2Gb128cEXp8UwKMCf6hOyfleFglvfzVpmFHjHRE
 oJa/oqAZdvKfzCS4S5yCD85djrTavHlRRZyQFUlVxpQw7UFQPVvUepshuhF6WNZiG/ei
 3Kkn1/2FrZmDlOyi47bvK9Rh7qwCAZm8R3igAYGMEpwWz0qghpwnlFK5AkxBol3sd0OZ
 njEr49ihk1U+XQAqAtN49K5fLVFNHn/GaaItf5tMBZTYcTgk5fyxJMpmNSNOybF23HiX
 avIXEPgy91TSlIRjAvqkoMMy3VHKp4KezVsPLgSAJFLbJ81U6NV/qR4z/1X2QnxwbEAF
 MY5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747077338; x=1747682138;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9nS7Nz6hUAx8Khk80bf0uWdXKQa1SR/p/vKWlXyL+fI=;
 b=EFD6igM89RT40Sn54CKhU53dkrB/615IHzjAMf1LHGuuI6uETZiEDb4frDjXJJaCSB
 38fG2A5dl2uyXnhwxPuRrjCcaimR4Qjn4RU6ScTdohD88nPnef/qJ79DtsgDw+1PlZmE
 GSs4uAw7ZomJyYedt8WDdJoOO+QcXRMp794z1WYo8xR60wHS5Fo8b2YU8DQxMkYwlzUp
 /8qzEpyKim7KRPg58+lTr+UBUnhFpvOZe+E8jFl63Wxd2PpjBlEZ4yeEtxPdMR6OwLTf
 g9daomMpF4pk/JtODle1hvMR85mY7Tex4qSYFlfZ6nOHn5zBWRklupJcBGom+jTWx5F3
 5F4Q==
X-Gm-Message-State: AOJu0YxxHSxQcggiU5zRb3USYraT6SRtK4I+lbgNnNr3euFym7xnltvD
 CRTcSFfd/zA8IaxQd9Lg/RKXG5rSaJu/xKgb05hf6RtOFvB3ljmwMWqFdhRx
X-Gm-Gg: ASbGnctyLeYjXyTAWRd+fvUEpkl7xH76A60RKvIY+sR94FJBR4qWl4Hv8vRdSaaJqKI
 4SqGUyhMsiR34UXKFaaMGy4yry/uYzlXAMxY1oDu0U4BZd7rF2ga1DIOuFKzyp9hIyJd4fjfc8y
 TVjsZJuMxtLQ8kU94B5zjucyV5CFWF0YmQk6NSKab3M1CB+SGiYYP1pGJZ1V+jqwsq5+wPmmTSp
 qo9ZBo/G2frShF8y4PzVEv2+izl8QA3rEcS2yHR+6OE9QyS5UGA3WeaTTIc7xqze/pLFeUFsePs
 FtFPd/TvOUDxa7vrJ0K4h1X5uW/uZb/5Ghz1qdW9suKXhCg1E4xniBoi11wMWWr8rvpd0MWmZky
 8
X-Google-Smtp-Source: AGHT+IH40F+oZ31noUjaiCneOpu0cLxYf42/+5ir/ScNddja6kDH/YNq5dCeuMFSQI9BnadB8Ofd5w==
X-Received: by 2002:a05:6000:2dc2:b0:3a0:880a:144f with SMTP id
 ffacd0b85a97d-3a1f642a224mr11727251f8f.6.1747077337452; 
 Mon, 12 May 2025 12:15:37 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a1f58ecccbsm13525676f8f.32.2025.05.12.12.15.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 12 May 2025 12:15:37 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH v3 0/1] loader/efi/chainloader: Enhance error message of
 chainloader command
Date: Mon, 12 May 2025 19:15:08 +0000
Message-ID: <20250512191508.1313-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x42c.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCldlbGwsIGkgdGhpbmsgdGhl
IGhleCBvcHRpb24gaXMgc2ltcGxlciBpbiB0ZXJtcyBvZiBjb2RlLiBPciBtYXliZSB3ZQpuZWVk
IHRvIGhhdmUgY2VudHJhbGl6ZWQgZnVuY3Rpb24gZm9yIGFsbCBVRUZJIGVycm9yIG1lc3NhZ2Vz
LCBob3dldmVyCnRoaXMgd2lsbCBjb21wbGljYXRlIHRoaW5ncyBhIGxpdHRsZSBiaXQgYXMgaXQg
cmVxdWlyZXMgbW9kaWZpY2F0aW9ucy4KCkp1c3QgdGhvdWdodCBtYXliZSB3ZSBjYW4gZXh0cmFj
dCBoaWdoIGJpdCBhbmQgdHJlYXQgbGlrZSBpbnRlZ2VyLCB0aHVzCmFsaWduIGNsb3NlIGFzIHRo
ZSB3YXkgc3BlYyBkb2N1bWVudGVkLgoKU2lnbmVkLW9mZi1ieTogS2hhbGlkIEFsaTxraGFsaWlk
Y2FsaXlAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMg
fCA4ICsrLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgYi9n
cnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCmluZGV4IDg2OTMwN2JmMy4uZWNkY2Uy
MzkzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCisrKyBi
L2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKQEAgLTkxLDcgKzkxLDcgQEAgZ3J1
Yl9jaGFpbmxvYWRlcl9ib290ICh2b2lkICpjb250ZXh0KQogCSAgICB9CiAJfQogICAgICAgZWxz
ZQotCWdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgInVua25vd24gZXJyb3IiKTsKKwlncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3Qgc3RhcnQgaW1hZ2UgMHglbHgiLCBzdGF0
dXMpOwogICAgIH0KIAogICBpZiAoZXhpdF9kYXRhKQpAQCAtMzQ0LDExICszNDQsNyBAQCBncnVi
X2NtZF9jaGFpbmxvYWRlciAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVz
ZWQpKSwKIAkJCSAgJmltYWdlX2hhbmRsZSk7CiAgIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VD
Q0VTUykKICAgICB7Ci0gICAgICBpZiAoc3RhdHVzID09IEdSVUJfRUZJX09VVF9PRl9SRVNPVVJD
RVMpCi0JZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIm91dCBvZiByZXNvdXJj
ZXMiKTsKLSAgICAgIGVsc2UKLQlncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3Qg
bG9hZCBpbWFnZSIpOwotCisgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5u
b3QgbG9hZCBpbWFnZSAweCVseCIsc3RhdHVzKTsKICAgICAgIGdvdG8gZmFpbDsKICAgICB9CiAK
LS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
