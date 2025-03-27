Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F264AC3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 16:32:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txq9Z-0006tO-Cv; Thu, 27 Mar 2025 12:32:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txq9U-0006nX-Uh
 for grub-devel@gnu.org; Thu, 27 Mar 2025 12:32:21 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txq9S-0005Dq-Il
 for grub-devel@gnu.org; Thu, 27 Mar 2025 12:32:20 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-391342fc1f6so1006847f8f.1
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 09:32:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743093135; x=1743697935; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=hD2hP9syd5ubkZ4lgFISZHIJXp5LWIyq372scilEyeA=;
 b=NPM3AMUbMyqfH90JNOyhGzwN0bU+uPRWJsOM+UESjYRXn7x5+zwquNl7cqQdWSSrWo
 XfOexxaU5u9qpSeL5J1QrPaKx6xwgR7XlCUToyRSeIz4UAoUPyxihhvGU5GG4TdP7ehL
 N6h+0leJcBC8y0RDhdFA6dbPFdV7/+jSjNT+tFpaSXQgVxT7TfJqmmoB7utNaK7TGYdT
 G0m9KckqId/2yQ4mGf176hJGRBNZybEcMiGtoy5fjXra/qJf1wTQ31QKjl3TxSIHM/gj
 DlclnBHRURsUwT00ZYZhQ4UJuW6h1O/ChSbns7uHrOSsJUevvHxZcOqz7Oj2/Tjaq1a0
 o4Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743093135; x=1743697935;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hD2hP9syd5ubkZ4lgFISZHIJXp5LWIyq372scilEyeA=;
 b=A2840ScSQixWzUtGZDUaAi0ZrRKp5G/ZGW7+BSw6BsFl1sur32hwoL02smEvZMGTPz
 HJGeRsr2C/RcEjvm9pT1DpvDZvMBtnk3tFdo5m6tLJ6GlJCwNjp9EebuKc6LURlTGBEE
 oynIVrbrd/9BDgIhPuBRMsaMDB7bIrugCUq2z7wcYgNAytugUaPT9tWEIrjU5ajwZep5
 QPvBainLll5Hv9bp/AfaWHW2sh/tCko7XDNsB3ykfQE2Y/xYeFktVZZXJ+Nv2xTi5uc8
 8IR9b+n2CHtAT076atMnBBSaZD8+pg7ZJFFFk4rkv1zEsKxbHiY7hknazQZO7UlC1axm
 7Qpg==
X-Gm-Message-State: AOJu0Yy22sS2FhDBxCH0QRE4Y+hw9QZjYJXnjGmUel6wZ5DH5mgI0tLf
 YuIjfzxVZnAxZ09by3IC1xUJYP5seqYJJAPky3S27C7fWvRbZKlxvL7u5A==
X-Gm-Gg: ASbGncuNV+NmUuuRCXtLf+WzFoQ9xmw9t/U/1DfrPRPrlVoRXCyBcDNN1tN+mHXhRDq
 oekL1lohNaCJE6V1rDdRpVe7ow46wj49+XHJK2VAQ12HchKsPejzcpZw3ZF/QqKrCGqrhiIBTip
 cIPBe/W8ot3qGDOD9ol90E23rDmcBBRJfXqWIhwkH5MJPk74BisdIqB2Ab4I9vuQqkGoMFKYAT2
 MX99fe85HXiOJc1WtS94/NqWetwAVURFoVAH86CG+22cFAidDrG+PPlX/IWjDbsD63v4buWrSA7
 tvzbRN5nftaTicN1gFyL9gzzNLYg1vpkiLjf
X-Google-Smtp-Source: AGHT+IHcY7Oi2U9PAMVhXA1+RXK8Li3t8vz3ZREmm5Rlk7dO7t38ntisxUkhzGp791ZZ8jxRpY6LVg==
X-Received: by 2002:a5d:64cc:0:b0:398:fd9b:b935 with SMTP id
 ffacd0b85a97d-39ad1773756mr3772130f8f.53.1743093134811; 
 Thu, 27 Mar 2025 09:32:14 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c0b658a32sm13036f8f.19.2025.03.27.09.32.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 27 Mar 2025 09:32:14 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] Add convenience TARGET_CROSS
Date: Thu, 27 Mar 2025 19:32:04 +0300
Message-ID: <20250327163212.299327-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x433.google.com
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

U2V0dGluZyBhbGwgVEFSR0VUXyogdmFyaWFibGVzIGlzIGN1bWJlcnNvbWUuIFRoaXMgY29udmVu
aWVuY2UgbWFjcm8gYWxsb3dzCnRvIHNldCB0aGVtIGFsbCBpbiBvbmUgZ28KClNpZ25lZC1vZmYt
Ynk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGNvbmZpZ3Vy
ZS5hYyB8IDEwICsrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDUg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmlu
ZGV4IGFkMWU3YmVhNS4uMzRmNGY5NDE1IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIv
Y29uZmlndXJlLmFjCkBAIC01NDAsMTIgKzU0MCwxMiBAQCBpZiB0ZXN0ICJ4JHRhcmdldF9hbGlh
cyIgIT0geCAmJiB0ZXN0ICJ4JGhvc3RfYWxpYXMiICE9ICJ4JHRhcmdldF9hbGlhcyI7IHRoZW4K
ICAgdG1wX2FjX3Rvb2xfcHJlZml4PSIkYWNfdG9vbF9wcmVmaXgiCiAgIGFjX3Rvb2xfcHJlZml4
PSR0YXJnZXRfYWxpYXMtCiAKLSAgQUNfQ0hFQ0tfVE9PTFMoVEFSR0VUX0NDLCBbZ2NjIGVnY3Mg
Y2NdLAorICBBQ19DSEVDS19UT09MUyhUQVJHRVRfQ0MsIFske1RBUkdFVF9DUk9TU31nY2MgJHtU
QVJHRVRfQ1JPU1N9ZWdjcyAke1RBUkdFVF9DUk9TU31jY10sCiAgICAgICAgICAgICAgICAgIFtB
Q19NU0dfRVJST1IoW25vbmUgb2YgZ2NjLCBlZ2NzIGFuZCBjYyBpcyBmb3VuZC4gc2V0IFRBUkdF
VF9DQyBtYW51YWxseS5dKV0pCi0gIEFDX0NIRUNLX1RPT0woVEFSR0VUX09CSkNPUFksIG9iamNv
cHkpCi0gIEFDX0NIRUNLX1RPT0woVEFSR0VUX1NUUklQLCBzdHJpcCkKLSAgQUNfQ0hFQ0tfVE9P
TChUQVJHRVRfTk0sIG5tKQotICBBQ19DSEVDS19UT09MKFRBUkdFVF9SQU5MSUIsIHJhbmxpYikK
KyAgQUNfQ0hFQ0tfVE9PTChUQVJHRVRfT0JKQ09QWSwgJHtUQVJHRVRfQ1JPU1N9b2JqY29weSkK
KyAgQUNfQ0hFQ0tfVE9PTChUQVJHRVRfU1RSSVAsICR7VEFSR0VUX0NST1NTfXN0cmlwKQorICBB
Q19DSEVDS19UT09MKFRBUkdFVF9OTSwgJHtUQVJHRVRfQ1JPU1N9bm0pCisgIEFDX0NIRUNLX1RP
T0woVEFSR0VUX1JBTkxJQiwgJHtUQVJHRVRfQ1JPU1N9cmFubGliKQogCiAgIGFjX3Rvb2xfcHJl
Zml4PSIkdG1wX2FjX3Rvb2xfcHJlZml4IgogZWxzZQotLSAKMi40OS4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
