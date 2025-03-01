Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9B65BC021B8
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 07:51:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toHd6-0002sy-62; Sat, 01 Mar 2025 02:51:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHd0-0002s3-GL
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:18 -0500
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHcy-00074Z-QF
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:17 -0500
Received: by mail-qt1-x833.google.com with SMTP id
 d75a77b69052e-471fabc5bf5so13942481cf.3
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 23:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740815475;
 x=1741420275; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t5LQm6ZYYAM173PZhVHzfVvW0GR1vUznERgAT3zUt/E=;
 b=Rq7+3l/4ktpaP37P+5JRogSp62b4TouxonglC2E5epsaTak3U/V0gCvctUT9ONzK0j
 S3SO+fnyJ/pPWoy4ONF80uMuzOaPRG0StuE+VWumnF/mlup6L3nGvhcMHPaZ24mU+yy1
 s6giG1fA/xKajgweUOpzPBGLz7B6JHzSryqIRp8O2/Hq4br5M878gSASxrhkfJf8BxLg
 dWpl8PIPm1f6FdFXvb3GqFPLKl8HnhfFlcl3brGYm3HTFIRYKPBWlA+A0dYJgKG3xGlQ
 sse7BbqdwqUkicK1SKWfiwBf7Bjt8RBP/gdAqNPqPXgDwHbCccLMNuicD3H/rjteYXxX
 GgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740815475; x=1741420275;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t5LQm6ZYYAM173PZhVHzfVvW0GR1vUznERgAT3zUt/E=;
 b=QNZd8okb+62tA8NYcnLI5S/Ldxj6MJIBrMhNVU1A9wnkqmP1YFlu97sywqGNJvgbmK
 0B0znUO+JMuIS0oMXj0DV7ibgbZpd3xhe4UsbQoATbnbsfgkB2uAdzrZvjfbxlZXn3qB
 UEvzTeNJqWJmxzd9TtzSXtmK0ZbotQWd3QhazysOLVaVDzmhi5oBbkdPZPMmPrVebi3C
 L7OK6/qSwADCTutvOGfrHSoJMWuQuYRAT5x5zKxsyTiQeSVAQVOtjDANqSm6jgwwH6Nr
 T8F5ZebQ9kZEX4fVfBse1aVq0C3yTyi/p1/Ub3wdeyde0Y7/dIhHintCoQ35rWZJFTeF
 Pepw==
X-Gm-Message-State: AOJu0YzA8PRhuh5uooQByDbJn5gGoP7jqvGK/cHgBRYxGGBcbqfrrpu/
 C37CmWhw9YzHzUNtXlvtM+DLSMppfyXJ4518sPtMjOWMvzN9EYyQ6tmFVThs3h2xmOEc6ZKS8Ic
 =
X-Gm-Gg: ASbGncvYvMVAzivcbKgkJWHd4sw96sXaO7sj1rRWskUATnSbtVJoiS1w+lKHUusOdEZ
 11MHAXZl2Lky0JaebyHxpo3TGGnpguTIaszhUXyse8dcMTXyVh5fTkxK+/m81EeMTi1ENa0TzTx
 LK95MptkSranI78Y3OYiaLcqIjQwUMXjUObOVpVfLhN5tnf1T+38rGgsIvQCjxIV4otd+BDZLII
 tQKZwqQa9xQJZdvsTZswJcVlIHvYqe5UVyqKetSRsm/s6cM+s9wxoIqFGhkyrAW39FNWLgQ7M1M
 zkmWK5PSwb10yTKM4Lpqu21guf2ISX9++jh8qh6z5KtuIj86sevS/imDWDh+qKb1Ew==
X-Google-Smtp-Source: AGHT+IHKEeL0KrLwxE4TKBWWK3+a0OPsKB35hJwCpKMt+XtsE0CQYJjm9xhpteSaOLhGDcDdwwL0mg==
X-Received: by 2002:a05:622a:1108:b0:472:1e5:d577 with SMTP id
 d75a77b69052e-474bc10d546mr96006741cf.49.1740815475260; 
 Fri, 28 Feb 2025 23:51:15 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-47472409a9fsm33666181cf.56.2025.02.28.23.51.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 23:51:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 4/6] commands/ls: Output path for single file arguments
 given with path
Date: Sat,  1 Mar 2025 01:50:22 -0600
Message-Id: <0a6e6c6d5c1ec022812f737b80538b6bf9829be5.1740814921.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740814921.git.development@efficientek.com>
References: <cover.1740814921.git.development@efficientek.com>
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
dWItY29yZS9jb21tYW5kcy9scy5jCmluZGV4IDFiNDQ3YWNmN2MzNC4uODg2NDQxNTc1Y2FjIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvbHMuYwpAQCAtMTA4LDYgKzEwOCw4IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVu
YW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAKICAgaWYgKCEgY3R4
LT5sb25nbGlzdCkKICAgICB7CisgICAgICBpZiAoY3R4LT5maWxlbmFtZSAhPSBOVUxMKQorCWdy
dWJfeHB1dHMgKGN0eC0+ZGlybmFtZSk7CiAgICAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmls
ZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKICAgICAgIHJldHVybiAwOwogICAgIH0KLS0g
CjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
