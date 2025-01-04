Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C6A0E77197
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 07:42:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTynL-0005j5-Ab; Sat, 04 Jan 2025 02:42:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTynK-0005ir-01
 for grub-devel@gnu.org; Sat, 04 Jan 2025 02:42:02 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTynH-0000nS-PF
 for grub-devel@gnu.org; Sat, 04 Jan 2025 02:42:01 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-7b6f7d7e128so1185922085a.1
 for <grub-devel@gnu.org>; Fri, 03 Jan 2025 23:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735976517;
 x=1736581317; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=gGMUslfmiYXWvrN7zIqiCWBKWoT4PgXB6lmAto6QCRc=;
 b=rTVvQoTFld4hsvQk234R68SvGc3oJT/T83dbXg/P3DNHNicMJdYrigI3wva7k5vqRJ
 VDPgn/9V/LZ6dU5Cuh3wPPRP/ZWW0vjnFVpr9w9oEZBaQNr1pT4JXmUrt+p+qucyHf+U
 FfvkE2gmiTBHK9GCYsEaSFBJ7MgsDwlK2reWKfUeFi/1Ck5XcmrapirBYrSp0jhvwBLd
 fGrQN39P+mzTjmP8lI9mI+oXc7Q3iBDWfo7c0egbT87DUEC5zOBSFzDAYE6uQUn7Bim1
 4o1E3gXMtbUCAd4Y2gshN+gurJRkmI9E2CvWGEj65bLS6Msg5a2Dzb5YUmt1llsJWBB1
 ZAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735976517; x=1736581317;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=gGMUslfmiYXWvrN7zIqiCWBKWoT4PgXB6lmAto6QCRc=;
 b=izoV4uHahEBi7UAy0lRv4Gv3EHuuqdOXYWp2MSdBNB0CkQP6vLDX8TFfNHjWryMppi
 g6VBP0qaf/121v66cHkXPmdhWc99SzOAZ6A67eK3oTzmp+aoPc2ZeIMGNVo2urnMTJwZ
 cqOMXmmp+EOcpAjpYAl3dsSebyDf+E4yOY3IVZa7VvDuIOyxLaLa++IT2gzb57llYIeH
 KWPGjNZnwIMFseUExUPubQ0GJKqhHFJbRVPp/R2KiQ8DAf+eTWTNGxwrqVcLpPJhwIwB
 bAZldrhCRa6jl5MMXXvpHsfTuOUvHJUiYn3OusrRMXB6QGtzvtyK4Mc/RREpCFNkMmJr
 jJBQ==
X-Gm-Message-State: AOJu0YwVAVx2DmwuvEuf0iPKbGZYiPEgsv/XsM4FUYG0OwyKRU/UpQkj
 s+zzvYWToUN54xeE47iNQiP57V7N6bJEHwtyFqSqexKzHTliK/KwSrnvYiUmVKxhQRthV9vXTkw
 =
X-Gm-Gg: ASbGncumFoC9JeKRw2JjQJOvcV2NznhmmKSqTBUy0gjJHYIrhgl6F8OnwrMfwfTQmG4
 gGzIsqAaUz+gG6FWbTtHzWy7Yox1Uf0tuGJHnOTp+s6fIqtaHBbCwLTiqBgg1SH0j2TvJzbY2HU
 y5Lm3w4sg8E6WFjlwvFY+9TQm4U5UNLxflVVK+YXAay+Vpzlk4UIn1TFOklyiRFxQdROgHx3EyT
 RgkY98dMNWxVvwEfkUJSHpa2sW0+zYHnBXzNPnGLw8PGoeUE6/vEj7Zkmf0CJeqJLmf3fg6TEp8
 aw==
X-Google-Smtp-Source: AGHT+IGpVazrPxY9MlYvngHFMEtzlkQjLI/b+Z1nzd7T2nePyIMABFKSkAylQpcNVk//FQ4b/ggalw==
X-Received: by 2002:a05:620a:4709:b0:7b6:c474:d87e with SMTP id
 af79cd13be357-7b9bac44b31mr9667535685a.10.1735976517509; 
 Fri, 03 Jan 2025 23:41:57 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7b9ac313b7asm1331816185a.67.2025.01.03.23.41.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 03 Jan 2025 23:41:56 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Gary Lin <glin@suse.com>,
	Glenn Washburn <development@efficientek.com>
Subject: [PATCH] docs: Replace @lbracechar{} and @rbracechar{} with @{ and @}
Date: Sat,  4 Jan 2025 01:41:15 -0600
Message-Id: <20250104074115.102095-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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

