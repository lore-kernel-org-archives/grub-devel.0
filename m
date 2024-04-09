Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52417C67861
	for <grub-devel@archiver.kernel.org>; Tue,  9 Apr 2024 08:32:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ru6st-0007Vd-Lj; Tue, 09 Apr 2024 04:31:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6ss-0007VS-HU
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:14 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6sq-00038R-K3
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:14 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2d8a24f8a3cso7821161fa.1
 for <grub-devel@gnu.org>; Tue, 09 Apr 2024 01:31:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712651471; x=1713256271; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=NjReYJRGsGmEL7wJHLoOYGRVpYewUyRaphrrrONv6bUqcWQRnsJfQjD1pkiNx5nXpV
 qL7CbcypoM29Sp4Ul6J4CUfW+rzeu2q8hCvmFBpU6ccASBQacyqm2OOS85nFyEbeKk4x
 2jy+fTfP4qiNcs1dbAjHvVRcMWXNWGTAXcH+c5STuSXHm3eedlNG3bJmLcqOL8x4DYKX
 WMArHWz4IYM5D/+FVQy3Pr/mFqPF8LTujKlGBSNHP4cr7vnrUSQMo/21Q6itT7WiqhfP
 rVcvWjVkYOcCcmggTsRXze01/rYxuwt5PnOAhXuqLfgMysxPbxpCaUXDDcbbs5J91gNE
 5zRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712651471; x=1713256271;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=IZu8RCOc7fcnSdHlkXdhY5PdYcYTbNOT3rHKxRk/gnsOgOe3zKZN97634QvH1VPU6Y
 OW0GHVkGS3KHWur3Bwn409OiEuCqvG3yzzWcJZaMVxTjlQiFiAexx3rrvcqpyeQejNc0
 pklwVa8r6oAVeOSWuHcr/JAOx8M8KljvRI9tTP7Krq4RABqKcjIU+R4pPO8+Cir9q6Lk
 SXpBGRJeNPSM3qNA0Y3dB3YYBB8kFiuDhfwiPVWVN2njUy2Lhno9M1faRwoNq9Vr1N2F
 S0AQQsoGP4dSpzNtNKnl/ux04FfHOW3QaAOi1Bl9huTg0s4EP12iRp1Y/rpoI97LB27+
 MFWQ==
X-Gm-Message-State: AOJu0Ywxf8XIM4W8x8pfYqgpZ4QBoeffpHFk2V1WxSvE1zDkhBeAcqQI
 bRDvTA+IdhE52XPpPzx7LHvqoVRHVKF7tmvj0owkNEqPjkr3ZtZL0Gc9z4w6dhZgrp+nJEA2ej2
 u
X-Google-Smtp-Source: AGHT+IFNoCR+2TQXAibLejM3bOL814pGwnG/Xhyu4ikgLe/X8CNdyp+AjR+MUEequDxC4Fc3WXq7Gg==
X-Received: by 2002:a2e:918e:0:b0:2d8:4982:b52e with SMTP id
 f14-20020a2e918e000000b002d84982b52emr6421249ljg.22.1712651470816; 
 Tue, 09 Apr 2024 01:31:10 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 v3-20020a17090ac90300b002a564dec66dsm1133051pjt.39.2024.04.09.01.31.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Apr 2024 01:31:10 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v10 05/20] libtasn1: fix the potential buffer overrun
Date: Tue,  9 Apr 2024 16:30:37 +0800
Message-Id: <20240409083052.27390-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240409083052.27390-1-glin@suse.com>
References: <20240409083052.27390-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::229;
 envelope-from=glin@suse.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9y
bSBtYXkgZW5kIHVwCndpdGggYSAnaycgdmFsdWUgd2l0aCAnQVNOMV9NQVhfVEFHX1NJWkUnIGFu
ZCBjYXVzZSB0aGUgYnVmZmVyIG92ZXJydW4KaW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlz
IGNvbW1pdCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCmF2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCgpUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20g
dGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KCmxpYnRhc24xIGlzc3VlOiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9jb2Rpbmcu
YyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jIGIvZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS9saWIvY29kaW5nLmMKaW5kZXggNWQwM2JjYTlkLi4wNDU4ODI5YTUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCisrKyBiL2dy
dWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCkBAIC0xNDMsNyArMTQzLDcgQEAgX2Fz
bjFfdGFnX2RlciAodW5zaWduZWQgY2hhciBjbGFzcywgdW5zaWduZWQgaW50IHRhZ192YWx1ZSwK
IAkgIHRlbXBbaysrXSA9IHRhZ192YWx1ZSAmIDB4N0Y7CiAJICB0YWdfdmFsdWUgPj49IDc7CiAK
LQkgIGlmIChrID4gQVNOMV9NQVhfVEFHX1NJWkUgLSAxKQorCSAgaWYgKGsgPj0gQVNOMV9NQVhf
VEFHX1NJWkUgLSAxKQogCSAgICBicmVhazsJCS8qIHdpbGwgbm90IGVuY29kZSBsYXJnZXIgdGFn
cyAqLwogCX0KICAgICAgICphbnNfbGVuID0gayArIDE7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
