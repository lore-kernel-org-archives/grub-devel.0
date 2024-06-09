Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4BA0DC25B76
	for <grub-devel@archiver.kernel.org>; Sun,  9 Jun 2024 02:23:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG8Cp-0006tC-JE; Sat, 08 Jun 2024 22:22:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG8Co-0006t2-30
 for grub-devel@gnu.org; Sat, 08 Jun 2024 22:22:50 -0400
Received: from mail-vs1-xe2b.google.com ([2607:f8b0:4864:20::e2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG8Cl-00043T-C1
 for grub-devel@gnu.org; Sat, 08 Jun 2024 22:22:49 -0400
Received: by mail-vs1-xe2b.google.com with SMTP id
 ada2fe7eead31-48a39b54e22so972065137.3
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 19:22:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717899765;
 x=1718504565; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=EqyLdqZDbe6fj0j2tm+d4VXGkCZAYXpJTjrn+t39bng=;
 b=dQq68ADQ5CD8w381WukztRt7ZOfPBChykznBNNPmGfQCAmrxSs7Rq3WvtShR0dWw0E
 uTk/X5Y0xNulEs6CZX5BE8Rf2f41MjWpVnki7wW3Ktr/vr8j2FhNbuaKhue/0uKiEe8i
 AjJ2b4HN8ZWIT3E47fzgm2gNDyvQbHP602vjxVnkIMxW6eLtOMW7yW6nL3KafQrMPqXO
 tF+Jey2li9gy5J+2fta37LflxsS60eL7ykT086cFCyaQhnbk/CvIyA29jZn3dpGqGhvN
 Y37MrO7DzPDkB3Qo7Io3jVVzY9iVVdPV0uAfVdo8H69vTGujQ8Rz8wfZ0AQLxXVXzNkH
 j1JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717899765; x=1718504565;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=EqyLdqZDbe6fj0j2tm+d4VXGkCZAYXpJTjrn+t39bng=;
 b=wMdPJNiydIetDP3/JpsepojYQ7ftNyUrMwoD6XV6FyT16C6Unwrt+oh+2KNJx0Umrj
 qBQfthMVnsGorZwvlj3E08SzidQJjW192a3QsewHB8fZQErRHc3rUiIobjnnV6Ph7Rnf
 FV8Iddco/zcZCNh/MOf2+o+2KY0r0pngmeL8BwLSMn9ITPEfnlDUD66SwojCiAsIVVN1
 euEUywdfjTs0XDD+0mw0KGeQvJhyBDx/Yzn98GFk1Efnzh6VMSYJOGShVelYmFrcH/Ee
 6WIW5toatWOdeRMkuBOTchWjUWkYbNrTm068x2WAZuBlyMczlrwDPoZW26wfpLU4xkhA
 IyTw==
X-Gm-Message-State: AOJu0YxbgLS/4efZ6vAex1E+GdSucjzKSKqwqNXSJ1fxr37j+YGbqQjI
 Ez2uAZ48EgbRwtJXy/QD3EPBb8dEcz+OsqyRPdds00vpDYEfQN8Nzq4eiPe2I2EoW//JtGTcFdl
 +lw==
X-Google-Smtp-Source: AGHT+IFhajVGB9UuzLnHUgFx2t8AADZCn8e/CmLh+Z+0E1MOrjR1dxSfilfW2VSALU6O/XiV9R5N+A==
X-Received: by 2002:a05:6102:396d:b0:48c:4280:4489 with SMTP id
 ada2fe7eead31-48c428047cdmr2443384137.0.1717899765163; 
 Sat, 08 Jun 2024 19:22:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-79532813bcbsm301689085a.17.2024.06.08.19.22.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 19:22:44 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-shell: Print gdbinfo if on EFI platform
Date: Sat,  8 Jun 2024 21:22:31 -0500
Message-Id: <20240609022231.172891-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2b;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

QWxsb3cgdXNpbmcgR0RCIHRvIGRlYnVnIGEgZmFpbGluZyBRRU1VIHRlc3QuIFRoaXMgb3V0cHV0
IGRvZXMgbm90IGNhdXNlCmlzc3VlcyBmb3IgdGVzdHMgYmVjYXVzZSBpdCBoYXBwZW5zIGJlZm9y
ZSB0aGUgdHJpbSBsaW5lLCBhbmQgc28gd2lsbCBiZQppZ25vcmVkLgoKU2lnbmVkLW9mZi1ieTog
R2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB0ZXN0cy91
dGlsL2dydWItc2hlbGwuaW4gfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiBiL3Rlc3RzL3V0aWwvZ3J1
Yi1zaGVsbC5pbgppbmRleCBjMDY3MWNjNDY5OTkuLmFlNWY3MTFmZTI2YyAxMDA2NDQKLS0tIGEv
dGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgpA
QCAtNDU1LDYgKzQ1NSw5IEBAIGhhbHRfY21kPSR7aGFsdF9jbWR9CiBleHBvcnQgaGFsdF9jbWQK
IGVuYWJsZV9wcm9ncmVzc19pbmRpY2F0b3I9MAogZXhwb3J0IGVuYWJsZV9wcm9ncmVzc19pbmRp
Y2F0b3IKK2lmIFsgIiR7Z3J1Yl9tb2RpbmZvX3BsYXRmb3JtfSIgPT0gZWZpIF07IHRoZW4KKyAg
Z2RiaW5mbworZmkKIEVPRgogCiAKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
