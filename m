Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 96E05C3DA6D
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 17:41:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHQxs-00011n-Ki; Tue, 20 May 2025 13:41:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHQxm-00011L-6G
 for grub-devel@gnu.org; Tue, 20 May 2025 13:41:14 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHQxj-0000db-Av
 for grub-devel@gnu.org; Tue, 20 May 2025 13:41:13 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-601afe51106so4281587a12.1
 for <grub-devel@gnu.org>; Tue, 20 May 2025 10:41:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747762867; x=1748367667; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=HGuzEQXjX/Aw5KCteMyCX/hoFyJRsqXP4Kap0qTAAJI=;
 b=G40gPwHfdlgeb3lKUlya3ddh5vMMfFS4GY9/FaG2jOAxEE94yF7MKM00U5NvNqUXa2
 Gvbwzkpu5aMwpT00sZifQ9YgbCGSBgoyCL81hYALypkJ4PNQB1vuC1Vv3znz917KdsKY
 p7WjD+x/YdYjQJZK7+B1MLUiXflN2bt2xUdZbszz0I8E2zdNWB0tCWTcAIz6qrGp1uEQ
 ecyTqKOAtxPMfTmhyEnJ2CJIt9bq+AOBCI/fMsLmDKc1hCSAumkvBzAxc3vcrPRdjLlV
 a4+xy1EuP5uMnjMYKdX+b1RaelWUh9jJCGS1nhkZp2uXwH+RwQTH2pp/ZfnSM6mT2HTE
 rv3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747762867; x=1748367667;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=HGuzEQXjX/Aw5KCteMyCX/hoFyJRsqXP4Kap0qTAAJI=;
 b=hWEoFhvgwWsbKNodlAZIZ8+C6i1fGoVYr7sIY0LVQ44qOLdpewRREW8kw4yQbglr1o
 xK0HLuujTdOsVCWjQ2AdzoQNgWFCHPg+2/pCUkVKHmlBsMHuP3lEfgFHvisjc64FCWy0
 VTf0P9AXXVBs7GoENkRWefPqRQEJU/bSybxpOvunjHbLBhqNbH8UEtXiPrxUGCWlNfn+
 RLU2BoGMt1JPbvblKI6HQbkXC9VTHBOd1WBEaI61LVyGDN0tdtsaLwME7zXaXavtPiQz
 56q9J+dcsfON/GkD74Z8USSok84SzSXEb7i/SlZGI0n+8LJLn7WASf8Xa0lOyt1ABf+i
 r4Jw==
X-Gm-Message-State: AOJu0YwbQ2fRMqg5X0rGQkJ9YHDuzDBSJzuPyHW2VvZKSuO6sC36/fLJ
 mVyPRJ6YiGwTVz5jweiidAEP/+Kq2VdOdkAr46+IG5Zlmu8QWciB/zD4iPISFw==
X-Gm-Gg: ASbGncs15QlAAw9H0NF5ZpUQ2XvY1F42zkJcNQGy2S5GHmNvkcFUhqoODqzko91gCKo
 6R7qxkNbd0eSI9xovPUI9oN+fbSPVqZLj0hh0fTYZIdsKiCMbJG+ADfEoO8ba66ElAYLJ06lxAA
 DKUwK2mqw9v0W9/y3guyFkLWlQCSMWi8stQ0m4ZR6C4hrfH8vtsLUr9z5h1aXLzm9CcZNfyDeI3
 eoaXMRgal5Z5xCsQu0Dp+WbQQEa8QPt6N5Nr0vfH1/HreB6wAJUJH5SimtEMXsinwIzjSuJlC06
 Ekv1BP/1jKdqfE9VPMsWCUTt6lVMp+GQ4MWxQsMS0s/jCO0itn8msOXuO3CMle4ziQ==
X-Google-Smtp-Source: AGHT+IGZUkv5ErlTi9hqaR0aVbApAKArl2GNatEehMKPXx3HS/MojLHFkUQity0U5HBK2m9g+Kh27g==
X-Received: by 2002:a05:6402:50cf:b0:5f7:f55a:e5e1 with SMTP id
 4fb4d7f45d1cf-600900e014bmr14091252a12.24.1747762866867; 
 Tue, 20 May 2025 10:41:06 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6004550358asm7728246a12.0.2025.05.20.10.41.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 May 2025 10:41:06 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 0/2] commands/efi: Fix sevral memory leaks
Date: Tue, 20 May 2025 17:40:17 +0000
Message-ID: <20250520174027.1219-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ed1-x534.google.com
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

ImhhbmRsZXMiIHRoYXQgImdydWJfZWZpX2xvY2F0ZV9oYW5kbGVzIiB3YXMgYWxsb2NhdGVkIHdp
dGggImdydWJfbWFsbG9jIiB3YXNuJ3QgYmVpbmcgZnJlZWQuCgpTaWduZWQtb2ZmLWJ5OiBLaGFs
aWQgQWxpIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL2xz
ZWZpLmMgfCAxICsKIGdydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMgICB8IDIgKysKIDIgZmls
ZXMgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCmluZGV4IDdi
ODMxNmQ0MS4uNjg1NjFmOWI2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xz
ZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCkBAIC0xMjksNiArMTI5
LDcgQEAgZ3J1Yl9jbWRfbHNlZmkgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksCiAKICAgICB9CiAKKyAgICBncnViX2ZyZWUgKGhhbmRsZXMpOwogICByZXR1cm4g
MDsKIH0KIApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYyBiL2dydWIt
Y29yZS9jb21tYW5kcy9lZmkvdHBtLmMKaW5kZXggY2JhYzY5ODY2Li5jYjM5YjdiYmEgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2VmaS90cG0uYwpAQCAtMTEyLDYgKzExMiw3IEBAIGdydWJfdHBtX2hhbmRsZV9maW5kIChn
cnViX2VmaV9oYW5kbGVfdCAqdHBtX2hhbmRsZSwKICAgICAgIGdydWJfdHBtX3ZlcnNpb24gPSAx
OwogICAgICAgKnByb3RvY29sX3ZlcnNpb24gPSAxOwogICAgICAgZ3J1Yl9kcHJpbnRmICgidHBt
IiwgIlRQTSBoYW5kbGUgRm91bmQsIHZlcnNpb246IDFcbiIpOworICAgICAgZ3J1Yl9mcmVlICho
YW5kbGVzKTsKICAgICAgIHJldHVybiAxOwogICAgIH0KIApAQCAtMTI0LDYgKzEyNSw3IEBAIGdy
dWJfdHBtX2hhbmRsZV9maW5kIChncnViX2VmaV9oYW5kbGVfdCAqdHBtX2hhbmRsZSwKICAgICAg
IGdydWJfdHBtX3ZlcnNpb24gPSAyOwogICAgICAgKnByb3RvY29sX3ZlcnNpb24gPSAyOwogICAg
ICAgZ3J1Yl9kcHJpbnRmICgidHBtIiwgIlRQTSBoYW5kbGUgRm91bmQsIHZlcnNpb246IDJcbiIp
OworICAgICAgZ3J1Yl9mcmVlIChoYW5kbGVzKTsKICAgICAgIHJldHVybiAxOwogICAgIH0KIAot
LSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
