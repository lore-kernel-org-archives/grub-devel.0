Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D94A5EE4983
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:39:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoR-0005NL-Ee; Wed, 11 Sep 2024 05:38:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoP-0005HV-Vt
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:58 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoO-00062f-EK
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:57 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2f7502f09fdso6753981fa.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:38:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047534; x=1726652334; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=i9Dxr2LzmAqOyMDrOcqn56/Ak62JRKhTVjXOqS+/sH4=;
 b=S2TImSM/L5YwITwdBodWQK6RYBtWB/X+3Rae0mj7u0BdT7NvhM2eRSLr2TangCH++6
 GEHnDPTO54TglKJdit0sTV0sLDgH3vWC62TsxjDJtIM+wbd5WVFarsApbg+UuLoIf4c3
 snviDn7WNqgf+OatGyHbmKBbXwdvkhsDX+zd7CAsHqsZXwrja4NDPae7mkxKiK0tsTxz
 jUxck9kaUXc5H2a1jZIAZIVazRiQMbMFVsDN4qkflj2nRgk69T8HpPt4wdSmNdJXMnNB
 wenqUvFcoDocKZiQzZIvAn3APvhHAxXUoMMCz9ApZPomV0ovTlxu3xL2eJ//pfjWuJUS
 0Uiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047534; x=1726652334;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=i9Dxr2LzmAqOyMDrOcqn56/Ak62JRKhTVjXOqS+/sH4=;
 b=KIRgAsfnhA86KRqOOGJCH57TU4Cu6r+4M5GgJV7opFRy9Kw5Jh3g24oUwkPFTuooIS
 hXuqUCheekm7dr1HB0NIl1EYtO8mKAHqJBZmLhf5uAysFNwCm3igEdcJbg4k1HPxwqrO
 M4OcIs66s8vHQeFHaVsLUzg9JzYcQe/XpT3xBTn6wuKPHNg26SUvIbY6VIcQXhqZZt4C
 95x5e2oL/2VuS3NVSLyK0eaEHQvB4xP24VrIRXUN7UI1RQkj4hbHIHQ1WDJq2PV52nSh
 ZklIcENRLsWPRsddo+VkqlggRz5xqg20N/n5jGw3SHpyE7+fTPLZzYvw+E2q3jeTCWVN
 52ew==
X-Gm-Message-State: AOJu0Yz/HtE3F8cGJoNJHcUIuxpRSA4IUXVyJRXm+NiKNb0ETY6kwgDe
 pBjtzSmA8JGr1zZeflcs7jOU3hp6WWU6PwVjpoLB6cdx65RqXuyp5XgxZQ==
X-Google-Smtp-Source: AGHT+IEhHbnr30eTWmcS0pWr14ocqWzUnoePai66iMEX7JAo0Wq5BFU2D5mrnP4WZcwDgPpH5O2v/Q==
X-Received: by 2002:a2e:b8c1:0:b0:2f2:b5c6:ccca with SMTP id
 38308e7fff4ca-2f7726c84dfmr21468311fa.14.1726047534006; 
 Wed, 11 Sep 2024 02:38:54 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f75bffc8c9sm14785551fa.40.2024.09.11.02.38.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:52 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 6/9] cmd_set_date: Ignore garbage line at shutdown
Date: Wed, 11 Sep 2024 12:37:32 +0300
Message-Id: <20240911093735.1701-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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

RmVkb3JhIGFybS1lZmkgYW5kIHJpc2N2NjQtZWZpIGFyZSB2ZXJib3NlIGFuZCBhZGQgYSBnYXJi
YWdlIGxpbmUKd2hlbiBzaHV0dGluZyBkb3duLiBJZ25vcmUgaXQKClNpZ25lZC1vZmYtYnk6IFZs
YWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIHRlc3RzL2dydWJfY21k
X3NldF9kYXRlLmluIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL2dydWJfY21kX3NldF9kYXRlLmluIGIv
dGVzdHMvZ3J1Yl9jbWRfc2V0X2RhdGUuaW4KaW5kZXggMTc2NzNjZDhhLi4xNTM2MDkzOTkgMTAw
NjQ0Ci0tLSBhL3Rlc3RzL2dydWJfY21kX3NldF9kYXRlLmluCisrKyBiL3Rlc3RzL2dydWJfY21k
X3NldF9kYXRlLmluCkBAIC0yMSw3ICsyMSw3IEBAIG91dD0kKGNhdCA8PEVPRiB8IEBidWlsZGRp
ckAvZ3J1Yi1zaGVsbAogaW5zbW9kIGRhdGVob29rCiBkYXRlCiBpZiBbIFwkWUVBUiA9IDIwMDQg
LWEgXCRNT05USCA9IDQgLWEgXCREQVkgPSA0IC1hIFwkSE9VUiA9IDIwIC1hIFwkTUlOVVRFID0g
NDcgXTsgdGhlbgotICBoZWxsbworICBlY2hvIEJhY2sgdG8gMjAwNAogICBoYWx0CiBmaQogZGF0
ZSAyMDA0LTA0LTA0IDIwOjQ3OjAwCkBAIC0yOSw3ICsyOSw3IEBAIHJlYm9vdAogRU9GCiApCiAK
LWlmIFsgIiQoZWNobyAiJG91dCIgfCB0YWlsIC1uIDEpIiAhPSAiSGVsbG8gV29ybGQiIF07IHRo
ZW4KK2lmIFsgIiQoZWNobyAiJG91dCIgfCB0YWlsIC1uIDN8Z3JlcCAiQmFjayB0byAyMDA0Iiki
ICE9ICJCYWNrIHRvIDIwMDQiIF07IHRoZW4KICAgZWNobyAiVGVzdCBmYWlsZWQ6ICRvdXQiCiAg
IGV4aXQgMQogZmkKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
