Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB177C3600C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 13:20:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u28qr-00065Y-5B; Tue, 08 Apr 2025 09:18:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28pv-0005HA-4R
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:55 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28pt-0007rB-7d
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:54 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-549b116321aso6330806e87.3
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 06:17:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744118271; x=1744723071; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=cdYihNsJ11c4p1hg/M4CnNshRc6TJNfJ27an0p/eAMC/gjbqsagTbqCXVFmXZi5Iay
 yFOp50cUBnFmmJ7atZ2HfWJS23IZkowYwtsxgOriTAz5MWO4NPn/yBFBdWV1lq+LVZC7
 1xInhzO7kQM6JThWiCyXEPOO+ZMxYnvwHVacIBHCWoXh3QCpiBLeO9UuQ640XPemM+Tw
 PvWwI20sv4iqbGml11e0RBVUDBhvtYHszp2AsiA2ESrys8NTQk+1EkbElWkUs8q4IILb
 I1wBkMB6o9hA4ll6gFXTMBtQi/agikX6sxIhEtuwyj/rQg/AzFxV2oDxW/BxOgTdSjZP
 bMvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744118271; x=1744723071;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=S9+F1APbMN9ZOtfPSgnCbbmxgONVPu1BhLo4e8soGPnvidA87UcxL5NatXVc5tmVL6
 LYCFHP7DqKUtRKXQOhOreoy2iKv97BMYwjWyVQhbQ50/oiJmc9bc4TdIGk7786xl7dtj
 fY/O13mMXGviPS3dkHji6OsNyno0TPCpjpmm++omqYJrNXBNsRxDCvrV19v5ioGIDLxe
 TlUYBCTiaZObJamgpljzdqmDkCh6GR/p7WR/s9avwZ5r8/IhsIynQkzdhPZTzKwz5Y6/
 PKIVZB885Hgy/AFXUxWKAlOcdTOQxeVQWGqaO8gxSkrbehAnVF7qgazd2N0r4ZJBRmFH
 Lp9w==
X-Gm-Message-State: AOJu0YxpMXYIA6yJXXfx73zkQ8Ng+09lDf2K3j2dh+an5qaDmEn3FhFn
 sgxjXweSnsMI8838Gm2lhCJiRIqwoGz1ZGRN8db+EH3N7YITnoesARyGSIQi
X-Gm-Gg: ASbGncvDTY2YApa0C2PjnZKvXVi9+1mI0NU3o/yh8aUrlC3hFonhyyjMqzrZtgUwsB3
 qhpGrb+hm7FgDJed5Oa+SJJaD8k33VJsjQO8cbXYPbE0v0Zgrca8i9mfs32U6qv1raFEgFxe70m
 1nR5EEuEDtiwkHZjr5bq1x9zQGaaxtbublQYuJmahaGeGrmLGD4M/hUoQsaCuAIfBJK8Q/rP5xw
 RRbuvRzw9kPfSYJ1/FFg6qJ87zOtQxUbh5STbt8FhP1h7JKeljKlYSieSHUQEuMGQ74Rt73js30
 SY68m46qMELdGK+3Xcq+RGMaZbvYBaXEFYnC7mKK+CWFRd0leyCmcs5QO/U=
X-Google-Smtp-Source: AGHT+IGkLCExaHvk+9y5PT+Z9LBBOAFyr9pVpRQyHp1TSsdYvG8dd5rrqG+IydwqKyOypdN2Y344dQ==
X-Received: by 2002:a05:6512:1282:b0:549:8fd0:bad8 with SMTP id
 2adb3069b0e04-54c22777a0amr4515058e87.21.1744118271113; 
 Tue, 08 Apr 2025 06:17:51 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e63637fsm1533323e87.123.2025.04.08.06.17.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 06:17:50 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v9 09/11] Implement __aeabi_uldivmod
Date: Tue,  8 Apr 2025 16:13:14 +0300
Message-ID: <20250408131720.3294860-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408131720.3294860-1-phcoder@gmail.com>
References: <20250408131720.3294860-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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
