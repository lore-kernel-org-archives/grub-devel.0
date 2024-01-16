Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B436C4706C
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 09:22:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPfdx-0005Sp-08; Tue, 16 Jan 2024 04:22:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfdv-0005SB-8T
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:59 -0500
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfdr-0007LB-Dx
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:58 -0500
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2cd81b09e83so62801401fa.2
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 01:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705396913; x=1706001713; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=FgTzsh8K9BZDp5j5yPKV7Y5AVk95Cc5HTTEBNVioy7c=;
 b=TuUet5WXJu6QOuTmLMNYFnMl0P2VM33R472dbSjO8T/tE/+JMdW0ikeJf4OTJh3Tu1
 10i4M26v4QpXJSNYyomADPqYfn7YG2Nw56Am8s4Z+TutU6EdZja1XJsPfMr1LzLipRZ3
 KLFhhyIfyGxY2UOKJRav51izW6SD2gGXcC13MxoNEKSIdpD77w5p3s53snow1tOpx3pC
 YF9bPHLvC/fPseYuE4155Y7SszNZoYOgOVarHi2LQYp9XalQwtGJylTriD4MBH9EDK1n
 xAb+PnY9A9KeNpU3VMP+IcxdiurELEdx9cIETWPJQVozfO8av58RfUsC6HH/D4VPTl1h
 VJZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705396913; x=1706001713;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=FgTzsh8K9BZDp5j5yPKV7Y5AVk95Cc5HTTEBNVioy7c=;
 b=wxkbxj0Iq0Yi1/QKzYsbiMa7DJ+DoY47yEzfC7vHrSkOYqs491958Z5GOxZzDKOz5R
 x7GdP8lUH15ytLJm/S0SvHeBU5/gww3T7Zuv92Cvc8TkqsO5jNldSRPWubA3ZR6tUGKa
 aOHHtLLH9eCxWED/5bWAttMBTblAo4dhRRxmUErTv99+miKDGg6ucfMtbv82s+jex/Lg
 YGgTF5I8SMR6Ezi7Wp3li7h8dcVvXoVv85p89WScaRqXM/NwNscZ8HDCg+xIb6H8uBrn
 o9YDZBHXLfqtnJHQ3SU2c174PxexYexHhlOte2eAKqfluk9S2aGag+iCtmSIuzWEjZ5A
 R7qQ==
X-Gm-Message-State: AOJu0YxtO3ZSsA5Cgxzivo69yX3QajX36qG3LLaz9WeiBsYvAlP1qwyn
 9bltGobLDJMlwKVhaCKF323oXTH0tTTLHwFbyFBwVaTrk94=
X-Google-Smtp-Source: AGHT+IF+2893APlnYFyLZLmVEJFUCBCG/S7cYKMfQ25PmZWfjvhc4ujioAVJTB9Buos/1oJbgU9+LA==
X-Received: by 2002:a2e:b1c7:0:b0:2cc:5546:1ee0 with SMTP id
 e7-20020a2eb1c7000000b002cc55461ee0mr1313887lja.133.1705396913674; 
 Tue, 16 Jan 2024 01:21:53 -0800 (PST)
Received: from localhost (111-240-149-174.dynamic-ip.hinet.net.
 [111.240.149.174]) by smtp.gmail.com with ESMTPSA id
 pt6-20020a17090b3d0600b0028e60ceb419sm2735231pjb.1.2024.01.16.01.21.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jan 2024 01:21:53 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v8 17/22] protectors: Implement NV index
Date: Tue, 16 Jan 2024 17:20:55 +0800
Message-Id: <20240116092100.1221-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240116092100.1221-1-glin@suse.com>
References: <20240116092100.1221-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22e;
 envelope-from=glin@suse.com; helo=mail-lj1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIHJzYSAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9t
b2R1bGUuYyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90
cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggMGNiZmQwNmU4Li4w
MGI0MDFiZDUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCkBAIC04MzQsMTIgKzgzNCwyNyBAQCBzdGF0aWMgZ3J1Yl9lcnJf
dAogZ3J1Yl90cG0yX3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9jb250ZXh0ICpjdHgsCiAJCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3Np
emVfdCAqa2V5X3NpemUpCiB7Ci0gICh2b2lkKWN0eDsKLSAgKHZvaWQpa2V5OwotICAodm9pZClr
ZXlfc2l6ZTsKKyAgVFBNX0hBTkRMRSBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKKyAgdHBtMmtl
eV9wb2xpY3lfdCBwb2xpY3lfc2VxID0gTlVMTDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgLyog
Q3JlYXRlIGEgYmFzaWMgcG9saWN5IHNlcXVlbmNlIGJhc2VkIG9uIHRoZSBnaXZlbiBQQ1Igc2Vs
ZWN0aW9uICovCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3Jfc2ltcGxlX3BvbGljeV9zZXEg
KGN0eCwgJnBvbGljeV9zZXEpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgZ290
byBleGl0OworCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3JfdW5zZWFsIChwb2xpY3lfc2Vx
LCBzZWFsZWRfaGFuZGxlLCBrZXksIGtleV9zaXplKTsKKworICAvKiBQb3AgZXJyb3IgbWVzc2Fn
ZXMgb24gc3VjY2VzcyAqLworICBpZiAoZXJyID09IEdSVUJfRVJSX05PTkUpCisgICAgd2hpbGUg
KGdydWJfZXJyb3JfcG9wICgpKTsKKworZXhpdDoKKyAgVFBNMl9GbHVzaENvbnRleHQgKHNlYWxl
ZF9oYW5kbGUpOwogCi0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9OT1RfSU1QTEVNRU5U
RURfWUVULAotCQkgICAgIE5fKCJOViBJbmRleCBtb2RlIGlzIG5vdCBpbXBsZW1lbnRlZCB5ZXQi
KSk7CisgIGdydWJfdHBtMmtleV9mcmVlX3BvbGljeV9zZXEgKHBvbGljeV9zZXEpOworCisgIHJl
dHVybiBlcnI7CiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
