Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8429BEE4982
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:36:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJkY-0001Wa-D6; Wed, 11 Sep 2024 05:34:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJkH-00011R-I7
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:34:45 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJkE-0005UB-Di
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:34:40 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2f75428b9f8so16404611fa.3
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:34:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047276; x=1726652076; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EqtjPjEny1Bc10neIwqmZtKuuufaDvmW4kN3F+mMozQ=;
 b=KQdEtitg2Li+cnsg5rrwV5lpmBzI+BFDniGBdWg9SonUAH/PZHcnKoRa2lJE0R4oQF
 T0OSF1l1KNoejIcsbR7wYltYQ8+H5U0NlA+6f6U//lEMlpNvmBlmnyTKIRu+V18UYQc0
 StWfOKvRqF7Av5sNvfBXOhAnVcpiP3SAEB5LWm8PIJFtG7zmEeoybN2bQkgRtZnv3uqZ
 RnjLo1crIqeZWHPmvGLKtTGELeHTzrOMVMcqTE5n3Oh+T6ax5vJV0VZiIuCjFCuedu+1
 LfllHeUAU1PJSC5mmX+Jq1KSWaQhNwvV8iHwBbP1zMQxbJzfzSvSs6KgtPOsDL4uBKhc
 yYXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047276; x=1726652076;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EqtjPjEny1Bc10neIwqmZtKuuufaDvmW4kN3F+mMozQ=;
 b=Aq2auDvZCwlNlJX4eyXlr4bf93r7g8LiabnclmKwr3ezUbLvvblCLPyfGI+8H80dBw
 s6usUfzDqInv1b9Pg1svNu0lBqp5xWmZbSVuc2svYXdj3jpPHCe0M0VDr05in/bIDFKe
 Szv0pfA0/czmoDAfTrw72hRObwyBvJc/NT+tXh9Oci8TeztRtDZURX+Lhll950DCKIdU
 AVmwTpcfSiae+32f6DvPrVqIz+fMHKYXWuKOu93w5EMAx6WabO2qWSIum0wnNiQwxwE3
 UapsL1HSW7pGnOWI2ofEh/uZ5LhfJnSjmvdoE20B+r54GYL8OiZHGJvxknUlUc1C/3zj
 RgnA==
X-Gm-Message-State: AOJu0YyKMDq1ueykW39+SEEhXQxET88uYI3C0jvWMgZnfyX7OUA6BBu8
 mhlOoEq5eZKVoXiJLG0Muh8YznuLMN3qCNk4ub1fUK5IN33IElHhpjdUUQ==
X-Google-Smtp-Source: AGHT+IEiBVqXleks/uvj8jUsTO+YitttPPR44L5J4wNR4gfLa8MHokusrLp1xo9m6+jD/0Nl6tTZGQ==
X-Received: by 2002:a05:6512:3d89:b0:536:2356:5dce with SMTP id
 2adb3069b0e04-53658818beemr16607314e87.58.1726047276013; 
 Wed, 11 Sep 2024 02:34:36 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f903b3esm1508467e87.195.2024.09.11.02.34.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:34:33 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v6 6/6] Implement __aeabi_uldivmod
Date: Wed, 11 Sep 2024 12:34:21 +0300
Message-Id: <20240911093421.1600-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093421.1600-1-phcoder@gmail.com>
References: <20240911093421.1600-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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

U29tZSBhcm0gY29tcGlsZXJzIGluc2VydCA2NC1iaXQgZGl2aXNpb24gaW50byB0aGUKY29kZSBj
b21waWxlZCBmcm9tIGxpYmdjcnlwdCBzb3VyY2UgYW5kIHBvc3NpYmx5IG90aGVycy4KUmV0aGVy
IHRoYW4gZmlnaHRpbmcgaXQsIHNpbXBseSBwcm92aWRlIHRoZSBmdW5jdGlvbiBpbgpxdWVzdGlv
bi4KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29t
PgotLS0KIGdydWItY29yZS9rZXJuL2FybS9jb21waWxlci1ydC5TIHwgMTEgKysrKysrKysrKysK
IGluY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oICAgICAgIHwgIDMgKysrCiAyIGZpbGVzIGNoYW5n
ZWQsIDE0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9hcm0vY29t
cGlsZXItcnQuUyBiL2dydWItY29yZS9rZXJuL2FybS9jb21waWxlci1ydC5TCmluZGV4IDY0NWI0
MmY1MC4uMjZmZTFjOThkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9hcm0vY29tcGlsZXIt
cnQuUworKysgYi9ncnViLWNvcmUva2Vybi9hcm0vY29tcGlsZXItcnQuUwpAQCAtNzUsNiArNzUs
MTcgQEAgRlVOQ1RJT04oX19hZWFiaV91aWRpdm1vZCkKIEZVTkNUSU9OKF9fYWVhYmlfaWRpdm1v
ZCkKIAlkaXZpc2lvbjMyIGdydWJfZGl2bW9kMzJzCiAKKyAgICAgICAgLyogQ29waWVkIGZyb20g
TExWTSB1bmRlciBNSVQgbGljZW5zZS4gICovCitGVU5DVElPTihfX2FlYWJpX3VsZGl2bW9kKQor
ICAgICAgICBwdXNoCXtyMTEsIGxyfQorICAgICAgICBzdWIJc3AsIHNwLCAjMTYKKyAgICAgICAg
YWRkCXIxMiwgc3AsICM4CisgICAgICAgIHN0cglyMTIsIFtzcF0KKyAgICAgICAgYmwJZ3J1Yl9k
aXZtb2Q2NAorICAgICAgICBsZHIJcjIsIFtzcCwgIzhdCisgICAgICAgIGxkcglyMywgW3NwLCAj
MTJdCisgICAgICAgIGFkZAlzcCwgc3AsICMxNgorICAgICAgICBwb3AJe3IxMSwgcGN9CiAvKgog
ICogTnVsbCBkaXZpZGUtYnktemVybyBoYW5kbGVyCiAgKi8KZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9jb21waWxlci1ydC5oIGIvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0LmgKaW5kZXggMTc4
MjhiMzIyLi40M2ZkOGY0ZDcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5o
CisrKyBiL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oCkBAIC03Myw2ICs3Myw5IEBAIEVYUE9S
VF9GVU5DIChfX2FlYWJpX3VpZGl2KSAoZ3J1Yl91aW50MzJfdCBhLCBncnViX3VpbnQzMl90IGIp
OwogZ3J1Yl91aW50MzJfdAogRVhQT1JUX0ZVTkMgKF9fYWVhYmlfdWlkaXZtb2QpIChncnViX3Vp
bnQzMl90IGEsIGdydWJfdWludDMyX3QgYik7CiAKK2dydWJfdWludDY0X3QKK0VYUE9SVF9GVU5D
IChfX2FlYWJpX3VsZGl2bW9kKSAoZ3J1Yl91aW50NjRfdCBhLCBncnViX3VpbnQ2NF90IGIpOwor
CiBncnViX2ludDMyX3QKIEVYUE9SVF9GVU5DIChfX2FlYWJpX2lkaXYpIChncnViX2ludDMyX3Qg
YSwgZ3J1Yl9pbnQzMl90IGIpOwogZ3J1Yl9pbnQzMl90Ci0tIAoyLjM5LjIKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
