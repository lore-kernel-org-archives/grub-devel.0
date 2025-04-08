Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 343F6C369A6
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 18:49:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2E05-0007JB-Ls; Tue, 08 Apr 2025 14:48:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dzz-0007H1-Hn
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:43 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dzs-0003Fm-5w
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:39 -0400
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-43cf05f0c3eso38948595e9.0
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 11:48:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744138109; x=1744742909; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=b0v1ohfS386xndPmcEvWEMxbrF6eux0+RQb7vUm8NCcokfc99eEq/asr+/sDsQyTzi
 yV41qZlfhJJClSm2FpDUtnQ+a3KeUChlmPWiX4Pqp+2B8F2RdHxOLOF8ZdfBIS/e7pB+
 NJnaUYFbxZin5O51JfhZxt41HMBYoNSVaqq2fc74JiSIwUd231+JBc0Kj9eaO8knZSsZ
 BRro61DUMczaYpyKLJhhw7H4JQytCh3qE3VtsPmNmcDFq3dZfBpVBs9efp9VuZcMrpUI
 oBwtTv3sBMXzGI9SJGJceK/NViAENgmJJq4HQAipzh8LT+tE/z9ajkLFI5EUMGRWr4Y/
 TRLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744138109; x=1744742909;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=vuGssx2Ujk69M/9bBe9Ho7KwMbYdQF65WYhr+q6vUgZRvph58mKOZ8C3bO9qkNK+Tq
 NHP/pX2UIVvUQqpWqOub3fT7oMl44BDdcqU+t6m4vx4zk/M90bWFSedPYwDMh1PwTKUy
 Gvb8JCCMDqWPPXvbyD8t0gn+elO3WBg3jjIypX/s8YQgeUhrcJRY0P4zw0AjOsdH3Ojz
 KMEPSlg6VbbysPuV2uXbuDbOgZXlzw3+fRUhXylJZ61HOCdwJ6ukcQ3pha3+8TaUGyCM
 m52I5nOWUisMwSXDj/vLzaalsmKxuUGNxuBOx9VUo/VM99ePO7jCxkF96eUQ8tFVnYiG
 WrvQ==
X-Gm-Message-State: AOJu0YyvwXTP9YqI0hn/tE0QLuX21jb4BwxmLHiENsdanOZf7e36l+kT
 UF6JcXiKBnSklDxLUJ0x2PJPrHWAx/54qEzxD+xQRX8n3hhk6+1cQcNhveFE
X-Gm-Gg: ASbGncsKCsCSLV4UbsKww5/ObUZWq2QDaqptklQFN+2VB2mPg0HB1DmqCcfcHlg8fk/
 f1V982LeYFXIkCfS0ebgHd0xcpFXZav9Fl+4C+hHGweCHTD/o3cSSCMMp6vlx18y9uk0WIc6Yn3
 nXIF3LQ/xR2Z5yTEmehvDQ65m+clcMYW+VYn5cgdHvH6RtM7a8+V/BmskzE5/wGFCwZoIozjsbd
 dd+uDR9N8XutZK5LrdHqa1TGkhbt0lvcq5UwFucJ4sw630EcMS/AMxI41eG8TrxzwsRUaA0r1UD
 2rKRMMbYMTC75mmSfnyCiF4X2+WUd4Szhwg=
X-Google-Smtp-Source: AGHT+IFxTmIQb0y34UscZVcikBKdJr3NT7kwhZ4G1Bqhu6Nu9yO1Tx097mHOPzwpkz+SFnbDY22w1w==
X-Received: by 2002:a05:600c:c0a:b0:43d:585f:ebf5 with SMTP id
 5b1f17b1804b1-43f1ec7d133mr2061365e9.1.1744138108716; 
 Tue, 08 Apr 2025 11:48:28 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43ec342a3dfsm172056555e9.4.2025.04.08.11.48.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 11:48:28 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v10 09/12] Implement __aeabi_uldivmod
Date: Tue,  8 Apr 2025 18:46:26 +0000
Message-ID: <20250408184800.3517114-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408184800.3517114-1-phcoder@gmail.com>
References: <20250408184800.3517114-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x330.google.com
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
YSwgZ3J1Yl9pbnQzMl90IGIpOwogZ3J1Yl9pbnQzMl90Ci0tIAoyLjQ5LjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
