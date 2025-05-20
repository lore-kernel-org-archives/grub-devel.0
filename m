Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59E11C3ABDD
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 17:43:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHQzJ-0001Qa-Sh; Tue, 20 May 2025 13:42:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHQzI-0001PT-3p
 for grub-devel@gnu.org; Tue, 20 May 2025 13:42:48 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHQzG-0000pU-BW
 for grub-devel@gnu.org; Tue, 20 May 2025 13:42:47 -0400
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6000f2f217dso6168761a12.1
 for <grub-devel@gnu.org>; Tue, 20 May 2025 10:42:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747762964; x=1748367764; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ltzVbbGnMGw3c2+dIWkELmSGFi7Lk45BFCHy78BDZDQ=;
 b=P/6SASPNE/h/uvKzDegf8IXx3Pa+YdzUro0ok7rZ2DOBbVAq1T5kQLg8dydkbRwnVw
 enDtGAW6ncZpfX3oyr3tor76XP0yOPb8ok+Usl+dtsmTRvRmmnDPC5sx+xa5ESiZb+I2
 0UiFI/rgWBuDOxvKqEpOI9kYb/kW3dns6U7bx1grBcnILqyRG6hqeAXpImRZWwjsPN+J
 /MFOnLodiKPVll/MjW0cOc2p8HAynUpe7DEscBWiA+76WcVH2JbB5/rbmJGgMVq/Jyka
 uAahUhtnRRYSm4EFynHLnhogZo3ggVzajQreRYz2vIImWfw9+RY8gbf/4uJKDT1q9Wae
 eDig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747762964; x=1748367764;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ltzVbbGnMGw3c2+dIWkELmSGFi7Lk45BFCHy78BDZDQ=;
 b=c9MR2klqdy7GdWK2CHzsOLVcUbBsMSJ3gRagtMJAzg97GcT6wDUCMfqOL9an0ocGse
 REMGsgOgHZ9LcJsoT4RrVsy/tKZrwOFvUa8/M3Dl1dlyfdT8O9m0zIQSoF7SouZP4kog
 p2Pn7Xdh8wFW+yBQ+L7LYHNUvIAClcMYLdVUI19+VlOB4ojgLE6z2W9mt6Y2tvRqKz5E
 1PACTBNTGDIgFvgGV97BSR2h5EaabFxcWeDrFbFTii5yXl0HovPXu/017WDNGKQEVHU6
 1vGZAubP3SxTzy1oEeBRcC3gPhSD83pO37QRwbea0pP7WcMcW8L/JEYBm3Ws85J3aDLB
 4HLw==
X-Gm-Message-State: AOJu0YyE6SqaklVJwhnutC+Vb95vSnddWoLwf2hpmeWrOv0GD39j/I3B
 dEtXICokF5aKmQZVLaCQyIGUCetzdb8YB8htdIEA77Rx7aisGWnsI1FT5LzDrg==
X-Gm-Gg: ASbGncsR0cjzib2EU3a3I5sXZYgdt24CR3Ca03utg1BLL374N+qPMOn9wgE0UiXjoaF
 cvnoaplOVWueclElwX9UjtSzcxut7vby053yBnh16l1dqETCDVRrgqfTUly/r0Rajro70qEXCoq
 YgHZXU2uxXrjhW9eaqbfTdITxS331fd9WF2SCzHTHZDZAkDXcgyUqT8HW1d+Ot0sDgBhSFVyazU
 FqhoEVA/+MeBsBbqLAfP1nSl/FA5ubxo+oexk+wGwkbS+1yh2mPvm0bw2BQjXFdfHwpLfdF2s3R
 jjxAWL4CPS01zFgYFP1fukW4OhiWSqtOg9y+M3gZ33lpw5hvr42FNK69pvunM4QiRA==
X-Google-Smtp-Source: AGHT+IHxv/7kbPuqGmMgc0w7NAOeZFjDw/QPo8jmVbojQV/+mWvcWp8YlpGiye7utbhWbfNshjCWHQ==
X-Received: by 2002:a05:6402:90a:b0:5fb:1cbb:9390 with SMTP id
 4fb4d7f45d1cf-60090185bbamr14621043a12.33.1747762963628; 
 Tue, 20 May 2025 10:42:43 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6020e441c84sm1374491a12.38.2025.05.20.10.42.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 May 2025 10:42:43 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [PATCH 1/2] disk/efi/efidisk: Fix memory leak
Date: Tue, 20 May 2025 17:42:05 +0000
Message-ID: <20250520174212.1250-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ed1-x535.google.com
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

RnJlZSAiZHAiIGluIGNhc2Ugb2YgZmFpbHVyZS4KClNpZ25lZC1vZmYtYnk6IEtoYWxpZCBBbGkg
PGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+CgotLS0KIGdydWItY29yZS9kaXNrL2VmaS9lZmlkaXNr
LmMgfCA2ICsrKysrKwogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMgYi9ncnViLWNvcmUvZGlzay9lZmkvZWZp
ZGlzay5jCmluZGV4IDNiNWVkNTY5MS4uMWRiMjk4ODBhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
ZGlzay9lZmkvZWZpZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMKQEAg
LTEzMCw3ICsxMzAsMTAgQEAgZmluZF9wYXJlbnRfZGV2aWNlIChzdHJ1Y3QgZ3J1Yl9lZmlkaXNr
X2RhdGEgKmRldmljZXMsCiAKICAgbGRwID0gZ3J1Yl9lZmlfZmluZF9sYXN0X2RldmljZV9wYXRo
IChkcCk7CiAgIGlmICghIGxkcCkKKyAgeworICAgIGdydWJfZnJlZSAoZHApOwogICAgIHJldHVy
biAwOworICB9CiAKICAgbGRwLT50eXBlID0gR1JVQl9FRklfRU5EX0RFVklDRV9QQVRIX1RZUEU7
CiAgIGxkcC0+c3VidHlwZSA9IEdSVUJfRUZJX0VORF9FTlRJUkVfREVWSUNFX1BBVEhfU1VCVFlQ
RTsKQEAgLTE2Myw3ICsxNjYsMTAgQEAgaXNfY2hpbGQgKHN0cnVjdCBncnViX2VmaWRpc2tfZGF0
YSAqY2hpbGQsCiAKICAgbGRwID0gZ3J1Yl9lZmlfZmluZF9sYXN0X2RldmljZV9wYXRoIChkcCk7
CiAgIGlmICghIGxkcCkKKyAgeworICAgIGdydWJfZnJlZSAoZHApOwogICAgIHJldHVybiAwOwor
ICB9CiAKICAgbGRwLT50eXBlID0gR1JVQl9FRklfRU5EX0RFVklDRV9QQVRIX1RZUEU7CiAgIGxk
cC0+c3VidHlwZSA9IEdSVUJfRUZJX0VORF9FTlRJUkVfREVWSUNFX1BBVEhfU1VCVFlQRTsKLS0g
CjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
