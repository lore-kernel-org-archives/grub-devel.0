Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E232C54EDA
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 03:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHwUJ-00010E-1c; Wed, 21 May 2025 23:20:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwUG-0000zE-L3
 for grub-devel@gnu.org; Wed, 21 May 2025 23:20:52 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwUE-00014L-Bs
 for grub-devel@gnu.org; Wed, 21 May 2025 23:20:51 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-85e46f5c50fso658512039f.3
 for <grub-devel@gnu.org>; Wed, 21 May 2025 20:20:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747884046; x=1748488846; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=uVHPzmoWj3o9KA2zBqRpwJGl6Bk/Wxs9tqLLRiNYDpU=;
 b=g08yAi4j2zBOxW0sWs2ZkDeNSKq6KQ+4LKvN5whfcNaRKQkSj68F0i8xP7aowx2rWv
 o/cxtu7W3ZHShQ+yyrO58xOtMio7K4Fp26ePwGzj6roWBsR9vqGgSmjwG8HIosYqtuwA
 gmL/Xo7jCdIarccwKEh2+fy0OFLsB1yOalRtCj0n4CUUQSRjsHXoCK2ZtEAwZtMrGdXk
 Zpgi2xU2jFQA5stOa36ZUTulcKIAvl4LX7uKgobNUxAEB1fN6wf2O3XQoMFyILKR/MgB
 8bcbhv066VQP9UEZI54x1YWFeoB8uy2pOgoc4dSd9jHgOw0UjjY83gN0GSb+59Q8NjXJ
 HZLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747884046; x=1748488846;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=uVHPzmoWj3o9KA2zBqRpwJGl6Bk/Wxs9tqLLRiNYDpU=;
 b=T34wbKvLOG9tP9woKVSXxxNujYExaTrBngTrtcJ5NpMGzfcVMFF1MJ3TNGDr5JSzJ5
 ARx4rVoPPuNdnueg+7xII/dd8GPdf2PsQkJkYNh1Hsx9A8JbWPnAP6N1cRrdni6QBGGQ
 z6S5XtSi7jKvCPK75DSZYiqRsqWH1TIePol8cY7Sw0mVO3Zw3PZI9nBrjAiyk30phHaQ
 BXUXcwd4JL6LqEHtK8TCsAhs7fQe60THHe6uUyDBo6gIlFuu9y/ey8GVq5UwRq5UAzsI
 E0rrw91QOtNebl0o1hiw3/U5wFikI09I0G5HguofOw9u3S6Mz/wzXPTGbnciDQXuSTHp
 Aqqw==
X-Gm-Message-State: AOJu0YwC1oMRk4stu1ULY0XeD99LsMHzP52folvBH5dsMotHu2WuGlA8
 Jd4Y2rNHmCbaGIG1SYpQXDf9vj8onlM1hZJNHiT36siURyJMXya11IyDkMOVx48e
X-Gm-Gg: ASbGnctUtxuLXaASVSLahE6ycFqyKYTEZIvK2sWC+NiXNFLbbrqSErN6vmUtnQHO3C7
 cQGm8KzPeX3O7F6+Q134Qb9oqxaj7I7BQWGUbN891zUdjQf/f6ea/l4MIDpk8hbXt5Evv6Mee1W
 VaJ1gj6kE99C0fUHzs2H89r0BoVM7kub/YRRqhivPS96txHElx/hKL4KJLjjeuqPKLx99JbTflb
 PzrtrW0liQIQ/iSWXzMFZV1vPbuZNj+dwjwQs8jwmlJjtcfBhxzghI//ZwzwIe0r67TZnNgi/UJ
 tKUu/MyQZtciNIN58n0E4qwwDxZ0//lVt5whjodOJrr+vQdaJ2nopaPivjuXUUwUYjRegmoA1N6
 QU7IFT9CFsYo35Z5iY9GAg1cjthtge/8CovvBKOjGnhYONtVA7jHsIUC+MGOVng==
