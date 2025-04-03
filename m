Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3EB35C3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 23:08:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0TeV-0005b3-St; Thu, 03 Apr 2025 19:07:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TeK-0005P3-7e
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:07:04 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TeI-0003Dd-Me
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:07:03 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5498d2a8b89so1577639e87.1
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 16:07:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743721621; x=1744326421; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=fEF+dmxIxuQHQmERqhpzKAY6VVvHMIawFJ9Z4u8WCJ3woYVsjSSjzwrEksIYzTiZXv
 v621MEIqV4792Xg/KNHmEGB745YYAH0390Aq67HHW+Jy1biiSv6X78NFBXigBl5NObvZ
 EtNhFrlN2pj7YbpGe+dJrZ3eVQ7NGRpz5O5EnQ1aNzdYS9oLCXS4bgWEGA0IoKIG1Agz
 MTI00gyMDcmlD47OYbztXQjEd+7mtFSX/54VD8LqBUTL73uZg77rc4BvaNI5laGf5xdn
 T0vLyHFVKo6Wwk2A6Youhp/7pXrRMSItS11nji83hUxGA9W/4zMk2EmnSldLs0QxhVQU
 HH7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743721621; x=1744326421;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=r0+t6Tql6CElxYtkuG+HWq1UsHlVI8z8kiWgwU46KWXN7LFB3OiLOZHl+PNHn5d9my
 Tczni7AoHtYgshu16qbs5Zx5WIsmuElSgQ98Q9SeNnfTtG6NCm1pqyEaYKBN7NfM/oIn
 Z2ETC3m0wF3jT/Ss4PFVfaI2S8QJ9jr6oxKxxwumlrwUi0QIpPgDqlY6U5pgews+pFev
 Ye/4W3tbqdWMCNopgqtIAbWKeZ1AS0CpShujcS2ReT3RM7Rj0HjaDWrMKvKvjCCXkLjf
 kSoGLWg0FB57vncJzVRwKhVSBO6nNthyDK6vp0JxPsH0F+Ch3ovJOn1bH1ME0hNtxQah
 vwAQ==
X-Gm-Message-State: AOJu0YzP59O9vAqZ/eovNEEKqncwXESTNps0pAEkCQe+0m5u76Sf5Lxs
 lIBVkXEyuLSGsSMw6mpE6qAt4Kk5oq1Qee19ktrGVjkb6hc2YhC7VSlUy4wE
X-Gm-Gg: ASbGncu9q9wUMsowsDr2Kj5h00PH8a5eebaYmocZzQNu4rPTVTXxLQWxS3g2VYh62hu
 XEBJB7ChFpeeU1dFjmixh/MZKbst5BU9ka1BVfT95BJpbcPR4nT7HwTXys4y3iYGIHqWD56oK0c
 fBtNSjTUGzDQs2wxb0DnROvKfhIG77tpo4W9Ws6RkhwiuyEbMYgru447fGfySeApmVLU4XZnfyT
 9HGp7YQPacrzc5Hg+vYziPNlM4Y0kM5GFGCQ4+TAIhdlG0CMBEew5a/gFTsJwgXfcgdcsyBb4uB
 XUtun3/5pHL1sDT/X4pI7kInCjDr2qMDMs2a
X-Google-Smtp-Source: AGHT+IHzyDaoJrWYXs0b6pC42TRVTp5nZiVAOmograPjN3DNOP6wDHURm144EGBBC8it4KslP2hm+Q==
X-Received: by 2002:a05:6512:124a:b0:545:c7d:1784 with SMTP id
 2adb3069b0e04-54c227dc8b5mr239409e87.43.1743721620588; 
 Thu, 03 Apr 2025 16:07:00 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e635ba3sm287341e87.156.2025.04.03.16.06.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Apr 2025 16:06:59 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v8 9/9] Implement __aeabi_uldivmod
Date: Fri,  4 Apr 2025 02:05:11 +0300
Message-ID: <20250403230630.3572282-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250403230630.3572282-1-phcoder@gmail.com>
References: <20250403230630.3572282-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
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
