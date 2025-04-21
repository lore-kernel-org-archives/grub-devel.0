Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37A86C369AB
	for <grub-devel@archiver.kernel.org>; Mon, 21 Apr 2025 15:56:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u6tVA-0008BL-T6; Mon, 21 Apr 2025 11:56:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrianox@gmail.com>)
 id 1u6t8P-0002W5-DB
 for grub-devel@gnu.org; Mon, 21 Apr 2025 11:32:37 -0400
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrianox@gmail.com>)
 id 1u6t8N-0004hC-Ic
 for grub-devel@gnu.org; Mon, 21 Apr 2025 11:32:36 -0400
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3081fe5987eso3480871a91.3
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 08:32:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745249553; x=1745854353; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=mjtNWLLVYyZoVwkVNChfBr3zNxwh8yfNpXsEKQ5rDNE=;
 b=SamNRAfsGJN/RkklB7V6eihanup6ojas23A9JpkiJqX1Vzzc6wmWliI8JHXfe2mwom
 APi3iNpEr41hm0e5AcfjVVrtUH9AgfWMh6fLEypCcuWMr0g5wjC6aZ8hx5K/ZwC6brb0
 4rHjPUM6oNvqsbupoZwgvmglnyOY8V1HsWuWUrgwKVocmDBfjddK8TxqkxOgywnc4l+P
 guZD6k9+u5HoFrKAYgZriImli6Yal378WIN4UoPpFwqzxwPyL9fH7TcsoOAzdRw7rwED
 dSE53nGUyass1erJykmSLD9gDTb8vLQL3WzBsUEMc4umuxJKcOsaPvDI4TuWm3kJdmgd
 aKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745249553; x=1745854353;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=mjtNWLLVYyZoVwkVNChfBr3zNxwh8yfNpXsEKQ5rDNE=;
 b=LIMmikciX9CixpjvSJl8ZyIIv66lU/9Fkxm6g8OqDZkrFpd6N+Rok0kDjF9T99vhuB
 ryRqpSEAZN/TTNVbUwsJn+45H2hx/4BDK1CJ1hoMQWG7SGd3FBauEjnwOBoBqThxS256
 4i4SCyQzGjp8NzaSpitnEF+CaUUaAvOIUJ6wEK71PbZrGwMYL8YFLojlSRYSOh9/bHe5
 nolzABk+S/4js90bgejDx2mFJnC6qW+LXP+rxkTx5DpvO7fRh+W/KD3SKpwePuXnw/Ai
 uZNwo8EXQuQ9BblAucd8/VS8zMY9QXihg7xlgyHa1W3inou8xJau+/SbBug7si1pRTO4
 HG5g==
X-Gm-Message-State: AOJu0Yy1vOM0Z/NbuC2t8fCcDeED9e9Pt+WB8qxuM7tiVmx8iA3XYv8P
 o63QBXrjhWsc8QcIkc6Ja+Opp1YHKKyIoeTJUgSEzPRTAkIPAVTtcSnYBg==
X-Gm-Gg: ASbGncvNitxXcbDPF1t8F9H3kwACGNVQ/bZd7f8xf5rLLHydQNo+Kq3aRJrINSf8Xs9
 bGYbns+sny+QfXDIZmznrUd1o5xvwj0I/Ry/w9MeOR/iQtl87/ReDekmtqUiIVk3PuJSez9m4bU
 E6E86RtI57KHN9Ao8Se8/3knghEZlgWN6bXojg5NTkG8cyz4vINSZ8gjlFLJOxHuRs46/yGVLlw
 8XJsVsRzlkpx3tJpW+Y7XS86acwkitrkupbvKXPFMuyruFLTi6Y1HWEI4+G/zJHpC4VAiMd5V5z
 Y9A1NgztTBHyQlkTAkx9FPM7fmcIxHTfYuiL9D8H56aCeI3zPg==
X-Google-Smtp-Source: AGHT+IH2tGqRy4O9DqJT/K/J43NKmJFaQR0nmAfB9pYcw6rUcNNh/Adr+0Me8D2hk1Xbzpv4n3Yf+Q==
X-Received: by 2002:a17:90b:2647:b0:2fa:15ab:4de7 with SMTP id
 98e67ed59e1d1-3087bb53159mr20962796a91.12.1745249552413; 
 Mon, 21 Apr 2025 08:32:32 -0700 (PDT)
Received: from adriano.. ([190.215.87.40]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3087e224a06sm6715835a91.46.2025.04.21.08.32.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Apr 2025 08:32:32 -0700 (PDT)
From: Adriano Cordova <adrianox@gmail.com>
X-Google-Original-From: Adriano Cordova <adriano.cordova@canonical.com>
To: grub-devel@gnu.org
Cc: Adriano Cordova <adriano.cordova@canonical.com>
Subject: [PATCH 0/2] kern/efi/mm.c: add range check on risc-v
Date: Mon, 21 Apr 2025 11:33:08 -0400
Message-ID: <20250421153310.1639775-1-adriano.cordova@canonical.com>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=adrianox@gmail.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Apr 2025 11:56:06 -0400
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

VGhlIGN1cnJlbnQgZ3J1YiByaXNjLXYgRUxGIGxvYWRlciBkb2VzIG5vdCBzdXBwb3J0IHNvbWUg
b2YgdGhlCnJlbG9jYXRpb25zIHByb2R1Y2VkIGJ5IC1tY21vZGVsPWxhcmdlIChlLmcuIHdoZW4g
Y29tcGlsZWQgd2l0aAotbWNtb2RlbD1sYXJnZSBncnViLW1raW1hZ2UgcmV0dXJucyAnZXJyb3I6
IHJlbG9jYXRpb24gMHgyYiBpcwpub3QgaW1wbGVtZW50ZWQgeWV0LicpLCBzbyBpdCBoYXMgdG8g
YmUgY29tcGlsZWQgd2l0aAotbWNtb2RlbD1tZWRhbnksIHdoaWNoIG9ubHkgd29ya3MgaWYgdGhl
IGdydWIgY29kZSBmaXRzIGluIDJHaUIuClRoZSBmb2xsb3dpbmcgcGF0Y2hlcyBhZGQgYSByYW5n
ZSBjaGVjayB0byB0aGUgZ3J1YiBFRkkgbWVtb3J5CmFsbG9jYXRvciB0byBlbnN1cmUgdGhpcy4K
CkFkcmlhbm8gQ29yZG92YSAoMik6CiAga2Vybi9lZmkvbW0uYzogQWRkIG9wdGlvbmFsIHJhbmdl
IGNoZWNrCiAga2Vybi9lZmkvbW0uYzogdXNlIEdSVUJfTU1fQUREX1JFR0lPTl9JTl9SQU5HRSBv
biByaXNjLXYKCiBncnViLWNvcmUva2Vybi9lZmkvbW0uYyB8IDYwICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrLS0tCiBpbmNsdWRlL2dydWIvbW0uaCAgICAgICB8ICAxICsK
IDIgZmlsZXMgY2hhbmdlZCwgNTcgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCi0tIAoy
LjQ4LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
