Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E057CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:48:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D5z-00062V-4B; Thu, 02 Oct 2025 02:47:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5k-00060R-Bl
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:04 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5X-0006pM-Pr
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:02 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3ee1221ceaaso343628f8f.3
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387599; x=1759992399; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=W1lexnAi9Bd6rZUN7hsu+TCtS50R+CPIW1BVHP/kvpA=;
 b=gjw4j/ZoAMYEP0qtanaQsIC6NJ5mqozgGnCJfAp8S2UuNX/lGfcWzaLJk6NYgq8OA0
 Vil/887BbfMoI3Krw5ZT48qnZQ1wOhA9j6mCk+29DPeNI7qMaWIuqsEpK1EB8mf2AxE0
 vw0LmJLa9oJcwctSk1QA860qQn+Gn20dSUCXAm76O8hTtt0vRxEgz7KSqRd4vscYrasb
 Ub733/oy5d8mOoOG6HR5KF/j/7cw9WKBtXpd/W3pCWTZurBGcITh0yQCJO+ZyOWTPRgh
 Y7+cSTj7iA0Phvcm6SjrlclueKZ+O6Iv2NnHmPBC0aLg8bC8fCOoPO6+BB9fw525DphP
 IMnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387599; x=1759992399;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=W1lexnAi9Bd6rZUN7hsu+TCtS50R+CPIW1BVHP/kvpA=;
 b=nU9ImikMQLSUZxp/7OSV2h98uwowUYyCUeo8xHcmG1mXhaldqBgPQ5KqFEe/ImoeU8
 w7dlM7XLVomLC0kVCjYyJL4lkVlRShDji6HwP/Y6oJxBkr+3zRJkoP6cOjrm8N9QfL6c
 WVrzdxQj+/TPK27wgDNdSgnYBlqEww8CNl8JUFlvuWOZPegp8Ds4JGeHrsCRoGVth6s0
 yU/QVvemZvG9yzBDz1jDiNUU5w4yLZqQChumvZHtC7jWqfYt6KcniAz0cCd4d7z+JROn
 SwoDxU1TAum8Dum+eq1gniyJ8GoAxxJAGH4GV68STDLNVE/3hboa8yPOB1ELo8hfDAmx
 WTtw==
X-Gm-Message-State: AOJu0YzH5XO7jtr/UQhViVko1yv+ajHYQiSNQVFGztw5MEH7ecPSZHD4
 rzVeG5aBXtyfDPAXPLqT+Dpz2YehUZ60tndjSZ9GfE/aDvaJxkbIUMpJNuP9tLlmqhoZMCSSSG2
 p0lhCdEs=
X-Gm-Gg: ASbGnctUACfMDgdi/qKolWRCl/Lyyfn478didFVg2ONQIS5tDHugMtZRIT9SJpbpPAV
 PndyX4YSiAmdvefOtEAxgpzOlzCYqnI+hbmrwOnY1u7NP6cfI7v8Np9ddfMUcZzRRwcMfV/Oum8
 NmnFoMLrq4wPTnVhK5XBQihQ3dtCS3F4nbMuAZl7O7eCVdt+sGhKe3/UriRHayaCCkCcNP+9hPS
 PLmFXhSMMJ0lzXxd1rrflk/PdVzFY2UNqbkYaWdxDUMMJZmLApPy5r+CWn0z562Q6WGYa0FW8p+
 xb3AXSJ9uL5pULPEhQY2TURcvwqw5Bbgg5/iqj7Cfh+Ef3cjlZ3UcY72+Gnt4K55KBBAUoF+nIK
 eok8j2fG8JcqsLeVm3Yhprn4JdWiTRMlBOzD2/nRcf63uSwTngw10dKDPyeMEZceDVHuAgwFGZN
 2atS2A6iTts3m4j6TcKSv+XKP+YzU8Q2nOzt2QpIUeRO1nXWfPHQ==
