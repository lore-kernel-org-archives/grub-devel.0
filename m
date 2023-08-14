Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20D92C001DB
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 06:17:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVQtE-0004oz-7o; Mon, 14 Aug 2023 02:17:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQt6-0004ki-5N
 for grub-devel@gnu.org; Mon, 14 Aug 2023 02:17:17 -0400
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQt2-0005wE-Lu
 for grub-devel@gnu.org; Mon, 14 Aug 2023 02:17:10 -0400
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-767b6d6bb87so234770985a.2
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 23:17:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1691993826;
 x=1692598626; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=C+glQzkIXpMHtaYxL9kb7+yTLFT46Hocd3ibLf5B8X8=;
 b=2J/vXB2TdNmkD6De2E0l+g2Kbs0+8v/gFSalvABrQVTDpB1BljZvlQgBe5iZkBZpdD
 WTzEGquWeEHHRzVzl6eaQAz48EYD6LbYcwHPptRzHhvuMTLfXI8IJWoQjtWrEma+bgnw
 9ceyuHbVeDDG2w59ntM3Bs9l9H4iSKYUlR2lZk6DYRe84MvAvIWF4/jHauo6o3oMIMhy
 v5oHxnXYa1rbASmEFEvpsh4BjFP5rISy+5rMe4N5pkV0PRjxp1srmYNYNc4zqaTyWmaE
 FaqhDOchF8wYmgxhCV2VuJgt43rdE7oJLHSpFL43r+PtZ53Oy5Nmv98HZo/GuPSw7qb6
 5pJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691993826; x=1692598626;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=C+glQzkIXpMHtaYxL9kb7+yTLFT46Hocd3ibLf5B8X8=;
 b=FGXRgN3w2f9aX42NlWVZM4WT9OHG0K82TeQUqh57vfmvwUNQ9kCCGL+ab26Ggxz/AH
 YMeU20k196yK66Y4SjsN2j1bQwbqfj9zOa2hL6x7W70sF1m8nIwwCw9WZgQS/g173Q7N
 6hOG8e6nJhk4yVQFUYCAw2/1Gu0iqkqQkw73XqLBdLkK7EKjZkxwEd64V6KgWkVojUYi
 /RJgy2Lz6nQnDe6u+EStAXBBZb0KkAP13+d/0JE37xmYUj4sS9udve02oJp5yiR+Xqxe
 7uj0H24ZAVY5fpCP+LtuNGjUJ4F/Zs6TtugWWdWu9Thjmslj/JVrtv2BkSE9dZeaIVnK
 roAQ==
X-Gm-Message-State: AOJu0YwHZfUZgKGcl4g8NVP9OsQqNjmwEuU/Ms9Na8Y3veuP70GNl8sB
 CeSieAHQ4A8DeH+73T2Kov6zN8wTSn6YjD5frWE=
X-Google-Smtp-Source: AGHT+IGKD0YvvLrLq+qrMhkKVMnnO7xzwcHAL07Z5ofZAzKu185ebQm4fl4f/ohr2YnGDakhz0SD6w==
X-Received: by 2002:a05:620a:571:b0:76c:8e42:39d0 with SMTP id
 p17-20020a05620a057100b0076c8e4239d0mr6795259qkp.74.1691993826422; 
 Sun, 13 Aug 2023 23:17:06 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 y23-20020a67d217000000b004496d5c5b14sm642781vsi.32.2023.08.13.23.17.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Aug 2023 23:17:05 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] commands/ls: Send correct dirname to print funcions
Date: Mon, 14 Aug 2023 01:16:53 -0500
Message-Id: <20230814061653.1859106-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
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

Rm9yIGVhY2ggbm9uLWRpcmVjdG9yeSBwYXRoIGFyZ3VtZW50IHRvIHRoZSBscyBjb21tYW5kLCB0
aGUgZnVsbCBwYXRoIHdhcwpiZWluZyBzZW50IHRvIHRoZSBwcmludCBmdW5jdGlvbnMsIGluc3Rl
YWQgb2YgdGhlIGRpcm5hbWUuIFRoZSBsb25nIG91dHB1dApwcmludCBmdW5jdGlvbiBleHBlY3Rl
ZCBkaXJuYW1lIHRvIGJlIHRoZSBkaXJlY3RvcnkgY29udGFpbmluZyB0aGUgZmlsZQphbmQgc28g
Y291bGQgbm90IG9wZW4gdGhlIGZpbGUgdG8gZ2V0IHRoZSBmaWxlIHNpemUgYmVjYXVzZSB0aGUg
Z2VuZXJhdGVkCnBhdGggd2FzIGluY29ycmVjdC4gVGhpcyBjYXVzZWQgdGhlIG91dHB1dCB0byBi
ZSBhIGJsYW5rIGxpbmUuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1l
bnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9scy5jIHwgNiArKyst
LS0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMu
YwppbmRleCA4ZTk4YzczY2NmN2IuLmM3NDZlYWUwYzdlNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKQEAgLTI0Miw4ICsy
NDIsOCBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwg
aW50IGFsbCwgaW50IGh1bWFuKQogCSAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKIAogCSAgcCA9
IGdydWJfc3RycmNociAoZGlybmFtZSwgJy8nKSArIDE7Ci0JICBkaXJuYW1lID0gZ3J1Yl9zdHJu
ZHVwIChkaXJuYW1lLCBwIC0gZGlybmFtZSk7Ci0JICBpZiAoISBkaXJuYW1lKQorCSAgY3R4LmRp
cm5hbWUgPSBncnViX3N0cm5kdXAgKGRpcm5hbWUsIHAgLSBkaXJuYW1lKTsKKwkgIGlmIChjdHgu
ZGlybmFtZSA9PSBOVUxMKQogCSAgICBnb3RvIGZhaWw7CiAKIAkgIGFsbCA9IDE7CkBAIC0yNTMs
NyArMjUzLDcgQEAgZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xp
c3QsIGludCBhbGwsIGludCBodW1hbikKIAkgIGVsc2UKIAkgICAgcHJpbnRfZmlsZXMgKHAsICZp
bmZvLCAmY3R4KTsKIAotCSAgZ3J1Yl9mcmVlIChkaXJuYW1lKTsKKwkgIGdydWJfZnJlZSAoY3R4
LmRpcm5hbWUpOwogCX0KIAogICAgICAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfTk9ORSkK
LS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
