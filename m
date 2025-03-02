Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 842C8C282CD
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 21:05:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toqUX-0004VH-00; Sun, 02 Mar 2025 16:04:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1toqUU-0004Um-PY
 for grub-devel@gnu.org; Sun, 02 Mar 2025 16:04:50 -0500
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1toqUP-0002iz-Pf
 for grub-devel@gnu.org; Sun, 02 Mar 2025 16:04:50 -0500
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-54838cd334cso4548892e87.1
 for <grub-devel@gnu.org>; Sun, 02 Mar 2025 13:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740949483; x=1741554283; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=2Un8DRIsCPXfZDvxjHPBjglvV9ijUr5p2rV5AZpr/mQ=;
 b=V89swaqz+omyKQ9ANdA3OLxBr/MLvmh+/sK3SNPSTsR68eCMh9o60IxjA/pIIyRzoI
 VwimpRP72830UVYAyMxS3GjqUl8nY23Cu2Gora9C9oJrSzNXv5muZyp/jhB5E4CrnRiV
 K7jG3mF8jVPKmQ1ZvW5HDqbvBlswtzkG0wH/Od1RRNRm0wz5BYi7Sa93FKkIWDxWILrA
 Y0+N8yfZ+FIn1YEv5TD7GE4r3LIXIAQXfiRMy+1vlsXRq8MVpVHh6dgCzsNfV2DTcxwP
 vLnQCFGNvttaaBzuejP5Ab7q8msQaj0bMNUKJ3scLEiRbrvZQWsUI9OuzpPBQAAvOJYl
 7ynw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740949483; x=1741554283;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=2Un8DRIsCPXfZDvxjHPBjglvV9ijUr5p2rV5AZpr/mQ=;
 b=NYZ+0ze3gB/xIaYYZRSiPxUwTzxx+Yi6LqvG+fai8CJ2Qbpe9hyhbm5pAdtrzb9d5g
 MJohJPxmelO4zO8SX5ZeaPn7gXWReysEVVMT29UkbcIq8LKCIbSBiNacH8Lo89HlgguV
 VRpb6KnJ9Mo3UM1Cz84mnBM/G9191voL9bVbPL9t9Hqc2E9U5bLCWJ0bHsP3eX+bP7oA
 YPLwGfziZfJQxC3XaTLvevgxyR6zl7ZjDI71lSFj2EcQEUHDpqKGDdfb5GF4K0KdL73s
 xvhNRd3w3rdD8tVh1bWnRIDXXOAKtFKuvBg/k5SFxgurS3rpXQnEMRjWWqBXzr/Xssa0
 83Tw==
X-Gm-Message-State: AOJu0Yyk3QRqQ7Lpl5KKS+Wtc06Tg6LJLXEl1QWFJiIyjrnuEkAaDjF7
 qX4DcdpRVrBku6mBm2AfN1ujm8Qk9c1WsLty7xfrO5jI4ot7MYP8+G1uwA==
X-Gm-Gg: ASbGncuW0h0nAQoODgUgQNWEnu47dgER42BNUnCJMsoz3oDVt0NnxWSoPjKrL7e6X2I
 MM64HeoIi4rbcZdgR0YnZ/r3DgcVUqn4HYjuF9+xz7d//czQetDNx0ozNx0/eKgZaYrr/MPn7SJ
 tipMI8Dhuc8AGkXFJgVTZov96Uga8qvhs6BCnszJAA+Sxo6FYGAWonN86vut9ZYxQfV0rDjPnSU
 NcQnOJYp7Nd4ATdDwKw78KaIbLDPbJ2EoR7l/b/MBTqrBaT7AfrPtKjOcc9VnXzyNNB6WRLii0/
 QNclFPYI0zivdg8xNve+aN2ZHmpqKTXsHo1x9+VfJH/ogd5m88tOtJ2v1Vyb6LO6vIHkLJY5Gp0
 =
X-Google-Smtp-Source: AGHT+IFh/NMvQm/rifxe+Ud7qTJ2mJ2UZDXtz7GV0YBLUK1LHOE+sC4fueb1CDjZxpBsS4jwvRpu2Q==
X-Received: by 2002:a05:6512:693:b0:545:1e2d:6b73 with SMTP id
 2adb3069b0e04-5494c11a3f2mr4082225e87.13.1740949482886; 
 Sun, 02 Mar 2025 13:04:42 -0800 (PST)
Received: from localhost (95-25-222-106.broadband.corbina.ru. [95.25.222.106])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5495cf1e912sm398603e87.116.2025.03.02.13.04.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 02 Mar 2025 13:04:42 -0800 (PST)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] bsd: Fix type passed for the kernel
Date: Mon,  3 Mar 2025 00:04:31 +0300
Message-ID: <20250302210440.8442-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

RnJlZUJTRCBsb2FkZXIgYWx3YXlzIHBhc3NlcyAiZWxmIGtlcm5lbCIuIC1DVVJSRU5UIGtlcm5l
bCBhY2NlcHRzIG9ubHkKImVsZiBrZXJuZWwiLCBvbGRlciBrZXJuZWwgYWNjZXB0cyBlaXRoZXIu
CgpUZXN0ZWQgb24gRnJlZUJTRCBhbmQgRHJhZ29uRmx5QlNECgpSZWZlcmVuY2U6IGh0dHBzOi8v
Y2dpdC5mcmVlYnNkLm9yZy9zcmMvY29tbWl0Lz9pZD1iNzJhZTkwMGQ0MzQ4MTE4ODI5ZmUwNGFi
ZGMxMWI2MjA5MzBjMzBmCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNv
ZGVyQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMgfCA0ICstLS0K
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYv
YnNkLmMKaW5kZXggZGQxMDI0ZDRiLi5hYzcwZGRlOGMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9s
b2FkZXIvaTM4Ni9ic2QuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMKQEAgLTE4
NzYsOSArMTg3Niw3IEBAIGdydWJfY21kX2ZyZWVic2QgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBj
dHh0LCBpbnQgYXJnYywgY2hhciAqYXJndltdKQogCSAgZ3J1Yl9maWxlX3QgZmlsZTsKIAkgIGlu
dCBsZW4gPSBpc182NGJpdCA/IDggOiA0OwogCi0JICBlcnIgPSBncnViX2ZyZWVic2RfYWRkX21l
dGFfbW9kdWxlIChhcmd2WzBdLCBpc182NGJpdAotCQkJCQkgICAgICA/IEZSRUVCU0RfTU9EVFlQ
RV9LRVJORUw2NAotCQkJCQkgICAgICA6IEZSRUVCU0RfTU9EVFlQRV9LRVJORUwsCisJICBlcnIg
PSBncnViX2ZyZWVic2RfYWRkX21ldGFfbW9kdWxlIChhcmd2WzBdLCBGUkVFQlNEX01PRFRZUEVf
S0VSTkVMLAogCQkJCQkgICAgICBhcmdjIC0gMSwgYXJndiArIDEsCiAJCQkJCSAgICAgIGtlcm5f
c3RhcnQsCiAJCQkJCSAgICAgIGtlcm5fZW5kIC0ga2Vybl9zdGFydCk7Ci0tIAoyLjQ4LjEKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
