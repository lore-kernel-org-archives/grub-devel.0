Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61AB2C001B0
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 19:59:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVdiv-0007xU-1f; Mon, 14 Aug 2023 15:59:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVdih-0007w0-RK
 for grub-devel@gnu.org; Mon, 14 Aug 2023 15:59:19 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVdid-0005YI-SK
 for grub-devel@gnu.org; Mon, 14 Aug 2023 15:59:18 -0400
Received: by mail-vk1-xa36.google.com with SMTP id
 71dfb90a1353d-4871beff078so1278407e0c.0
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 12:59:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692043154;
 x=1692647954; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=yi7qdT0Qz11z4sAF4NRx9j0L99ZpEqkbR118/PHVIA4=;
 b=u0NaIpaygQqtfUEi+LQArOPOBCcV7830a/jO71IIBUOPB1ukwG2jAHrhi9WaeAUf3M
 n1A0CsJxZzvzZtGoRQLlgrKeIJF/97Bomxt7fXrrU3+BqQmv8YkhXmTYcemBOr+2FamZ
 P35MVIpTRP66ZnjFkGrU+HaMNt52wC99rmXTt9n1bOhin/44EGY7ffE2BbWg2jTD78B6
 Pbk69iYfpsnXOsnkDwCXwi2OrAXURh/isxabq7PgQwdzcBpo8aIgnkQf+/v9gN+NB3av
 y8hBRA4l/saS0zYlnQpUP8SH+p///HsZX3NVjDfstQOhXFTPIRo0v7TLfxLABMwj78t+
 Olqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692043154; x=1692647954;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yi7qdT0Qz11z4sAF4NRx9j0L99ZpEqkbR118/PHVIA4=;
 b=h2aPQmN8RKsOU4et90O3lSMLIK9+UPVpStGw3VfWfjkbELUghpCOKxMRYqmXokmZnk
 JuMg61CoUzlWcQBZN0HjUycMk3KYO5SUA5U5t6pUt4q9AyfQkuA0rhDT41hQIj5LoDhx
 LF3jGvM0RGqDuOJfAwhQeJTq9J1DH+uZSiLNYz4HsXUZMCFL+dnv1HibOT5r6W1dmHgA
 m2XUDlYNjHk+VsyhhKM2WC3BelpXM9JIkZVSf1L/4+uHK14/NgQxnIZKKn7RFCktwxX0
 jKiuJHw9GE38+OYiL9MequR1ngyjMye2A9wrORQCdbI+9z3Fix6fMipAGN/bweurQlIK
 1w8w==
X-Gm-Message-State: AOJu0YyvJsh6AkkJqec8WryeCLnG2SAnHtQSaISwf4gsSCyd8MHdLNxD
 tnK4Y/ZWWWuqYApgiIpZzwb9NXn55mDiRruMXMg=
X-Google-Smtp-Source: AGHT+IH2KDZthlWaoxsps1vv3NsS6JcPdltvLInAHz7a2Kd9QmvmUzJFCz033nCi9tzpYCfL+97NAA==
X-Received: by 2002:a67:af03:0:b0:447:7a6b:2c8b with SMTP id
 v3-20020a67af03000000b004477a6b2c8bmr7666858vsl.30.1692043154002; 
 Mon, 14 Aug 2023 12:59:14 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 d19-20020a67e113000000b00440aaaf18efsm1779173vsl.19.2023.08.14.12.59.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 12:59:13 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-shell: Convert spaces to TABs
