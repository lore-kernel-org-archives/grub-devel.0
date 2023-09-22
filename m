Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B97C4E81A60
	for <grub-devel@archiver.kernel.org>; Fri, 22 Sep 2023 19:35:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qjlvR-0007Gz-HL; Fri, 22 Sep 2023 15:34:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qjlvP-0007Fv-Jp
 for grub-devel@gnu.org; Fri, 22 Sep 2023 15:34:51 -0400
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qjlvN-0005lC-Po
 for grub-devel@gnu.org; Fri, 22 Sep 2023 15:34:51 -0400
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-59e8d963adbso33111507b3.0
 for <grub-devel@gnu.org>; Fri, 22 Sep 2023 12:34:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1695411287;
 x=1696016087; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=UL0U/VjsEdW0DFOCAXbQ/zmtIQ/9qyhHkrooVDiKrtA=;
 b=gp9NTIS4xagnP/vg+rxSL5D6UBJB2i0h3BqfTpmyjwp7hmSGej56KAGzp/8BZJdiW+
 pR3bCGEerCuiow/fuh16FRN9RulJogLQwsRK5hNmJgavw+20vpntEIYhl+4QCpIkZLd8
 JfQXjPyEk8DYGqUMsg6cAQSca00ZDv+S7DpDFDIJYx3ORQf6bju6TbmUV+JpvZQfuQky
 +S1ivL7nIOA2bNqKPB00buMrEN0n5bzOiBf7ieZsNDQOAIOJolIiifbWrpC3yawZrrey
 tySs/8Dd6t0zJG3PxdcN2ALT0IvSvSLyCHq9qWXXwOCOeR1PJR6ZdfqsJX0LqAAVKmNi
 n3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695411287; x=1696016087;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=UL0U/VjsEdW0DFOCAXbQ/zmtIQ/9qyhHkrooVDiKrtA=;
 b=NRTBcvH+uUlhP6LoJDQc4o3jIHd2LWAgazsg3VYHnDm0+XfmYZmRkskqUSC5FYAGPw
 HEqKjeTuq4gYhDQqit71tb1atMOPVRDHNJ7cmyv0NC00mkpG5owreK6xgRejNLjr55PM
 lTNf4k3c6VkRaP/NvO1fo8HQDa5T9GobUj7dSQxAppxCQC77raVC0tkUP3evdMu038bg
 TJRZJMQ0fWmyi+1e1TENiRo8QgS3BYENJK/5csLVOvja6mN8KmuudNizth61//0qySmH
 Lpi1okPA9ehjawRju/0Welfdz5UGG3sDVEQlDU9xY06krMGFx4U9J/DCTqsIynXfXDzP
 nEHg==
X-Gm-Message-State: AOJu0Yzog4u7LGwNGH4fMuoLE67+UkoEBETEskVR9gcR9G+WEWhzke5K
 hPYgs09YzZuevnXf4yG/YUtIjYAASxwhXGtFZjM=
X-Google-Smtp-Source: AGHT+IErRxGFaUsHhq0RmDTavT4++BnqyQmq2ktFZDEuGk8K3RYBYToHaMHk+wtmnkV6r3bd3XOCNw==
X-Received: by 2002:a81:de47:0:b0:56d:43cb:da98 with SMTP id
 o7-20020a81de47000000b0056d43cbda98mr605006ywl.29.1695411287253; 
 Fri, 22 Sep 2023 12:34:47 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 p72-20020a0de64b000000b0059beb468cb3sm1050302ywe.32.2023.09.22.12.34.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Sep 2023 12:34:46 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 0/2] util/grub-install-common: Print usable grub-mkimage
 command
Date: Fri, 22 Sep 2023 14:34:16 -0500
Message-Id: <cover.1695410939.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=development@efficientek.com; helo=mail-yw1-x1134.google.com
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

VGhpcyBmaXhlcyBhbiBpc3N1ZSB3aGVyZSBncnViLWluc3RhbGwgZG9lcyBub3QgcHJpbnQgYSBn
cnViLW1raW1hZ2UKY29tbWFuZCwgd2hlbiBydW5uaW5nIGluIHZlcmJvc2UgbW9yZSwgdGhhdCBj
YW4gYmUgcnVuIGJ5IGdydWItbWtpbWFnZS4KU3BlY2lmaWNhbGx5LCAtLWR0YiBhbmQgLS1zYmF0
IHdpbGwgbm90IHRha2UgZW1wdHkgc3RyaW5ncyBhcyBhcmd1bWVudHMuCgpjaGFuZ2VzIGZyb20g
djE6CiAtIFNwbGl0IGludG8gdHdvIHBhdGNoZXMgdG8gbWFrZSBjaGFuZ2VzIG1vcmUgY2xlYXIs
IG5vIG90aGVyIGNvZGUgY2hhbmdlcwoKR2xlbm4KCkdsZW5uIFdhc2hidXJuICgyKToKICB1dGls
L2dydWItaW5zdGFsbC1jb21tb246IE1pbm9yIGltcHJvdmVtZW50cyB0byBwcmludGluZyBvZgog
ICAgZ3J1Yi1ta2ltYWdlIGNvbW1hbmQKICB1dGlsL2dydWItaW5zdGFsbC1jb21tb246IFByaW50
IHVzYWJsZSBncnViLW1raW1hZ2UgY29tbWFuZAoKIHV0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbi5j
IHwgNDkgKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFu
Z2VkLCAzMSBpbnNlcnRpb25zKCspLCAxOCBkZWxldGlvbnMoLSkKCi0tIAoyLjM0LjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
