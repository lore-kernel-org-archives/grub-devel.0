Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80869C369A8
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 22:03:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2zyU-0002cr-Aj; Thu, 10 Apr 2025 18:02:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyN-0002aw-NG
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:13 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyL-00045C-UF
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:11 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4394a823036so13542205e9.0
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 15:02:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744322528; x=1744927328; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=jDBARYGmyzmkNjErvntsEVrCLLTNjA4VYwTE1tbsDETVvEa6IjoLVtTsjUCANyMscx
 XE8TzZf/hpCuiRNekNv3vWETOpQsNFV4cqRsYNudgyabVZPOd3w0oYMYhcPpibu2UUrG
 t3Fj3IDZsI/nCGv4Ny3amISCHHYVX7xxDe7JrZcuB9AKiQ64KaDluvlr6bRGi2XXfnkI
 N21EeWxIarbb3hwrwTOnhmys6k1VN5VlUTwkoeu+wtlAwZYduv84ifdzOm+sEJyM3bIp
 TLf+7dBnD+BxIqIP5afEDQ8xo7Z5eWSCSv/AmpEEHsv9y0ijz1lybv+h3nEArAZ995DW
 /+xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744322528; x=1744927328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=mSDIE0t5WRsQ4ePxInemcW7xFuLZAttVbXiBI/wU7WmXonop1xz3nQXdECgVlMoWKb
 UJCOCIZkwB1ANQyAE+/rWmIgraLD40kCIUF15a6IbWxXEV5vMclo6/lKGSrs4BHDKMMO
 9Y0mzx1pzRL7FBKDeS16pWEq79sz49+4H8xhsbfp+ewjQRdfH5pW4i4aFeL8TSZ514qX
 pwqGecP3I6EdZ05jVjauvVjrmn7ti4MWTg24Flt1Z6rLcE7cHAKlh+UJas7X5WbJjUYB
 1uLyhMtzY8oQgKf7Q0RGrsljOuEWYWXV6aSo6cmv2FJcFumC2dhg9AHTHGX7rEjWNbFW
 RA4w==
X-Gm-Message-State: AOJu0YxBn0F55U7uoLHNh8P0XbnZC7gu1p1UJTNf1LRA/wdTfcPuf7KU
 qTCaL/B9K+xPnY2wLVVK64u+JOpkZEffKhPZQiMxD4SEbJAqnnrTD+hEIxuP
X-Gm-Gg: ASbGncufucNSsJTe/J+9ooRmr01vviGjY5ANyGZ4DI4gGEV9WvAL8xz7j+I1qF6boqx
 5Z7t3zsFx3lDw3+liYWIvgAEwwCckohRrQY723kbuLEuIs+2lU2Lyb5WWcOwxT9FYD0OO5v62Iw
 gB8sbz5VjYGJLSci1jG61N60ioKH95lAgxYABkjAfMcZkkJRjpl2pLrrAWJsxGrEwHltwPkyII1
 JxWQPRIdUty1qljjBp6FZNyJglemsv4s0FB7JDjufKFEtJpYP7Pa7LK/wI+RuDHegc1CQFlmwZh
 +AWcjH9Ao1c9Yc56CVld+4I77P07vN0=
X-Google-Smtp-Source: AGHT+IGXwrXFIx13cBy6frjhlTvQ+/MCYII4xdlhvZZF/8nhJOqzgLdB1EMmIFfXUOLnKJs6/gJLOw==
X-Received: by 2002:a05:600c:c06:b0:43d:fa59:af98 with SMTP id
 5b1f17b1804b1-43f3a9afb9amr1596575e9.33.1744322527857; 
 Thu, 10 Apr 2025 15:02:07 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43f235a5d31sm64019995e9.35.2025.04.10.15.02.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Apr 2025 15:02:07 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 09/14] Implement __aeabi_uldivmod
Date: Thu, 10 Apr 2025 22:00:17 +0000
Message-ID: <20250410220138.3983879-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250410220138.3983879-1-phcoder@gmail.com>
References: <20250410220138.3983879-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32d.google.com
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
