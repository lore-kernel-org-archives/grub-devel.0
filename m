Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1EDCAC3ABC9
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 19:10:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uG0S3-0004gI-9t; Fri, 16 May 2025 15:10:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0S0-0004fq-BB
 for grub-devel@gnu.org; Fri, 16 May 2025 15:10:32 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0Ry-0008Ao-KH
 for grub-devel@gnu.org; Fri, 16 May 2025 15:10:31 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-442f5b3c710so18403585e9.1
 for <grub-devel@gnu.org>; Fri, 16 May 2025 12:10:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747422628; x=1748027428; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=i1vVoeIxhrTafhUyWUeBFanoF5HQ6V7J22jmCv71jwo=;
 b=YXTU7g13/qBae9kCDdSYxNocsgRCmeFN2Zj75JFMkXOciiNZCzzNIAPEKNrwye3gmf
 VxWvjyD5ratPS+RINWIsSCE3QwHzXmxSQW8RCA9nFtDKSC+G4gLv8vi1WEtrafh7Jsp4
 g6zBxGpkXe1gIkbhl6NI85ubc5PtcXUGoeNvyENIVVj9mu0Cr/C0KS12NbpfsfmIwtok
 TJGj3SETVeyzPEuihqUK5s9GsccM4WrQ4tQ/HnqjNStdYKMY2za2PMaou62/9hWi0qGo
 bGnkCYmTSWS5uYbBnDtV4SrRJsMX0xbd7QSX0VCzVk9B5I8kWSHK9E2Kh4+XF6UBv/wy
 amxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747422628; x=1748027428;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=i1vVoeIxhrTafhUyWUeBFanoF5HQ6V7J22jmCv71jwo=;
 b=AcDhK37mZl4+ddB7Saq6EoSN5S94ilmoNmcl+dokAxL4i/P6qk+OiUB5h7dzBxhjy8
 6Sd/lJCzXFcJeoGwv4pr0Q+fIHA6c3MiBTVqjGpNlmVspfMM7TFHgbnRNgMotTZShOKB
 +yB2A49i/nS96s6Jl94k1jLIdZFO+x5Z3E1wlx91p1P+3g0cMLKf6bRM/TMxVvW6MCqP
 cswjFa9+G0zbZ1hDxzUqyQixw8oU7ZZXM1LVeQZ2whWGq+IQ5MzwF1WkQgLjVjSazeIV
 OOKY/iqkbqxJ265AJ7FOQmO/I33iCYbqb0Enus6sJTP5CoYTVCS56ZS4/vfFb1pX8++X
 uk2Q==
X-Gm-Message-State: AOJu0YxU05BNUXSdF4+M0ZaJNxufMxtjb5HMYMV9tTlhcwm2e81bLx3z
 fDyHnmhT8gC6IrFfmR5E/LccfubPLN47QGFzQydDDix/yMUlGtZP6lvNLQgdlzlR
X-Gm-Gg: ASbGncvvmeEZs8Sz3Rh6qHvAcdOa53vuOTeYs5KeL4F9ny/yY+Wmrp1f3oLny+J9PI4
 Q7SW9MI6SvO5xzL7pG1+PV1UnbPj/hDgTEAiRozpBsbLuCi8VoA4Omo60Wipia3veRwtE9W1E6t
 I2bTLqkmpqc8WiYkcPbWLZFkuErRCY1AfHE7bjy1syz6DKQSH11wKg7DZax91Bi94bwRgr65clU
 iIQJFtTzD8vTrbVKqW2A6WT6tVo1HJgavt42tQ8mlkOKOHEJpb7JQhHsp3ANIIkp7SGkHCfTfIZ
 vi+5t2Xh/6K8P6iIeGTts8fVuL9JtrQ5xgqWwa8l9stE9zd4POqc74+qZfTuFlsC7w==
X-Google-Smtp-Source: AGHT+IExSR+oMc4jxAIMUqrrZlUwuzE+JN0HLC9n/BWbe5Ad725zgAsaXJKyBRuHPeoTcIHJ2pnrvQ==
X-Received: by 2002:a05:600c:35c8:b0:43c:ea1a:720c with SMTP id
 5b1f17b1804b1-442fd63c69emr48292005e9.18.1747422628163; 
 Fri, 16 May 2025 12:10:28 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a35ca4d1basm3795555f8f.15.2025.05.16.12.10.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 May 2025 12:10:27 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH v2 1/3 ] disk/efi/efidisk: Fix memory leak
Date: Fri, 16 May 2025 19:09:49 +0000
Message-ID: <20250516191003.2285-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x32e.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkZyZWUgImRwIiBpbiBjYXNl
IG9mIGZhaWx1cmUuCgpTaWduZWQtb2ZmLWJ5OiBLaGFsaWQgQWxpIDxraGFsaWlkY2FsaXlAZ21h
aWwuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMgfCA2ICsrKysrKwogMSBm
aWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNr
L2VmaS9lZmlkaXNrLmMgYi9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jCmluZGV4IDNiNWVk
NTY5MS4uMWRiMjk4ODBhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5j
CisrKyBiL2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMKQEAgLTEzMCw3ICsxMzAsMTAgQEAg
ZmluZF9wYXJlbnRfZGV2aWNlIChzdHJ1Y3QgZ3J1Yl9lZmlkaXNrX2RhdGEgKmRldmljZXMsCiAK
ICAgbGRwID0gZ3J1Yl9lZmlfZmluZF9sYXN0X2RldmljZV9wYXRoIChkcCk7CiAgIGlmICghIGxk
cCkKKyAgeworICAgIGdydWJfZnJlZSAoZHApOwogICAgIHJldHVybiAwOworICB9CiAKICAgbGRw
LT50eXBlID0gR1JVQl9FRklfRU5EX0RFVklDRV9QQVRIX1RZUEU7CiAgIGxkcC0+c3VidHlwZSA9
IEdSVUJfRUZJX0VORF9FTlRJUkVfREVWSUNFX1BBVEhfU1VCVFlQRTsKQEAgLTE2Myw3ICsxNjYs
MTAgQEAgaXNfY2hpbGQgKHN0cnVjdCBncnViX2VmaWRpc2tfZGF0YSAqY2hpbGQsCiAKICAgbGRw
ID0gZ3J1Yl9lZmlfZmluZF9sYXN0X2RldmljZV9wYXRoIChkcCk7CiAgIGlmICghIGxkcCkKKyAg
eworICAgIGdydWJfZnJlZSAoZHApOwogICAgIHJldHVybiAwOworICB9CiAKICAgbGRwLT50eXBl
ID0gR1JVQl9FRklfRU5EX0RFVklDRV9QQVRIX1RZUEU7CiAgIGxkcC0+c3VidHlwZSA9IEdSVUJf
RUZJX0VORF9FTlRJUkVfREVWSUNFX1BBVEhfU1VCVFlQRTsKLS0gCjIuNDkuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