Date: Mon, 14 Aug 2023 14:59:00 -0500
Message-Id: <20230814195900.1940764-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa36.google.com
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
bT4KLS0tCiB0ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gfCAxOCArKysrKysrKystLS0tLS0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmlu
CmluZGV4IGUwNjYxMDVkZTkxNy4uMjljN2U5MzZlNzQwIDEwMDY0NAotLS0gYS90ZXN0cy91dGls
L2dydWItc2hlbGwuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCkBAIC02Niw4ICs2
Niw4IEBAIGV4ZWNfc2hvd19lcnJvciAoKSB7CiAgICAgdj1gJEAgMj4mMWAKICAgICByZXQ9JD8K
ICAgICBpZiBbICIkcmV0IiAhPSAwIF07IHRoZW4KLSAgICAgICAgZWNobyAiJHYiID4mMgotICAg
ICAgICBleGl0ICRyZXQKKwllY2hvICIkdiIgPiYyCisJZXhpdCAkcmV0CiAgICAgZmkKIH0KIApA
QCAtMjQ3LDcgKzI0Nyw3IEBAIGZvciBvcHRpb24gaW4gIiRAIjsgZG8KICAgICAtLW5vLXRyaW0p
CiAJdHJpbT0wIDs7CiAgICAgLS1kZWJ1ZykKLSAgICAgICAgZGVidWc9JCgoZGVidWcrMSkpIDs7
CisJZGVidWc9JCgoZGVidWcrMSkpIDs7CiAgICAgLS1kZWJ1Zz0qKQogICAgICAgICBkZWJ1Zz0k
KChgZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1kZWJ1Zz0vLydgKSkgOzsKICAgICAtLW1v
ZHVsZXM9KikKQEAgLTI3MCwxMCArMjcwLDEwIEBAIGZvciBvcHRpb24gaW4gIiRAIjsgZG8KIAlw
c2VyaWVzPXkKIAkgICAgOzsKICAgICAtLXFlbXUtb3B0cz0qKQotICAgICAgICBxcz1gZWNobyAi
JG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1xZW11LW9wdHM9Ly8nYAotICAgICAgICBxZW11b3B0cz0i
JHFlbXVvcHRzICRxcyIgOzsKKwlxcz1gZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1xZW11
LW9wdHM9Ly8nYAorCXFlbXVvcHRzPSIkcWVtdW9wdHMgJHFzIiA7OwogICAgIC0tZGlzaz0qKQot
ICAgICAgICBkc2s9YGVjaG8gIiRvcHRpb24iIHwgc2VkIC1lICdzLy0tZGlzaz0vLydgCisJZHNr
PWBlY2hvICIkb3B0aW9uIiB8IHNlZCAtZSAncy8tLWRpc2s9Ly8nYAogCWlmIFsgJHtncnViX21v
ZGluZm9fcGxhdGZvcm19ID0gZW11IF07IHRoZW4KIAkgICAgZWNobyAiKGhkJGRpc2spICAkZHNr
IiA+PiAiJGRldmljZV9tYXAiCiAJICAgIGRpc2s9IiQoKGRpc2srMSkpIgpAQCAtMjgyLDcgKzI4
Miw3IEBAIGZvciBvcHRpb24gaW4gIiRAIjsgZG8KIAkJZWNobyAiVG9vIG1hbnkgZGlza3MiIDE+
JjIKIAkJZXhpdCAxOwogCSAgICBmaQotICAgICAgICAgICAgcWVtdW9wdHM9IiRxZW11b3B0cyAt
JGRpc2skZHNrIgorCSAgICBxZW11b3B0cz0iJHFlbXVvcHRzIC0kZGlzayRkc2siCiAJICAgIGlm
IFsgIiRkaXNrIiA9ICJoZGEgIiBdOyB0aGVuCiAJCWRpc2s9ImhkYiAiOwogCSAgICBlbGlmIFsg
IiRkaXNrIiA9ICJoZGIgIiBdOyB0aGVuCkBAIC0yOTUsNyArMjk1LDcgQEAgZm9yIG9wdGlvbiBp
biAiJEAiOyBkbwogCWZpCiAJOzsKICAgICAtLXRpbWVvdXQ9KikKLSAgICAgICAgdGltZW91dD1g
ZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS10aW1lb3V0PS8vJ2AKKwl0aW1lb3V0PWBlY2hv
ICIkb3B0aW9uIiB8IHNlZCAtZSAncy8tLXRpbWVvdXQ9Ly8nYAogCTs7CiAKICAgICAjIEludGVu
dGlvbmFsbHkgdW5kb2N1bWVudGVkCkBAIC0zMDUsNyArMzA1LDcgQEAgZm9yIG9wdGlvbiBpbiAi
JEAiOyBkbwogCW1raW1hZ2VfZXh0cmFfYXJnPSIkbWtpbWFnZV9leHRyYV9hcmcgYGVjaG8gIiRv
cHRpb24iIHwgc2VkICdzLy0tZ3J1Yi1ta2ltYWdlLWV4dHJhPS8vJ2AiIDs7CiAKICAgICAtLWJv
b3Q9KikKLSAgICAgICAgZGV2PWBlY2hvICIkb3B0aW9uIiB8IHNlZCAtZSAncy8tLWJvb3Q9Ly8n
YAorCWRldj1gZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1ib290PS8vJ2AKIAlpZiAgIFsg
IiRkZXYiID0gImZkIiBdIDsgdGhlbiBib290PWZkOwogCWVsaWYgWyAiJGRldiIgPSAiaGQiIF0g
OyB0aGVuIGJvb3Q9aGQ7CiAJZWxpZiBbICIkZGV2IiA9ICJjZCIgXSA7IHRoZW4gYm9vdD1jZDsK
LS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
