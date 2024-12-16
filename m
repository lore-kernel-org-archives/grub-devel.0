Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04CE3E7717F
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 08:05:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN65Y-00035E-5j; Mon, 16 Dec 2024 03:04:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65U-0002oU-PG
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:22 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65O-0000IV-2k
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:20 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-388cae9eb9fso831003f8f.3
 for <grub-devel@gnu.org>; Mon, 16 Dec 2024 00:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734336251; x=1734941051; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=SXtXCKVdTZxECw8/sGtnQOcrKHb0/dRgD/uhEYhH7os=;
 b=ONj4Q5T7TN5Y3O+G9UXKylCG3wb5dGA/12khpmNOer8hUVcHqml7tTtjd8uff4/kYk
 jpFZjQqs4uh2KBlzT4Usre8gCsBthp8wihzU590dDFLeI0enQH4JnJU+/JJwcTs/yoSp
 tzJH85K0ctpeOAG0dEoAiRPy8noYju7C9/uX5PvxYH+YyJ5AMdrNIhbvBa3z8+5kSUyM
 6lkm+2Ua3jAmBBZ2UmEB7pQH1GaNE8FZvsrZt1MDuIJbZn7m4PZxJ1JFIsIJSp1lOeNS
 SMf7nBN8jYcCUU147fhiSiwKcHH4gzfLlDzAFC6pOiceV9vMyoeP+ZRBlZQgjr8cTCUr
 jhiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734336251; x=1734941051;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SXtXCKVdTZxECw8/sGtnQOcrKHb0/dRgD/uhEYhH7os=;
 b=QjBvBYWCcXVj3AGqAvdY3MmGx19uqzrtJb9fGFlAoBPvJvKLq6jqJLhm4BLbEGqc97
 spZs05FanP97TvGyD0zNrjGJ37oKj1StFwF5bfTUxD+wXZmTPK8C39osyk9OrblWXOVp
 +OVIoqFEFy3CPDbPyW02Z9nEO3a6tmwmeEHpci1BML16F3d5i4BVLVW6dhpRp9mFcMXL
 5n7j0jii2CrfI6jTw44utgRKWK1qc7CJje4wibnaxBtZo9DvBMAixyVnzoIlRonsRnAg
 oh2pzQsTV0zHacVwusa9zsfwzysDUx7DNg8dcZpiJGdEFHDFwJJ00wq/sx0Sd4vOUy25
 /1sQ==
X-Gm-Message-State: AOJu0YwsEDX8TTpkbIaPGBa2dVCw0K2e/xJ2F47425186MPAhHECiQg5
 yrKEssO8N2ccUCKe96b7FUJykmqS0jAHM/citIZ+ObNgDZ73xBjFcPxKZZRK/4jzaQs0yhgO8fx
 dbzc=
X-Gm-Gg: ASbGncscdxNwogA0YYUA8MQFfPeNW289rn7GcaFWsLuFD28uTrMsIfNISRPmcH55Hq2
 d4s9Fhp1KRovZKxz7wlWN0r14lQ0pbijwCltx8FivV8y/GYpOQ7hNVYuYOPxB+AUpolUslVFqCP
 CndpzOawSW/TaaopwZpjEUATUMJcIFavSpenVGIwHTg4jCGHQRHgR7IOp3qpFzy2LoOuKitIgkw
 mDKr7Uyyg+s60mDmXvI4SuvmzVkYpLMhY9cq8kPgkUlydVjO2xJzSgnBSncy9MXSD9iE13rBTZQ
 IASmvjASdrBzNxWWDAuSSxgMPBha5P73dAP+XuvdMPA77l6X
X-Google-Smtp-Source: AGHT+IG8oDpmogZVb+Vj52AYJZkaqpPIyuRaZWK1ssajB2QlR9ArebSodg/gAbBCuciewJKTOSi6KA==
X-Received: by 2002:a5d:584c:0:b0:385:f092:e1a with SMTP id
 ffacd0b85a97d-38880ac620fmr9251367f8f.11.1734336250895; 
 Mon, 16 Dec 2024 00:04:10 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72918ac53cdsm4274798b3a.23.2024.12.16.00.04.10
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Dec 2024 00:04:10 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 10/10] bootp: Fix logical operator in DHCP option overload
 check
Date: Mon, 16 Dec 2024 16:03:39 +0800
Message-ID: <20241216080339.444308-11-mchang@suse.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20241216080339.444308-1-mchang@suse.com>
References: <20241216080339.444308-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mchang@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIGdydWIt
Y29yZS9uZXQvYm9vdHAuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvYm9vdHAuYyBiL2dydWIt
Y29yZS9uZXQvYm9vdHAuYwppbmRleCA4YmYwY2E3ODIuLjBiZmEzZDE4NSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL25ldC9ib290cC5jCisrKyBiL2dydWItY29yZS9uZXQvYm9vdHAuYwpAQCAtMzc5
LDcgKzM3OSw3IEBAIGdydWJfbmV0X2NvbmZpZ3VyZV9ieV9kaGNwX2FjayAoY29uc3QgY2hhciAq
bmFtZSwKICAgICAgIGJvb3RfZmlsZSA9IChjb25zdCBjaGFyICopIG9wdDsKICAgICAgIGJvb3Rf
ZmlsZV9sZW4gPSBvcHRfbGVuOwogICAgIH0KLSAgZWxzZSBpZiAoc2l6ZSA+IE9GRlNFVF9PRiAo
Ym9vdF9maWxlLCBicCkgJiYgIShvdmVybG9hZCAmJiBHUlVCX0RIQ1BfT1BUX09WRVJMT0FEX0ZJ
TEUpICYmCisgIGVsc2UgaWYgKHNpemUgPiBPRkZTRVRfT0YgKGJvb3RfZmlsZSwgYnApICYmICEo
b3ZlcmxvYWQgJiBHUlVCX0RIQ1BfT1BUX09WRVJMT0FEX0ZJTEUpICYmCiAgICAgICAgICAgYnAt
PmJvb3RfZmlsZVswXSkKICAgICB7CiAgICAgICBib290X2ZpbGUgPSBicC0+Ym9vdF9maWxlOwot
LSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
