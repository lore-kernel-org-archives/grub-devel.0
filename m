Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7F97E77197
	for <grub-devel@archiver.kernel.org>; Sun,  5 Jan 2025 08:25:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tULwN-0004yW-5N; Sun, 05 Jan 2025 03:24:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tULwJ-0004xl-Ko
 for grub-devel@gnu.org; Sun, 05 Jan 2025 03:24:51 -0500
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tULwA-0001l1-BQ
 for grub-devel@gnu.org; Sun, 05 Jan 2025 03:24:43 -0500
Received: by mail-qv1-xf2b.google.com with SMTP id
 6a1803df08f44-6d92cd1e811so123786396d6.1
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 00:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736065479;
 x=1736670279; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=8w/79xPjBzc3iksWlqN8jXhdrwKdFC52BxJN+x6OxNY=;
 b=VPiT5lisckMihkdx3F9b5Z5j26zITNgdxiBYTXN8m3W0Yz5Z4jjDrtZNkGF7d1+Rdt
 1AuoyOvCFDpijGFPbiV3EvCrPWTbMY8jt+yBFxBPTDdkELh2n+uV4xjuJKgJ8qyS+MKI
 zYU1zfOCS5A1M1Co7qmhyjP5m4+qKE5VmE3voMCDGay1oQG0aeeM0GiVwGGlAE48/vdZ
 uLM2ReGQBMeid67IPcDvlVMDXLiCz9FBbg5R9rdmeY2HWTAd4HXUi2qBkNwXGqIUv4Y7
 O7EuNbpDL0BlgP0bhm/3Z97fHk3mwaEg4gERl25TMVHfVh0pThafs0uQCcJbEN7z6rM0
 ds3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736065479; x=1736670279;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=8w/79xPjBzc3iksWlqN8jXhdrwKdFC52BxJN+x6OxNY=;
 b=bt91dUjKe/cZ9ypOeUPYnkq8JNLDiWVpbiW96kPD5P9y7uqN1RWYpWOwjMrAdnaL1d
 LlEBrNgJ3pvd6K72yaDojvdXBRqkpLfxMcdO+oydsgLXVomkF2E36n0gD/yrLihx1dqI
 ZD7HjcBH9rvqY1F3kK4tq6Ayi/nQadUZeBRsIsQMx3X/Q+4E7KMpa9HtM7CgDTmebW9l
 YkV9Yc6ooD30hjV8HmmS2MiaymrdFZ4EvMSUXkIqWfDuuKuX9BXNpnWUbyBeynOYIxdt
 G1Vs8s1c+MzGdYPEO2Hje7Anc0mGJLl7DGuykQIar/zh0mLzKOXtre6SESIUEse3p5Sc
 oOgA==
X-Gm-Message-State: AOJu0YyMIcvDRKcWzp6iPjfdk08o6afY+leBu7W5yDl23/lvbxv1aP+B
 KaUQAQIrafXI80OgPdsftWzkBK2PvpHkC5TXuzYPYoYIaRBJLiHgemjXmegR1wqJlRJyT4r8gNI
 =
X-Gm-Gg: ASbGncuQvaYKCqdu8IMbb4ygisX0pRscGE9g8ApuGGWb96zHylRTZKr/fyUR9ZtvbHW
 VO7ISpH4mhQkvZ59wF2/VeIBsFfPUlriMVLNWi1jzq4nL0uEc4j+03oy2PPx+wMX9vE+ZzOokmX
 PrQq89+vpuiNnZXm13Wi/pp4mA1aUSj+hAJrTKAen4VvMENyXElvJZeuLhqOoJqGi5y4Vt3TFV0
 StMPUWqrClcvkBXU6w6/Xfo4C/c3y9QXs468qfO2O5ahODclzj+3CxFCjrtVT+xMvQJM1bZoYZo
 kg==
X-Google-Smtp-Source: AGHT+IFxeChMITNnkKBzIOv1dw2jDl19Jpy/GtiqxtoKrVQTTGTuWlAIIxRKnYK2dxzK13Xl+HJUvg==
X-Received: by 2002:a05:6214:2e47:b0:6d8:893b:2a13 with SMTP id
 6a1803df08f44-6dd234dc943mr852742846d6.0.1736065479268; 
 Sun, 05 Jan 2025 00:24:39 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd18208364sm158699506d6.126.2025.01.05.00.24.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 00:24:37 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Lukas Fink <lukas.fink1@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] commands/file: Fix null dereference in the knetbsd tests
Date: Sun,  5 Jan 2025 02:24:11 -0600
Message-Id: <20250105082411.143880-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2b.google.com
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

RnJvbTogTHVrYXMgRmluayA8bHVrYXMuZmluazFAZ21haWwuY29tPgoKVGhlIHBvaW50ZXIgcmV0
dXJuZWQgYnkgZ3J1Yl9lbGZfZmlsZSgpIGlzIG5vdCBjaGVja2VkIHRvIHZlcmlmeSBpdCBpcyBu
b3QKbnVsbCBiZWZvcmUgdXNlLiBBIG51bGwgcG9pbnRlciBtYXkgYmUgcmV0dXJuZWQgd2hlbiB0
aGUgZ2l2ZW4gZmlsZSBkb2VzCm5vdCBoYXZlIGEgdmFsaWQgRUxGIGhlYWRlci4KCkZpeGVzOiBo
dHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NjE5NjAKU2lnbmVkLW9mZi1ieTogTHVrYXMg
RmluayA8bHVrYXMuZmluazFAZ21haWwuY29tPgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVy
biA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9m
aWxlLmMgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYyBiL2dydWItY29yZS9jb21tYW5kcy9maWxlLmMK
aW5kZXggN2MxM2U5NzZiNTA1Li4xOTYwMmQ3NTc4NmIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9j
b21tYW5kcy9maWxlLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYwpAQCAtMzA2LDYg
KzMwNiw4IEBAIGdydWJfY21kX2ZpbGUgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQg
YXJnYywgY2hhciAqKmFyZ3MpCiAKIAllbGYgPSBncnViX2VsZl9maWxlIChmaWxlLCBmaWxlLT5u
YW1lKTsKIAorCWlmIChlbGYgPT0gTlVMTCkKKwkgIGJyZWFrOwogCWlmIChlbGYtPmVoZHIuZWhk
cjMyLmVfdHlwZSAhPSBncnViX2NwdV90b19sZTE2X2NvbXBpbGVfdGltZSAoRVRfRVhFQykKIAkg
ICAgfHwgZWxmLT5laGRyLmVoZHIzMi5lX2lkZW50W0VJX0RBVEFdICE9IEVMRkRBVEEyTFNCKQog
CSAgYnJlYWs7Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
