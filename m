Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7C5BC369AB
	for <grub-devel@archiver.kernel.org>; Fri, 18 Apr 2025 15:41:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5nYv-00087B-1H; Fri, 18 Apr 2025 11:23:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1u5nYm-00083P-Lw
 for grub-devel@gnu.org; Fri, 18 Apr 2025 11:23:24 -0400
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1u5nYa-0006uO-9f
 for grub-devel@gnu.org; Fri, 18 Apr 2025 11:23:20 -0400
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-2d4f8c42f49so1016286fac.1
 for <grub-devel@gnu.org>; Fri, 18 Apr 2025 08:23:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744989782; x=1745594582; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=/b2fyjLCe+2SFNYzEs22U5Xgx7JR+NL7+af0D6hp/SI=;
 b=euRi27VTVemJALloG7fC3gjyleAAH9aBoySZyOoiT2qnUM/thlMMAdYVUFNzId3YGA
 JrzCc7zAfpt+oK+7YaY9KbZ6PoXepNmCewvW5a7dUmumEkAl3azkWLIBDcvqd6OY1/FB
 WJqXcFJFzoFLsIALIDuL7XjtdiCSRfj6Bf+ox06fUFZJmN9CDQSXGYcZb2aSSMRDJCMm
 dzi8lDBlmhj1zX/Yc8wdQOom4TPXYBqPIM51uXtUvFcn8RlMH8BZMrvhHfybMnGxo3W5
 uPb6jFJhL1LhVWGo3qrFPHnQEqeGSYuBaIfyenhnheDmF+Q8p0w3YLfxrPWMAe/u/3xe
 Pl5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744989782; x=1745594582;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=/b2fyjLCe+2SFNYzEs22U5Xgx7JR+NL7+af0D6hp/SI=;
 b=nRDJ4ufBvQStccm/quRbTvKJ32BHFc6RF58ATTiS13/uQte2iW5tPfv8fA4GdMG/Pw
 QEPj+uDC+pq/38lVtEoUOKE6kc27y8ASf5RTTfAijzt/HPDu5XIokRZmU/HyvHHrWeeq
 uXibTz1mpeAGo/V2Ps33OAz1yxrRRi+9WTaq9ai7cQ10WaKGhDjSnszO/TTvLLHIpOcS
 oeNQ1HfSnzLpJPDyENTxsZdRrQZBn7ru8LtJbi4fW1kACEBx4upJimo98CLesQR9dYvx
 dsQk+OIbOYIVVY9dZZSHXSstELoSVeWPVdTQ+Pjy/LwnkAg7crhdSuUP2HT3BjcdQ7xH
 660w==
X-Gm-Message-State: AOJu0Yygux5I6cyZit2SNDRlI9I9yHD54aPoRI6i3dCoZX/gWoEEbYkn
 zGJpyYPQjnF7HZWDSvtMxYdqrPlQ3QlbznOTvmtzQ4ZGb+2rSTc4Uz/gW5DH
X-Gm-Gg: ASbGncuMZmAXixsLD5S20BhkaBxYYLnmbI7AxlFA4mTvMZdKwGGb6qVwj5kgU1ixFAl
 zZ3fbgKpnewp1VPFRLx6uGVj+9HiRog2PYWro1QsFF+BUaH25BZonC8BtgZSPoVlSsyfzfwRVT/
 FK6N9/Hgb46yFrB/1x3w2dnOS7033WyW3z2DEhTsXgx0HrBqDih75U6FBiRLtvO1ugqX9Bu2LsB
 By4M8+wB0BY2t3CL2+5jnJ09QnW06p47eQOacevf4ZbdUDAYg5HHnKK5CvQ+6nR84IWOwMiSR1L
 2btO9Gz9PZ0DMRrmrRuB66RnYRhZLqQvtoPp7bJbe4vVFe/cI7YFHhGMdtbIuc2o56U84+k1n2A
 RmPGmNf4JXPfeyL05vCiBIExizIWBES3xS3Uhrf4q
X-Google-Smtp-Source: AGHT+IHDo/ULG1fF4kg1q5Ul5EHYqZlCq30ewpGcnes+lXVACsUQ/r37EyGKnC4VZklNBXQQTpiJXA==
X-Received: by 2002:a6b:dc01:0:b0:85e:16e9:5e8d with SMTP id
 ca18e2360f4ac-861d8a0d6a1mr387572539f.7.1744988054294; 
 Fri, 18 Apr 2025 07:54:14 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4f6a39991d2sm468791173.134.2025.04.18.07.54.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Apr 2025 07:54:13 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, masayuki.moriyama@miraclelinux.com,
 andrea.biardi@viavisolutions.com, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 0/2] Support dates outside of 1901..2038 range
Date: Fri, 18 Apr 2025 09:53:58 -0500
Message-Id: <20250418145400.55884-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2001:4860:4864:20::2c;
 envelope-from=adhamilt@gmail.com; helo=mail-oa1-x2c.google.com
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

U3VwcG9ydCBkYXRlcyBvdXRzaWRlIG9mIDE5MDEuLjIwMzguCkFkZCB0ZXN0cyBmb3IgZGF0ZXMg
b3V0c2lkZSB0aGlzIHJhbmdlLgpWYXN0IG1ham9yaXR5IG9mIHRoZSB3b3JrIHdhcyBkb25lIGJ5
IFZsYWRpbWlyIFNlcmJpbmVua28KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVn
cy8/NjM4OTQKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NjMwMQoKVjIg
LT4gVjM6IEFkZGVkIGFkZGl0aW9uYWwgY29tbWVudGFyeSB0byBkYXRldGltZS5jIHRvIGRlc2Ny
aWJlCiB0aGUgb3JpZ2luIG9mIHNvbWUgb2YgdGhlIG51bWJlcnMgdXNlZCBpbiBjYWxjdWxhdGlv
bnMuCgpBbmRyZXcgSGFtaWx0b24gKDIpOgogIGRhdGV0aW1lOiBTdXBwb3J0IGRhdGVzIG91dHNp
ZGUgb2YgMTkwMS4uMjAzOCByYW5nZQogIGRhdGVfdW5pdF90ZXN0OiB0ZXN0IGRhdGVzIG91dHNp
ZGUgb2YgMzItYml0IHVuaXggcmFuZ2UKCiBncnViLWNvcmUvbGliL2RhdGV0aW1lLmMgfCA0OCAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tCiBpbmNsdWRlL2dydWIvZGF0
ZXRpbWUuaCAgfCAxNSArKysrKystLS0tLS0tCiB0ZXN0cy9kYXRlX3VuaXRfdGVzdC5jICAgfCAz
NSArKysrKysrKysrKysrKysrKysrKystLS0tLS0tLQogMyBmaWxlcyBjaGFuZ2VkLCA3MiBpbnNl
cnRpb25zKCspLCAyNiBkZWxldGlvbnMoLSkKCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
