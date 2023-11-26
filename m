Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC191C4167B
	for <grub-devel@archiver.kernel.org>; Sun, 26 Nov 2023 09:51:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7Bn3-0001Bm-NK; Sun, 26 Nov 2023 04:51:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r7Bn1-0001BQ-LF
 for grub-devel@gnu.org; Sun, 26 Nov 2023 04:50:59 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r7Bmz-00068r-MA
 for grub-devel@gnu.org; Sun, 26 Nov 2023 04:50:59 -0500
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 4CED43F457
 for <grub-devel@gnu.org>; Sun, 26 Nov 2023 09:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700992253;
 bh=vaz2s/XCTSYTR1aE9s24yiQs4FvLYCYJSDw840bEw2I=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=TfvWjVMh4l1KIkS2GWHf8YdJgJQ74Ai7B6yNGsAX6tm94QxpodAqrqo3TjkcNOvC5
 rUfgdGnfRMQY0d04VABkR6dF+SMOugBZ9n80RRLp6tC9d5qnHoKx1miV1UsgIIm9m/
 DZ96TS+ypVQQdJTI72rsBQbLh3WW34s8fT2lMyU5IPfFNhdiOgl9+baDnMBcF3Bj7J
 FgO2OY8/dr9KZJ4SjhmrEXm7oMExQEj2UtMM1dTYH9cNj4CXoGW2Csgx6rSarbH1Qu
 FB3wbh0Sh72Vq0FqMldviW6lcRdb8XBnDeU0tLxMrrlSHUI05q1uuCwVaW8q8q7J6a
 9gMeV3w/D11+g==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-a0dd9f85966so19573566b.1
 for <grub-devel@gnu.org>; Sun, 26 Nov 2023 01:50:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700992253; x=1701597053;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=vaz2s/XCTSYTR1aE9s24yiQs4FvLYCYJSDw840bEw2I=;
 b=WqLptL9uZ8JSPVdM0B28j6PaT6IoNe43KrA0GLTeKJPcsiqFc6FemoWngdlk1YGPsy
 AfwFQBTtNth15fNmv5zvh/brROYHc7jiJ2KIEyPNsYTdXXm/iZHzydx7sRwZyY/4k6om
 xhZoaeKshZGYyUuUNge0rxMAu7VKrcQUzj80N7G75IQNZyrRP8G9yQg504fRSpIlTsWA
 +aVD7DG6PABAWr3fNERi8kMf7Oz/nOkSkP0FqEqpeHtsqVMWp4DVfOypzB8aZWYdrJII
 QrLUZjyZaZ831ku8i5tIoq8o70KkcKeimmUf4ghygOxRZrCu8dcCe75lPUC23JahC1Np
 SLXA==
X-Gm-Message-State: AOJu0Yx/fkEX45+06qrDhgueNVWrClbspFcZ83MDw0AYy+uhXfvxquI9
 xsU5IA6fbgK6jFAcxbOQW/1RDi2/i/ikSciyHMQT/IOkBvEqSHGrqYpwTpivNfWUvtrfWu7D6NS
 yNCK7tGPcSoeEj4AN+HRplWHtokLKULyipcJqAWI=
X-Received: by 2002:a17:906:74d0:b0:a02:ac5c:775d with SMTP id
 z16-20020a17090674d000b00a02ac5c775dmr5954531ejl.6.1700992252951; 
 Sun, 26 Nov 2023 01:50:52 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHssZz+BjAQHj4SOCwvIP6qfcMEzOxtPYzAhG+0HfRWQGrQ9I2wFv4MOiq6AbVQEv6j/3cguQ==
X-Received: by 2002:a17:906:74d0:b0:a02:ac5c:775d with SMTP id
 z16-20020a17090674d000b00a02ac5c775dmr5954504ejl.6.1700992251995; 
 Sun, 26 Nov 2023 01:50:51 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::3547])
 by smtp.gmail.com with ESMTPSA id
 o36-20020a05600c512400b0040596352951sm10705767wms.5.2023.11.26.01.50.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 26 Nov 2023 01:50:51 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] grub-core/net/http.c: Fix gcc-13 errors relating to type
 signedness
Date: Sun, 26 Nov 2023 09:50:41 +0000
Message-Id: <20231126095040.45642-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

QWRkIGV4cGxpY2l0IGNhc3RzIG9mIEhUVFBfUE9SVCB0byBpbnQgdG8gbWF0Y2ggdGhlIHR5cGUg
b2YgdGhlIHBvcnQKdmFyaWFibGUuCgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1
a3JpQGNhbm9uaWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9odHRwLmMgfCA0ICsrLS0KIDEg
ZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL25ldC9odHRwLmMgYi9ncnViLWNvcmUvbmV0L2h0dHAuYwppbmRleCBkZjY5
MGFjZjYuLmQ3YjkxYzFmNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC9odHRwLmMKKysrIGIv
Z3J1Yi1jb3JlL25ldC9odHRwLmMKQEAgLTQwNSw5ICs0MDUsOSBAQCBodHRwX2VzdGFibGlzaCAo
c3RydWN0IGdydWJfZmlsZSAqZmlsZSwgZ3J1Yl9vZmZfdCBvZmZzZXQsIGludCBpbml0aWFsKQog
ICBncnViX21lbWNweSAocHRyLCAiXHJcbiIsIDIpOwogCiAgIGdydWJfZHByaW50ZiAoImh0dHAi
LCAib3BlbmluZyBwYXRoICVzIG9uIGhvc3QgJXMgVENQIHBvcnQgJWRcbiIsCi0JCWRhdGEtPmZp
bGVuYW1lLCBzZXJ2ZXIsIHBvcnQgPyBwb3J0IDogSFRUUF9QT1JUKTsKKwkJZGF0YS0+ZmlsZW5h
bWUsIHNlcnZlciwgcG9ydCA/IHBvcnQgOiAoaW50KSBIVFRQX1BPUlQpOwogICBkYXRhLT5zb2Nr
ID0gZ3J1Yl9uZXRfdGNwX29wZW4gKHNlcnZlciwKLQkJCQkgIHBvcnQgPyBwb3J0IDogSFRUUF9Q
T1JULCBodHRwX3JlY2VpdmUsCisJCQkJICBwb3J0ID8gcG9ydCA6IChpbnQpIEhUVFBfUE9SVCwg
aHR0cF9yZWNlaXZlLAogCQkJCSAgaHR0cF9lcnIsIE5VTEwsCiAJCQkJICBmaWxlKTsKICAgaWYg
KCFkYXRhLT5zb2NrKQotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
