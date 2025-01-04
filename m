Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DE7AE77197
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 08:59:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTzzp-0004B2-DB; Sat, 04 Jan 2025 03:59:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzm-0004AY-Nx
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:59 -0500
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzl-0000DN-B0
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:58 -0500
Received: by mail-qt1-x833.google.com with SMTP id
 d75a77b69052e-467918c35easo14368331cf.2
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 00:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735981135;
 x=1736585935; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wckLJxi/YVbaeyLRAZ2tcP04RagumYKO4Pz7Rkq8Zog=;
 b=Cf3gcvnIVwe6SItf91XAU9pq7lVfIZKt+bD+Qr/fcZnJvkJ+plBAiZ1xHNhNV3gmka
 FRwkTHpzLAvVJiqj8NoLp19KaE5x+006Rrk4WAebD0zr5922x7rnh0TxuxL5j5+Rd0Go
 o86DAvfBhxJGvgtac8q5X3TshTChPWW2t/fiVtgnn/YPaJEj0NRCOnfxhy1zq1oNJXWK
 lGH5CaZiaQqH0el8gnoNsQ74Nz/Y4ASBhOP/xcWDUZvh31swwmJcOcX07LcL6zScD33x
 Kc5OgqiFy3cG7YHWxDl6d1yKeiQOnyWqdQbVf/L49MJvaBP4Z+A1llLQSfPStH8HrqpY
 gHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735981135; x=1736585935;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wckLJxi/YVbaeyLRAZ2tcP04RagumYKO4Pz7Rkq8Zog=;
 b=wOm48q8zI4Llc98hIAbImhMfQm6aLhcmSFqwnP/8z8VRNDZVSvULfua9CH/3dejpov
 yMTsdNCw4WXQdEH73SwCMFdCPlzKwZWd+kGKK2cMVL8Zqb9iJpGA1O14KYOhTh+gABgX
 4nQpiNnyCkISCiEJf4Y3vrlOPf09+rkvuCcES2ckGg1EF/+tX1SsGYNdxjlwN8tWRqFn
 FdzYSQHx5SSBCd/p8Q1RgofTNEVcXHhjgKsgJaRBdmM78Qa34ayyRbgeLjE6avg/waYZ
 6+F/Rx+XoHvWlRVsYCPcpmsMjAAfBE/fLHBpwphyjEdMkCcOomFVXOEyKkdyqeyTRVgr
 aUEg==
X-Gm-Message-State: AOJu0YyXSrowNXgtShSQLYb4I1UrfE/rylVggwtWVWrGNG0+VcJIcvri
 f2afGdkftiP+6vjU8TVi7GNo+gHTMBCYdvskYHvEsAXWALZnWJ5lJzyEls/IkxzdsNORPnCgKm4
 =
X-Gm-Gg: ASbGncu8eD/OKy3riem6mqG9McyMAzdmu9AXi0u/PmFDu4T6DNPCz2Dk/Qv2GFKZ//L
 gpe1LaxJcHrouhmIRqFfQAGvpxhPsr6rWQMI8XVs0i3oY5gjWxNQn3tt3MjLaEWN71yVoaBv/Ct
 eyn3cOyYFMHk94R3FzxwEUgpthgioQ1dGUeJHPkio+uvsgI+6khb1CCPg7Uo0RQk/dTsuh1kiCO
 QIHQTi5Pw+KMp7WT0eDnXR5v+/gcqxNhvs6pY3ZR+FPv5/7zBc4w6rCS4egqy+pjU7JAx6X/cy7
 rg==
X-Google-Smtp-Source: AGHT+IFDCyqRgnjTvMLWPEODenWwnSYO1TDjqe2hZpgcA1XB4AWQLB8riOdkEcB5ZUvBaZ7hVhV1gw==
X-Received: by 2002:ac8:5916:0:b0:466:a41a:6448 with SMTP id
 d75a77b69052e-46a4a8dcc66mr754667001cf.18.1735981135604; 
 Sat, 04 Jan 2025 00:58:55 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-46a3e67e461sm153184371cf.24.2025.01.04.00.58.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Jan 2025 00:58:54 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 4/6] commands/ls: Output path for single file arguments
 given with path
Date: Sat,  4 Jan 2025 02:58:26 -0600
Message-Id: <5a1618235b6e28b08191bb0ac5472063249ef985.1735980571.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1735980571.git.development@efficientek.com>
References: <cover.1735980571.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9scy5jCmluZGV4IGIwZjEzOWNmMTMzYS4uZTY3MTMxM2U2YTBlIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvbHMuYwpAQCAtMTA4LDYgKzEwOCw4IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVu
YW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAKICAgaWYgKCEgY3R4
LT5sb25nbGlzdCkKICAgICB7CisgICAgICBpZiAoY3R4LT5maWxlbmFtZSAhPSBOVUxMKQorCWdy
dWJfeHB1dHMgKGN0eC0+ZGlybmFtZSk7CiAgICAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmls
ZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKICAgICAgIHJldHVybiAwOwogICAgIH0KLS0g
CjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
