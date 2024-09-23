Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C26B5CF9C5B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 05:55:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssc1R-0000mX-S7; Mon, 23 Sep 2024 01:54:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1P-0000mO-73
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:07 -0400
Received: from mail-qv1-xf30.google.com ([2607:f8b0:4864:20::f30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1N-00030N-Oq
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:06 -0400
Received: by mail-qv1-xf30.google.com with SMTP id
 6a1803df08f44-6c358b72615so35953846d6.0
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 22:54:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727070844;
 x=1727675644; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DOXAeqJllTtGsR+3m4eDM3nviUgSSGFD5eb+P3rNrvI=;
 b=QDalEifqJhWb3anPImryHRWz/+bDUmEMrA9mlOrzPUh0YEl+zsMjKePVjA/YVEkLUK
 MHSc+qABwDx9Pp2iSTignC9lpS0cDDBo07fZ/ETggy/GSQXzvWGLN8CKf2uzZlidB1Rm
 rEGvfDDNW5pR3BpEXMahsTtDR5A0GjjDa/Jlb/WwakVHue8/VRxMQ4ePUd8f+FBTPUQb
 QYg2C79wS85hw3HkxXo56z2/et5xyR5lp9wNkfgFYT/kTrfvd0BCJIpgWqm7GMWLvYsl
 Z96Q0ILaMiYWvlW/6+pmD0zEfszGkSNm6NL0lNM+44021ygGPZsudpWCp4jXRaCDuLiE
 Z4/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727070844; x=1727675644;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DOXAeqJllTtGsR+3m4eDM3nviUgSSGFD5eb+P3rNrvI=;
 b=nEgZc5N85EUfzB9Zp+y9T8TBpXZIwkIrKi0LhfTbvR+p3AFH+E+vNa7g5boYqqC0Jn
 m8c1zWeJ1yWpAJzal3ocNrWP4J+4i7LuLyxDw0I11Cb6GGl1B0NGxckoM7HiY8/TlrCn
 5AtIQTur9S25NPWIsI0+kKXMT0YUQ3jUF/jL5LquJB1K+Cle30hZcyBNH9wR5nW4oUCH
 /PXwWGMWlR7pMaUWREgBpFI1ttI00PE0NlVD4GQBql0E23D2ORcq6vi+Zxr/OGhuXjLt
 xewKupjZouycImq2uFdD+6OJJm/w13PSMhFV6gV/Gsr3IZybHjs0BmzwwoGbZ49XWSej
 MTjQ==
X-Gm-Message-State: AOJu0YyY7YeqBaRn01xpuhE5bZYZfTaXyQCHaQN6ErwtmT723/yZ5NwX
 pI9MeRCneBpE7WIYISGP2VUZ+cc/v5nGlGjPBMd2EOcQxwVxxubLzV0G2DUvRmppcE4wXol9nNk
 =
X-Google-Smtp-Source: AGHT+IGQB86eBVRd1DiKooZQB1v7WktydzRsAk/QMGbEij00GtRNsRaViR5hHEFD2wjDzrX6YVOw+Q==
X-Received: by 2002:a05:6214:4411:b0:6c3:5b2a:e3d6 with SMTP id
 6a1803df08f44-6c7bc83703amr162460936d6.43.1727070844517; 
 Sun, 22 Sep 2024 22:54:04 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e586c58sm43725906d6.140.2024.09.22.22.54.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 22:54:03 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] tests: Cleaup the cryptsetup script in
 grub_cmd_cryptomount unless debug is enabled
Date: Mon, 23 Sep 2024 00:53:20 -0500
Message-Id: <2efda68605827b7ac0dffd29d88518c992686b65.1727070469.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1727070469.git.development@efficientek.com>
References: <cover.1727070469.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f30;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf30.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhpcyBmaXhlcyBhbiBpc3N1ZSB3aGVyZSB0aGUgZ3J1Yl9jbWRfY3J5cHRvbW91bnQgdGVzdCBs
ZWF2ZXMgYSBmaWxlCndpdGggYW4gYW1iaWd1b3VzIG5hbWUgaW4gdGhlIC8gZGlyZWN0b3J5IHdo
ZW4gVE1QRElSIGlzIG5vdCBzZXQuCgpSZXBvcnRlZC1ieTogVGhvbWFzIFNjaG1pdHQgPHNjZGJh
Y2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRA
ZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIHwgMyAr
KysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy9n
cnViX2NtZF9jcnlwdG9tb3VudC5pbiBiL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCmlu
ZGV4IGY0ZDhmMzU0NzNkMC4uNWRkZjg5YzA4NzU2IDEwMDY0NAotLS0gYS90ZXN0cy9ncnViX2Nt
ZF9jcnlwdG9tb3VudC5pbgorKysgYi90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgpAQCAt
MzcsNiArMzcsOCBAQCBmaQogCiBDT01NT05fT1BUUz0nJHtWOistLWRlYnVnPSRWfSAtLWNzLW9w
dHM9Ii0tcGJrZGYtZm9yY2UtaXRlcmF0aW9ucyAxMDAwIicKIAorZGVidWc9JHtHUlVCX1NIRUxM
X0RFRkFVTFRfREVCVUc6LSRHUlVCX1RFU1RfREVGQVVMVF9ERUJVR30KKwogX3Rlc3RjYXNlKCkg
ewogICAgIGxvY2FsIEVYUEVDVEVEUkVTPSQxCiAgICAgbG9jYWwgTE9HUFJFRklYPSQyCkBAIC0x
ODIsNCArMTg0LDUgQEAgZXZhbCB0ZXN0Y2FzZSAiJ0xVS1MyIHRlc3Qgd2l0aCBzZWNvbmQga2V5
IHNsb3QgYW5kIGZpcnN0IHNsb3QgdXNpbmcgZGlmZmVyZW50IHAKICAgICBAYnVpbGRkaXJAL2dy
dWItc2hlbGwtbHVrcy10ZXN0ZXIgJExVS1MyX0NPTU1PTl9PUFRTICRDT01NT05fT1BUUyBcCiAg
ICAgICAgICItLWNzLXNjcmlwdD0nJGNzc2NyaXB0JyIKIAordGVzdCAtbiAiJGRlYnVnIiB8fCBy
bSAiJGNzc2NyaXB0IgogZXhpdCAwCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