X-Google-Smtp-Source: AGHT+IECPjmt44OSEK+ulzgxHSBKXW+D9OBe7lpdOOD62D8nvZpeskBq5ApBMIssM3LfM1TH+YCZMg==
X-Received: by 2002:a05:6000:2388:b0:3e7:4697:297a with SMTP id
 ffacd0b85a97d-425577f5552mr4177130f8f.24.1759387599331; 
 Wed, 01 Oct 2025 23:46:39 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-28e8d111931sm14804655ad.17.2025.10.01.23.46.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:38 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 5/9] util/grub-editenv: wire unset_variables to optional
 fs_envblk
Date: Thu,  2 Oct 2025 14:46:18 +0800
Message-ID: <20251002064622.154952-6-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251002064622.154952-1-mchang@suse.com>
References: <20251002064622.154952-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mchang@suse.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIHVuc2V0X3ZhcmlhYmxlcyBzbyB0aGF0IHJlbW92YWxzIGFyZSBh
bHNvIGFwcGxpZWQgdG8KdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIHdoZW4gaXQgaXMg
cHJlc2VudC4gVGhlIGNvZGUgb3BlbnMgdGhlCmV4dGVybmFsIGJsb2NrLCBkZWxldGVzIHRoZSBz
YW1lIG5hbWVkIGtleXMgdGhlcmUsIGFuZCB0aGVuIHdyaXRlcyB0aGUKZXh0ZXJuYWwgYmxvY2sg
YmFjayB1c2luZyBmc19lbnZibGtfd3JpdGUuIFRoZSBmaWxlIGJhc2VkIGVudmJsayBpcwpzdGls
bCB1cGRhdGVkIGFuZCB3cml0dGVuIGFzIGJlZm9yZS4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEz
QGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJt
LmNvbT4KLS0tCiB1dGlsL2dydWItZWRpdGVudi5jIHwgMTQgKysrKysrKysrKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWVkaXRl
bnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggZWZjNmVjNWYyLi5hZDMwODg0NzUgMTAw
NjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIvdXRpbC9ncnViLWVkaXRlbnYuYwpA
QCAtNDc2LDE4ICs0NzYsMzIgQEAgc3RhdGljIHZvaWQKIHVuc2V0X3ZhcmlhYmxlcyAoY29uc3Qg
Y2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKICAgZ3J1Yl9lbnZibGtfdCBl
bnZibGs7CisgIGdydWJfZW52YmxrX3QgZW52YmxrX2ZzID0gTlVMTDsKIAogICBlbnZibGsgPSBv
cGVuX2VudmJsa19maWxlIChuYW1lKTsKKworICBpZiAoZnNfZW52YmxrICE9IE5VTEwpCisgICAg
ZW52YmxrX2ZzID0gZnNfZW52YmxrLT5vcHMtPm9wZW4gKGVudmJsayk7CisKICAgd2hpbGUgKGFy
Z2MpCiAgICAgewogICAgICAgZ3J1Yl9lbnZibGtfZGVsZXRlIChlbnZibGssIGFyZ3ZbMF0pOwog
CisgICAgICBpZiAoZW52YmxrX2ZzICE9IE5VTEwpCisJZ3J1Yl9lbnZibGtfZGVsZXRlIChlbnZi
bGtfZnMsIGFyZ3ZbMF0pOworCiAgICAgICBhcmdjLS07CiAgICAgICBhcmd2Kys7CiAgICAgfQog
CiAgIHdyaXRlX2VudmJsayAobmFtZSwgZW52YmxrKTsKICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVu
dmJsayk7CisKKyAgaWYgKGVudmJsa19mcyAhPSBOVUxMKQorICAgIHsKKyAgICAgIGZzX2VudmJs
ay0+b3BzLT53cml0ZSAoZW52YmxrX2ZzKTsKKyAgICAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZi
bGtfZnMpOworICAgIH0KIH0KIAogc3RhdGljIGJvb2wKLS0gCjIuNTEuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