X-Google-Smtp-Source: AGHT+IGdh3DNQMl+WVmqNh7gbTIvqo4JeLVfscqXEwwvMGVQFAXOQWny10NyLBIVhdGaE5eh8hhEFA==
X-Received: by 2002:a05:6e02:1d8a:b0:3dc:7fa4:804 with SMTP id
 e9e14a558f8ab-3dc7fa40d2cmr76044585ab.16.1747884046489; 
 Wed, 21 May 2025 20:20:46 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3dc669b21b8sm22303335ab.37.2025.05.21.20.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 May 2025 20:20:45 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 0/5] fs: Test failure fixes and fuzzer fixes
Date: Wed, 21 May 2025 22:20:36 -0500
Message-Id: <20250522032041.32043-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd36.google.com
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

Q29ycmVjdCBzb21lIE5URlMgdGVzdCBmYWlsdXJlcyBpbnRyb2R1Y2VkIGJ5IHByZXZpb3VzIGZp
eGVzIGZvciBDVkVzLiAKV2l0aCB0aGVzZSBjaGFuZ2VzLCB0aGUgTlRGUyB0ZXN0cyBydW4gc3Vj
Y2Vzc2Z1bGx5LgoKQWxzbyBjb3JyZWN0IHNvbWUgZnV6emVyIGlkZW50aWZpZWQgY3Jhc2hlcyBh
bmQgaGFuZ3MgKGluIE5URlMgYW5kIG9uZQp0aGF0IG1heSBpbiB0aGVvcnkgaW1wYWN0IEhGUyB0
b28pLgoKQ2hhbmdlcyBzaW5jZSB2MjoKIC0gRGFuaWVsIEtpcGVyIHJldmlldyBjb21tZW50cyBh
ZGRyZXNzZWQ6CiAgLSB2MyBwYXRjaCAxOiBJbXByb3ZlIGNvbW1lbnRhcnkgYW5kIG1ha2UgY29k
ZSBjbGVhbmVyLgogIC0gdjMgcGF0Y2ggMjogQ29ycmVjdCBjb2Rpbmcgc3R5bGUgYW5kIGltcHJv
dmUgY29tbWVudHMuCiAgLSB2MyBwYXRjaCAyOiBTaW1wbGlmeSBvbmUgY29uZGl0aW9uIGJ5IHVz
aW5nIGdydWJfbWF4LgogIC0gdjMgcGF0Y2ggMi00OiBNb3ZlIHZhcmlhYmxlIGRlY2xhcmF0aW9u
cyB0byB0b3Agb2YgZnVuY3Rpb24uCiAgLSB2MyBwYXRjaCA0LDU6IFN3YXAgb3JkZXIgb2YgdGhl
c2UgcGF0Y2hlcy4KICAtIHYzIHBhdGNoIDMsNDogU3BsaXQgdGhlc2UgaW50byB0d28gZnJvbSB2
MiBwYXRjaCA0LgoKQW5kcmV3IEhhbWlsdG9uICg1KToKICBmcy9udGZzOiBDb3JyZWN0IHJlZ3Jl
c3Npb24gd2l0aCBydW4gbGlzdCBjYWxjdWxhdGlvbgogIGZzL250ZnM6IENvcnJlY3QgYXR0cmli
dXRlIHZzIGF0dHJpYnV0ZSBsaXN0IHZhbGlkYXRpb24KICBmcy9udGZzOiBDb3JyZWN0IHBvc3Np
YmxlIGFjY2VzcyB2aW9sYXRpb25zCiAgZnMvbnRmczogQ29ycmVjdCBwb3NzaWJsZSBpbmZpbml0
ZSBsb29wcyAvIGhhbmdzCiAgZnMvZnNoZWxwOiBBdm9pZCBwb3NzaWJsZSBOVUxMIHBvaW50ZXIg
ZGVmZXJlbmNlCgogZ3J1Yi1jb3JlL2ZzL2ZzaGVscC5jIHwgICA1ICstCiBncnViLWNvcmUvZnMv
bnRmcy5jICAgfCAxNjkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0t
CiAyIGZpbGVzIGNoYW5nZWQsIDE0MyBpbnNlcnRpb25zKCspLCAzMSBkZWxldGlvbnMoLSkKCi0t
IAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