U3VwcG9ydCBmb3IgQGxicmFjZWNoYXJ7fSBhbmQgQHJicmFjZWNoYXJ7fSB3YXMgYWRkZWQgaW4g
R05VIFRleGluZm8gNS4wLApidXQgbWFueSBvbGRlciBzeXN0ZW1zIG1heSBoYXZlIHZlcnNpb25z
IGxvd2VyIHRoYW4gdGhpcy4gVXNlIEB7IGFuZCBAfQp0byBzdXBwb3J0IGEgd2lkZXIgcmFuZ2Ug
b2YgR05VIFRleGluZm8gdmVyc2lvbnMuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8
ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGRvY3MvZ3J1Yi1kZXYudGV4aSB8IDYg
KysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi1kZXYudGV4aSBiL2RvY3MvZ3J1Yi1kZXYudGV4aQppbmRl
eCA0ODcxYzhhNzVjYzEuLmM2Mjg1ZmJmMmE2NSAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLWRldi50
ZXhpCisrKyBiL2RvY3MvZ3J1Yi1kZXYudGV4aQpAQCAtNjE3LDEwICs2MTcsMTAgQEAgdGFyIHh2
emYgbGlidGFzbjEtNC4xOS4wLnRhci5negogcm0gLXJmIGdydWItY29yZS9saWIvbGlidGFzbjEK
IG1rZGlyIC1wIGdydWItY29yZS9saWIvbGlidGFzbjEvbGliCiBta2RpciAtcCBncnViLWNvcmUv
bGliL2xpYnRhc24xL3Rlc3RzCi1jcCBsaWJ0YXNuMS00LjE5LjAvQGxicmFjZWNoYXJ7fVJFQURN
RS5tZCxDT1BZSU5HQHJicmFjZWNoYXJ7fSBncnViLWNvcmUvbGliL2xpYnRhc24xCi1jcCBsaWJ0
YXNuMS00LjE5LjAvbGliL0BsYnJhY2VjaGFye31jb2RpbmcuYyxkZWNvZGluZy5jLGVsZW1lbnQu
YyxlbGVtZW50LmgsZXJyb3JzLmMsZ3N0ci5jLGdzdHIuaCxpbnQuaCxwYXJzZXJfYXV4LmMscGFy
c2VyX2F1eC5oLHN0cnVjdHVyZS5jLHN0cnVjdHVyZS5oQHJicmFjZWNoYXJ7fSBncnViLWNvcmUv
bGliL2xpYnRhc24xL2xpYgorY3AgbGlidGFzbjEtNC4xOS4wL0B7UkVBRE1FLm1kLENPUFlJTkdA
fSBncnViLWNvcmUvbGliL2xpYnRhc24xCitjcCBsaWJ0YXNuMS00LjE5LjAvbGliL0B7Y29kaW5n
LmMsZGVjb2RpbmcuYyxlbGVtZW50LmMsZWxlbWVudC5oLGVycm9ycy5jLGdzdHIuYyxnc3RyLmgs
aW50LmgscGFyc2VyX2F1eC5jLHBhcnNlcl9hdXguaCxzdHJ1Y3R1cmUuYyxzdHJ1Y3R1cmUuaEB9
IGdydWItY29yZS9saWIvbGlidGFzbjEvbGliCiBjcCBsaWJ0YXNuMS00LjE5LjAvbGliL2luY2x1
ZGVzL2xpYnRhc24xLmggZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMQotY3AgbGlidGFzbjEtNC4xOS4w
L3Rlc3RzL0BsYnJhY2VjaGFye31DVkUtMjAxOC0xMDAwNjU0LTFfYXNuMV90YWIuaCxDVkUtMjAx
OC0xMDAwNjU0LTJfYXNuMV90YWIuaCxDVkUtMjAxOC0xMDAwNjU0LmMsb2JqZWN0LWlkLWRlY29k
aW5nLmMsb2JqZWN0LWlkLWVuY29kaW5nLmMsb2N0ZXQtc3RyaW5nLmMscmVwcm9kdWNlcnMuYyxU
ZXN0X292ZXJmbG93LmMsVGVzdF9zaW1wbGUuYyxUZXN0X3N0cmluZ3MuY0ByYnJhY2VjaGFye30g
Z3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS90ZXN0cworY3AgbGlidGFzbjEtNC4xOS4wL3Rlc3RzL0B7
Q1ZFLTIwMTgtMTAwMDY1NC0xX2FzbjFfdGFiLmgsQ1ZFLTIwMTgtMTAwMDY1NC0yX2FzbjFfdGFi
LmgsQ1ZFLTIwMTgtMTAwMDY1NC5jLG9iamVjdC1pZC1kZWNvZGluZy5jLG9iamVjdC1pZC1lbmNv
ZGluZy5jLG9jdGV0LXN0cmluZy5jLHJlcHJvZHVjZXJzLmMsVGVzdF9vdmVyZmxvdy5jLFRlc3Rf
c2ltcGxlLmMsVGVzdF9zdHJpbmdzLmNAfSBncnViLWNvcmUvbGliL2xpYnRhc24xL3Rlc3RzCiBy
bSAtcmYgbGlidGFzbjEtNC4xOS4wKgogQGVuZCBleGFtcGxlCiAKLS0gCjIuMzQuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
