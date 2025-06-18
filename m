Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02E41C71136
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 01:59:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRi4f-0006vr-1R; Tue, 17 Jun 2025 21:58:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uRi4b-0006uE-Ez
 for grub-devel@gnu.org; Tue, 17 Jun 2025 21:58:45 -0400
Received: from mail-il1-x129.google.com ([2607:f8b0:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uRi4a-0006Il-33
 for grub-devel@gnu.org; Tue, 17 Jun 2025 21:58:45 -0400
Received: by mail-il1-x129.google.com with SMTP id
 e9e14a558f8ab-3ddda8e419bso1190545ab.0
 for <grub-devel@gnu.org>; Tue, 17 Jun 2025 18:58:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750211922; x=1750816722; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ALqLQ17xIY/ZAbH1TPZLzN6Cox9PIEt6wFbeUbUaYoA=;
 b=NEL3b3zGOOZjdPt6ahoFlnResTmNelJT3crlxzTqe0yvZ4o/6KmvwRtAyzlLwlu06o
 FcbECceJpjlcEGKLMylSTnwvAQwJhdQ4xvgldxm3Sg27vwknGBVfXQFqDZrNwtgpluYY
 guXgBFys0pbV6XL7jUfPYi7V1NNsR8217OlRkoaEYkndJobercv2VNyo6f9IhXaUEFyj
 rlX3IoUpnodlvGkSXfCAP3fS5bTHCU1SM6EKDxBMWPBsg8lCW1/hTjawGoJmkaP8tiNa
 NltzhDMd8X1RFRAZ825OhskKnIhHbnup/MLSrNRDllY4oRv12URnAFmlTZ3PR5ai9cW6
 ShVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750211922; x=1750816722;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ALqLQ17xIY/ZAbH1TPZLzN6Cox9PIEt6wFbeUbUaYoA=;
 b=wbr0PXtZ7BvRgcG6GMtBcXhdIzZn7u/c00odtU17gDLVU78zDdYOIDLeoWNmmRnFds
 0YYim9fixkeuZTL7hfGcY6PsS9cwYEN4UbXFGiijwMpuu0ti+jbXhXaYJuK6lO2aUtmQ
 smE4B5cqU8GzFjrzGe2YKF25HGoiWtlAwVRa1Bvukcxk8xNfp4kYUrKDRJ7qvmFzdAGI
 v7S1XRG+oYJXC1cFUEOt8PNwyGmOsQAnlMrxMWgseebt4xCxIQoGu7IErS5aGSpcMRhC
 MxTTvSn+6yQ5UvAufHkZYCVZ00JQ6/lvsNKItg6F2YH5JgcjmpfYK3VFuyWZtATQoeJw
 zW1A==
X-Gm-Message-State: AOJu0YyBrBeU6FBuoies6fWr/2FqfoKRNRx0Aqyi4P4OnyPNh42fXkjJ
 nocuV2YKHhh4UHlgi8SLOOlWcjwaM1ESd2P+AyC8LJNvVHpWZMH8OrFpTezw9S7c
X-Gm-Gg: ASbGncvV2RDv0YkpOWqg4q/em76vOXUiTloUGeyXnLyuClClvNU/Bntq6REq3m76xD1
 8rPdFEL1VGhaNpl+VN0vmurUWuCtZwyyeYVeIiLHPBlNm7Eftx56DlnY05vFAmVKRtRHSMe/eZT
 AICAc5ULePFb+QecPSgyvNBuuY2WVHIU/t20pccj3F4E7781Jj6emB+cbSnMFXYFPapeAGFUy/u
 2S3Fpr3QVBgzvdWe/v4Ciz/9WisXUUscBPm3bQXbMR5xXFKDEt2pp0mLW80i2qPkKu2P5upVRbt
 njxRE/VejvVhZ9kfDtrdhKH6kAAj2rxfu5eLHHBn72yBo2qEIfea0LotRUW58snLTpOj3ZIMC3B
 kbNBkKvWx8dDIAYYAb8q/SgQdH83A11jhHsnc9zGRpyDtMNtdYAl2eAPKRVwRxQ==
X-Google-Smtp-Source: AGHT+IFEWqccsauAXlrmA/t12/IqcDZumaDGzNevUvua/FQvcLUpjY2z1iHBrINf36tEtq/uk3Ui3A==
X-Received: by 2002:a05:6e02:2192:b0:3dc:9b89:6a3b with SMTP id
 e9e14a558f8ab-3de2b40d0cfmr8151755ab.8.1750211922426; 
 Tue, 17 Jun 2025 18:58:42 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-50149b9da4bsm2464395173.34.2025.06.17.18.58.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Jun 2025 18:58:41 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, rudi@heitbaum.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 2/2] util/grub-protect: Correct uninit 'err' Variable
Date: Tue, 17 Jun 2025 20:58:26 -0500
Message-Id: <20250618015826.270234-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250618015826.270234-1-adhamilt@gmail.com>
References: <20250618015826.270234-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::129;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x129.google.com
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

SW4gZnVuY3Rpb24gcHJvdGVjdF90cG0yX2V4cG9ydF90cG0ya2V5LCB0aGUgJ2VycicgdmFyaWFi
bGUKaXMgdW5pbml0aWFsaXplZCBpbiB0aGUgbm9ybWFsIChlcnJvciBmcmVlKSBwYXRoLCBzbyBl
bnN1cmUgdGhpcwpkZWZhdWx0cyB0byBHUlVCX0VSUl9OT05FLgoKVGhpcyBjYXVzZXMgdGhlIEdS
VUIgYnVpbGQgdG8gZmFpbCB3aXRoIGNsYW5nIChvYnNlcnZlZCB3aXRoCmNsYW5nLTE0KS4KCkZp
eGVzOiA1OTM0YmY1MWMgKHV0aWwvZ3J1Yi1wcm90ZWN0OiBTdXBwb3J0IE5WIGluZGV4IG1vZGUp
CgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0t
CiB1dGlsL2dydWItcHJvdGVjdC5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLXByb3RlY3QuYyBiL3V0
aWwvZ3J1Yi1wcm90ZWN0LmMKaW5kZXggZDUzYzI1NzJkLi44NjhlYjc2YjkgMTAwNjQ0Ci0tLSBh
L3V0aWwvZ3J1Yi1wcm90ZWN0LmMKKysrIGIvdXRpbC9ncnViLXByb3RlY3QuYwpAQCAtNzAzLDcg
KzcwMyw3IEBAIHByb3RlY3RfdHBtMl9leHBvcnRfdHBtMmtleSAoY29uc3QgcHJvdGVjdF9hcmdz
X3QgKmFyZ3MsIHRwbTJfc2VhbGVkX2tleV90ICpzZWFsCiAgIHN0cnVjdCBncnViX3RwbTJfYnVm
ZmVyIHByaXZfYnVmOwogICBpbnQgaTsKICAgaW50IHJldDsKLSAgZ3J1Yl9lcnJfdCBlcnI7Cisg
IGdydWJfZXJyX3QgZXJyID0gR1JVQl9FUlJfTk9ORTsKIAogICBpZiAoZGVyX2J1ZiA9PSBOVUxM
KQogICAgIHJldHVybiBHUlVCX0VSUl9CQURfQVJHVU1FTlQ7Ci0tIAoyLjM5LjUKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
