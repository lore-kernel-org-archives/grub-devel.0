Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66509C54E64
	for <grub-devel@archiver.kernel.org>; Thu, 28 Mar 2024 15:11:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rprPG-0007jl-5B; Thu, 28 Mar 2024 11:11:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprPE-0007cw-JZ
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:11:04 -0400
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprPD-0002ZP-45
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:11:04 -0400
Received: by mail-qt1-x834.google.com with SMTP id
 d75a77b69052e-43107ccd7b9so5577641cf.3
 for <grub-devel@gnu.org>; Thu, 28 Mar 2024 08:11:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1711638661; x=1712243461; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=U2qmXAF7kH+Xo7dcYPNWV07zKXcD5akVAYdTNUPm5Ak=;
 b=Ifuf7gpBWtcnl7T2BXYMDr/AOxL0Psbx+7TheqPMQsYYYytRX3pYBRCTUldmwZtnRT
 X83tkrP9E0e6uYoiYBNtyJQCak6mai3Zd+tkvSwsZpbV8BvkhgixlPpcF9ZlhP6hSYyM
 kdyAWI9pGrMr5FtgZ9p0DkAL6upyys4REurzA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1711638661; x=1712243461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=U2qmXAF7kH+Xo7dcYPNWV07zKXcD5akVAYdTNUPm5Ak=;
 b=FW2sl8Xd6N9kA3zletD4l1sSDKNvMCeEbeqc51ivR0Yx8rpsefLZlwwWE+RYCcxCZ9
 el4ivoNN2kzbYy6LJb1hnd+wz3VdjHsD79qb9JSEtUzM1vQnoGDz5IuRpwWqMXKIAtgA
 Pr/Dun1acw6hyl9J9/ShwjP/ALSR3Ch6Lc+mSVfvO71N7itro52rV0oFwGhHdBdfEzI4
 /wv3pNv3bws80iUaJe2U9B/rjINaDp06IdPHtCVQax7hhAob8JJx0DDWoSGcT+gM2cM+
 23W6erbyidNyPeMEJ5+BKC/Zl789xit6H2rsCSmi5iu/W4lCuW8mz88mDtF4TEiedGSc
 p/aA==
X-Gm-Message-State: AOJu0YwiY5l7+MIINM9riVhTuiBEZ5RB2XduXADfeTtCBRC1j4da30kO
 RefoXwTSpAkwVXNZLdLauC+hvbm5xDFCtzmEhy09Kym6jxmQBNqslTvQTZ1H63puxqB3UDeFSzo
 JIg==
X-Google-Smtp-Source: AGHT+IHRgh7LeGuGdwNldABcb1tIrGf4GrwtRM68IhGmhRZqpwgzTkw0Gpe38tSy6CDtLxe8+DQwvA==
X-Received: by 2002:ac8:5c8c:0:b0:430:e2cb:9a54 with SMTP id
 r12-20020ac85c8c000000b00430e2cb9a54mr3266954qta.12.1711638661506; 
 Thu, 28 Mar 2024 08:11:01 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 cr7-20020a05622a428700b004313f54aaa9sm696300qtb.5.2024.03.28.08.11.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Mar 2024 08:11:00 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2 3/3] efi: Allow loading multiboot modules without
 verification
Date: Thu, 28 Mar 2024 15:13:02 +0000
Message-ID: <20240328151302.1451158-4-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240328151302.1451158-1-ross.lagerwall@citrix.com>
References: <20240328151302.1451158-1-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::834;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qt1-x834.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.08,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
 Daniel Kiper <daniel.kiper@oracle.com>, Daniel Kiper <dkiper@net-space.pl>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@citrix.com>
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
