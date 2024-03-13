Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B468C54791
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:08:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQC4-0000Vu-0m; Wed, 13 Mar 2024 11:07:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQC1-0000VW-Jg
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:58 -0400
Received: from mail-qv1-xf30.google.com ([2607:f8b0:4864:20::f30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBy-0005IS-QG
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:56 -0400
Received: by mail-qv1-xf30.google.com with SMTP id
 6a1803df08f44-690cbf99143so21178936d6.3
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 08:06:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710342410; x=1710947210; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=uqR8dKNf2s+DB1oba15Jm7Zlu18CJES9pn/IS/ryqIY=;
 b=brDzz+kALWuqJOrTrgCXNIjfnJGp3Cc7ddHo3lQ/KvEfLnJz0JQD34nxV8YxoSotQF
 434LwiNalAt0vzkKKHh+UrkF3eg00fDxnK+iWopvCrlsAEGww/fBzIpaYS3kgKoQyQfg
 m3P2XEc2Hc2b/VS8Y8VLvYgseoX2Z+MFpC1t4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710342410; x=1710947210;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=uqR8dKNf2s+DB1oba15Jm7Zlu18CJES9pn/IS/ryqIY=;
 b=s1HUQx7E1f+9+U1pGa2WrQJ3y632ab3vQokivbreUfTKCLPmwxNPEemeQtK8Pv6j/g
 H/U6uMj7hV9TohaKdb95lKZv9vQeEOuDrCx1UeaBqbF5KX8UOZJr2nwwTN2UEGa+yZgU
 hEhQeBAmrEyKrqUKhyTM8zubEQJtN68Y+OijfhVNmItinJ6eLEFaOak9OoHlkIsrlag7
 6CUkw75cndQPmSM4tJoisWxMZbfGaw+L/YIgxVlYTGuP4tmcBDnbjIbGjGubL1SAXxpu
 t36phfWyjtjIqsofvnYjjNlLpvbiXz5hVipIZB7UioVVaSTlnQk1hzTJ6HjuQqv4OClA
 sYSg==
X-Gm-Message-State: AOJu0Yyp1LTo6wjwwJsKRIMmIuhYbJbijjP4CaMJp7+A/NgzfftEif/h
 TqBtiWUMKsuAvtG8OJirE45/xvxTdiYn0TDCwqU5JQR6sLDpE0dHryO5S77PXYpvvrQxAQJRjvE
 PTg==
X-Google-Smtp-Source: AGHT+IHxT3dfA7sDvc0ZsxxYeT08+PpGu6wmIj3vwZ/i++W2G2MrBTw/4jrp+2lKPO2k1A6hnNmZVQ==
X-Received: by 2002:a0c:ea43:0:b0:690:df46:3949 with SMTP id
 u3-20020a0cea43000000b00690df463949mr116341qvp.35.1710342410458; 
 Wed, 13 Mar 2024 08:06:50 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 p10-20020a0ccb8a000000b0068fba49ae81sm4786811qvk.57.2024.03.13.08.06.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Mar 2024 08:06:49 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH 7/7] verifiers: Verify after decompression
Date: Wed, 13 Mar 2024 15:07:48 +0000
Message-ID: <20240313150748.791236-8-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240313150748.791236-1-ross.lagerwall@citrix.com>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f30;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qv1-xf30.google.com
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

SXQgaXMgY29udmVuaWVudCBhbmQgY29tbW9uIHRvIGhhdmUgYmluYXJpZXMgc3RvcmVkIGluIGd6
aXAgYXJjaGl2ZXMKKGUuZy4geGVuLmd6KS4gVmVyaWZpY2F0aW9uIHNob3VsZCBiZSBydW4gYWZ0
ZXIgZGVjb21wcmVzc2lvbiByYXRoZXIKdGhhbiBiZWZvcmUgc28gcmVvcmRlciB0aGUgZmlsZSBm
aWx0ZXIgbGlzdCBhcyBhcHByb3ByaWF0ZS4KClNpZ25lZC1vZmYtYnk6IFJvc3MgTGFnZXJ3YWxs
IDxyb3NzLmxhZ2Vyd2FsbEBjaXRyaXguY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9maWxlLmggfCAy
ICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvZmlsZS5oIGIvaW5jbHVkZS9ncnViL2ZpbGUuaAppbmRleCBh
NWJmM2E3OTJkNmYuLmExZWYzNTgyYmM3YiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2ZpbGUu
aAorKysgYi9pbmNsdWRlL2dydWIvZmlsZS5oCkBAIC0xODIsMTAgKzE4MiwxMCBAQCBleHRlcm4g
Z3J1Yl9kaXNrX3JlYWRfaG9va190IEVYUE9SVF9WQVIoZ3J1Yl9maWxlX3Byb2dyZXNzX2hvb2sp
OwogLyogRmlsdGVycyB3aXRoIGxvd2VyIElEIGFyZSBleGVjdXRlZCBmaXJzdC4gICovCiB0eXBl
ZGVmIGVudW0gZ3J1Yl9maWxlX2ZpbHRlcl9pZAogICB7Ci0gICAgR1JVQl9GSUxFX0ZJTFRFUl9W
RVJJRlksCiAgICAgR1JVQl9GSUxFX0ZJTFRFUl9HWklPLAogICAgIEdSVUJfRklMRV9GSUxURVJf
WFpJTywKICAgICBHUlVCX0ZJTEVfRklMVEVSX0xaT1BJTywKKyAgICBHUlVCX0ZJTEVfRklMVEVS
X1ZFUklGWSwKICAgICBHUlVCX0ZJTEVfRklMVEVSX01BWCwKICAgICBHUlVCX0ZJTEVfRklMVEVS
X0NPTVBSRVNTSU9OX0ZJUlNUID0gR1JVQl9GSUxFX0ZJTFRFUl9HWklPLAogICAgIEdSVUJfRklM
RV9GSUxURVJfQ09NUFJFU1NJT05fTEFTVCA9IEdSVUJfRklMRV9GSUxURVJfTFpPUElPLAotLSAK
Mi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
