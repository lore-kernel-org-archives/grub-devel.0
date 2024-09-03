Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15263CD342E
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 08:01:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slOTR-00078M-IB; Tue, 03 Sep 2024 04:01:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOTB-0006yi-H1
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:00:59 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOT6-0004WD-NE
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:00:54 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-a86abbd68ffso821141766b.0
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 01:00:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1725350450; x=1725955250; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5StTP4QM0oUu65XitGExcFFtLundycVO4UowQmszsC4=;
 b=F9MkjGSS+l2qF1hWxiZYwkwXnUqffonmxsDyijQy13rIAq2RNCGgU3MlLNUVze6JVN
 kpWLQWMbzyEg8F3JWuK8UwsgvVF4XTzEL/OtJMAnYCGIkPSH2gSrM4djB0FCaJLxq8bY
 GOCSx1srf6IgaUhvl7yC5bqtU0T/nEeIDU01s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725350450; x=1725955250;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5StTP4QM0oUu65XitGExcFFtLundycVO4UowQmszsC4=;
 b=OQ/phnVXd19j6keK+j+h8/Lc22n32FowjVZjNBjoML7g46rqUMN3UvY/QJTdpgfnW5
 POBG1NIB0K2HL1ToCan6GoufrxHg4dERCQ7+RLCw1bMufNcSJlWbNZTUC/SsrCxFPZ2C
 jvxO1hAZwzYXrhYFWcdWO0tWl4RG04jmzX/vpFzlsTiDsUgH0AHl0dOykrvvxPaRkzFN
 ZOPuz+4aHAefzBk4VhOgmL7ug+kXobicaZQBI/6kHHxAw2/QIs10ut/uHmtm3kdAMtP6
 NbKQfhNa0gsDcxw9O8M7xPeJI+9dXSsZiLaR4bu3UuAiBrouZiKd+SSKTDc5sqWCl7WN
 eMUQ==
X-Gm-Message-State: AOJu0Yzs7JqwT0L0Vvp8WApEGXeGbTeCfFo+BqGog14ouqGZr3Knf7Lu
 Q0B4N1Q6w76guXO0xD7TsBpkONg/Jihd1TF8IJ1fo6AGfgWD2Zi3h8tjWUeRPmGLc2PD0nawIQ3
 P
X-Google-Smtp-Source: AGHT+IF/sXSo79QwK+xBqytl3SOcluzJpzWkGndw5q9cbv+8OVNyriU7TG8XY+i1QUVLUCoqexRMLA==
X-Received: by 2002:a17:906:d265:b0:a86:91a5:4d09 with SMTP id
 a640c23a62f3a-a89a2927b2fmr1340607966b.26.1725350450371; 
 Tue, 03 Sep 2024 01:00:50 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a89891d80fcsm650902966b.181.2024.09.03.01.00.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 01:00:49 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] relocator: Fix comment in code
Date: Tue,  3 Sep 2024 09:00:29 +0100
Message-ID: <20240903080033.2047077-3-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
References: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x631.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGluc3RydWN0aW9uIHVzZXMgYSA2NCBiaXQgaW1tZWRpYXRlLgoKU2lnbmVkLW9mZi1ieTog
RnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgotLS0KIGdydWItY29y
ZS9saWIveDg2XzY0L3JlbG9jYXRvcl9hc20uUyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIveDg2
XzY0L3JlbG9jYXRvcl9hc20uUyBiL2dydWItY29yZS9saWIveDg2XzY0L3JlbG9jYXRvcl9hc20u
UwppbmRleCAyYWI2ZDhjYjcuLmZkOWIyYjQ0ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi94
ODZfNjQvcmVsb2NhdG9yX2FzbS5TCisrKyBiL2dydWItY29yZS9saWIveDg2XzY0L3JlbG9jYXRv
cl9hc20uUwpAQCAtMjIsNyArMjIsNyBAQAogCS5wMmFsaWduCTIKIAogVkFSSUFCTEUoZ3J1Yl9y
ZWxvY2F0b3JfYmFja3dhcmRfc3RhcnQpCi0JLyogbW92IGltbTMyLCAlcmF4ICovCisJLyogbW92
IGltbTY0LCAlcmF4ICovCiAJLmJ5dGUJMHg0OAogCS5ieXRlCTB4YjgKIFZBUklBQkxFKGdydWJf
cmVsb2NhdG9yX2JhY2t3YXJkX2Rlc3QpCi0tIAoyLjQ2LjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
