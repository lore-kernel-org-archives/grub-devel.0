Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99EFDC54E66
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:08:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQC2-0000VV-6x; Wed, 13 Mar 2024 11:06:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBz-0000Us-EM
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:55 -0400
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBu-0005I2-C0
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:51 -0400
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-68f41af71ebso9359106d6.1
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 08:06:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710342409; x=1710947209; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=U2qmXAF7kH+Xo7dcYPNWV07zKXcD5akVAYdTNUPm5Ak=;
 b=maubTwPvyqkBk1bzOQLuZ3c2XEzImDzj93K51S7KULKkCFvcnnxznwR3fy3hoQzttY
 AqSbj5cpst6GUKjh0spL1JOf5JtqrhZvzWYfNC4/RKwQFOFr4Zb8X1+DOAA8LhDwm3CY
 K0lRHTfrOq94Zh4OuU9Lnct9pBPzWqzh+T/Yk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710342409; x=1710947209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=U2qmXAF7kH+Xo7dcYPNWV07zKXcD5akVAYdTNUPm5Ak=;
 b=I2AY5CHfA1Ftuw7Fd6OEakl5ZJDdjJdMJQjpLh0fOv20qmsZGw4tUDshPtQmuOKp9e
 4/lf2Ieeb8gqqhfMfZTzyrUF80BvNvwN4sLtnX5bSr8wtsf5qoNrc2IMJb0Vo7VOJqBh
 xMZ4B+eaovZGLE4S24mn/P8Yw7hCOAp4yypdxem3e62EzEkOE6TFiv02cQJ8IXQR0Dkd
 n1PZ5ZFbE3TQO6GK/IKnl10iexbUbP5vxphxGJTB7p1fN0n/HpMvhYSByu7iBaFRJqzT
 XNB+Dlaw2dcKc/X0Md0nSbokX0U0yp8xauRjUTH74OdYo9dLAEoEzoOmjtkl6I5mhSP0
 eYNg==
X-Gm-Message-State: AOJu0YwD3z05W8jEgoPWz3Z1crmkrccIAUMi1vZyCVGtvje9Ry6ahVMN
 yrOIUFM2Ra8SfhLNxpmHIvuQxzACcSyXfqoYyZTBJ2LjGODlcCEvQjgjujsQleINdUvxOdm9+lU
 j+w==
X-Google-Smtp-Source: AGHT+IGQZ+RUgmwNMglkrjL/bMqOBHmzI4m56/rX8h6MM0HjI4O+cM+TZ42/QjkUrbzW3oCnXKu05Q==
X-Received: by 2002:ad4:4e14:0:b0:690:b40b:8084 with SMTP id
 dl20-20020ad44e14000000b00690b40b8084mr74464qvb.40.1710342408924; 
 Wed, 13 Mar 2024 08:06:48 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 p10-20020a0ccb8a000000b0068fba49ae81sm4786811qvk.57.2024.03.13.08.06.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Mar 2024 08:06:48 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH 6/7] efi: Allow loading multiboot modules without verification
Date: Wed, 13 Mar 2024 15:07:47 +0000
Message-ID: <20240313150748.791236-7-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240313150748.791236-1-ross.lagerwall@citrix.com>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qv1-xf31.google.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.971,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R1JVQiBkb2Vzbid0IGRvIGFueXRoaW5nIHdpdGggbXVsdGlib290IG1vZHVsZXMgZXhjZXB0IGxv
YWRpbmcgdGhlbSBhbmQKcGFzc2luZyBhIHBvaW50ZXIgdG8gdGhlIG11bHRpYm9vdCBrZXJuZWwu
IFRoZXJlZm9yZSBHUlVCIGl0c2VsZiBkb2Vzbid0Cm5lZWQgdG8gdmVyaWZ5IHRoZSBtb2R1bGUu
IE11bHRpYm9vdCBtb2R1bGVzIG1heSBjb250YWluIGNvZGUgdGhhdCBuZWVkcwp0byBiZSB2ZXJp
ZmllZC4gSWYgdGhpcyBpcyB0aGUgY2FzZSwgdGhlIGV4cGVjdGF0aW9uIGlzIHRoYXQgdGhlCm11
bHRpYm9vdCBrZXJuZWwgdmVyaWZpZXMgdGhlIG1vZHVsZXMuIEZvciBleGFtcGxlLCB3aXRoIFhl
biwgdGhlIGZpcnN0Cm11bHRpYm9vdCBtb2R1bGUgY29udGFpbnMgdGhlIGRvbTAga2VybmVsIGJp
bmFyeSBhbmQgWGVuIHZlcmlmaWVzIGl0CmJlZm9yZSBzdGFydGluZyBpdC4KClNpZ25lZC1vZmYt
Ynk6IFJvc3MgTGFnZXJ3YWxsIDxyb3NzLmxhZ2Vyd2FsbEBjaXRyaXguY29tPgotLS0KIGdydWIt
Y29yZS9rZXJuL2VmaS9zYi5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYyBiL2dydWItY29yZS9rZXJuL2Vm
aS9zYi5jCmluZGV4IDhkM2U0MTM2MDhiYi4uZjc2MjkwZDY1ZTlmIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9lZmkvc2IuYworKysgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwpAQCAtMTcx
LDYgKzE3MSw3IEBAIHNoaW1fbG9ja192ZXJpZmllcl9pbml0IChncnViX2ZpbGVfdCBpbyBfX2F0
dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9MT0FERU5WOgog
ICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfU0FWRUVOVjoKICAgICBjYXNlIEdSVUJfRklMRV9UWVBF
X1ZFUklGWV9TSUdOQVRVUkU6CisgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9NVUxUSUJPT1RfTU9E
VUxFOgogICAgICAgKmZsYWdzID0gR1JVQl9WRVJJRllfRkxBR1NfU0tJUF9WRVJJRklDQVRJT047
CiAgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIAotLSAKMi40My4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
