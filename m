Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 229BDC369A8
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 22:03:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2zyk-0002gv-B3; Thu, 10 Apr 2025 18:02:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyU-0002d2-HL
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:20 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyS-00046g-Su
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:18 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-43ed8d32a95so11984395e9.3
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 15:02:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744322534; x=1744927334; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zN7MCjRXKIh2JDhN8+Oz4zr7qnOZVP0mpwlOmBFnBbA=;
 b=eAlSaTokXONjFaNm8W5oJ6XHY63RAe6XJdRNUbIhN0H3E3ESD+FOaV7uFmVG6AfXfp
 9Hkql8E1frFdCZm/NgW86DsM7GoKylIY04zrQVYkTeMFLQ7cSvVUYJJLP95NdtRibqnB
 drcueDAei3mYbNX5uycaG6hLYZVik0f1V+cMMlLDk7M8i5ZA1ehE7yL8g34lsW47GIa5
 7x8OEoxjK78tt+d9w8U/aYw5jr+mJ3usc35tT1iOFntqUldnPOpcy0QtK/GD8Ty1guvj
 7INyUl1tgY2uOsoJqn9r8LzVxOHx5cLtUSiBqEHQDWLLtMP+2ajtBDle1tWi1YSZcp1H
 BSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744322534; x=1744927334;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zN7MCjRXKIh2JDhN8+Oz4zr7qnOZVP0mpwlOmBFnBbA=;
 b=VZ+Zq/fs6xkccqMM7RZ7nnoCCV2VPe8vkdi/wbWuY/DL3JOyTe2krfV7XXWzMtecaF
 RoeHAjs/fj8Kac41YzeFEOGGBmvEsdujLdqwhsUj9nQOdJ0Pnu04sRPa/jlE1jFXpM/P
 lBX6GqXeRRrMMiJbzNMyXxBBilL90lb1GO5cCiNYOdTKJY9EMEEcAR5ZhSgne00WOJv9
 pqtkgoD5un3JPxVMN//iiA0PWX0QYkZNgbeuJi2bfJg0i9egHrROjePWIELVohlcOQ0r
 gIRZ3xKA3SxRb+7LJ6wSuHyTTzE/ol8Nj7BAzLULoLsq3sPzIMAIHtx4T0ZnFcHQP6mr
 dJJw==
X-Gm-Message-State: AOJu0YyiVYqlE15Mdwk+wEjsqqMfjt6WhWpBqqOyuGXx0TGBGaIJ7TnS
 jZMc9hFMp4RQp4f29p4vb7CtFN8Hp7POdr9ir38T70BI+dqMk77kRwiAW4Id
X-Gm-Gg: ASbGncvgIOC6dyeYZSQ1ew7cOkMo68omJ+tVqAMY3Sq7CQ6R/DIaTw7A9VFp8BJuvge
 g9wfMiSXpSUQRxWB0fNi3UYmL0sqvSvR3tgwUbJxpciDXp/e4/63OIi4AI/kRRy/3f7rEvqCsLF
 B5XWl/ySwOkjX7q97bexiFQSkvYKGSPC14gstXryIEE1WwAC6kfk78LPj5iHii6ZenzNl916yCI
 NlaBrPMLU9+fJg6vzzGB41MCYq0Nf1Vod9jh5b0sC+7hH1zSu4cuFFs9IUuFLSMoBPKr9+AHB+q
 9UzGt6+JUAqY/t9eIxCM1byjwA/yl+s=
X-Google-Smtp-Source: AGHT+IFbsktiYY0opzL1/9gK3eK2SlZDTFIzcQ/h5y9LPbS8t+6O9xBhrF4ZdQuyyIL08Fn0Q5XjUQ==
X-Received: by 2002:a05:600c:502a:b0:43c:e6d1:efe7 with SMTP id
 5b1f17b1804b1-43f3a9a70famr1453735e9.26.1744322534423; 
 Thu, 10 Apr 2025 15:02:14 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43f207c90a9sm67000385e9.36.2025.04.10.15.02.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Apr 2025 15:02:14 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 13/14] import_gcry: Make compatible with python 3.4
Date: Thu, 10 Apr 2025 22:00:21 +0000
Message-ID: <20250410220138.3983879-14-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250410220138.3983879-1-phcoder@gmail.com>
References: <20250410220138.3983879-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32a.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogdXRpbC9pbXBvcnRfZ2NyeS5weSB8IDEwICsrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9pbXBvcnRf
Z2NyeS5weSBiL3V0aWwvaW1wb3J0X2djcnkucHkKaW5kZXggYjZkZGRlOWNkLi4zOTZjZTBmNjgg
MTAwNjQ0Ci0tLSBhL3V0aWwvaW1wb3J0X2djcnkucHkKKysrIGIvdXRpbC9pbXBvcnRfZ2NyeS5w
eQpAQCAtMjQ5LDE1ICsyNDksMTUgQEAgZm9yIGNpcGhlcl9maWxlIGluIGNpcGhlcl9maWxlczoK
ICAgICAgICAgICAgICAgICBpZiBub3QgcmUuc2VhcmNoICgiICp9OyIsIGxpbmUpIGlzIE5vbmU6
CiAgICAgICAgICAgICAgICAgICAgIGVzY2FwZW5sID0gIiBcXCIgaWYgaXNtZGRlZmluZSBlbHNl
ICIiCiAgICAgICAgICAgICAgICAgICAgIGlmIG5vdCBpc2NvbW1hOgotICAgICAgICAgICAgICAg
ICAgICAgICAgZncud3JpdGUgKGYiICAgICx7ZXNjYXBlbmx9XG4iKQotICAgICAgICAgICAgICAg
ICAgICBmdy53cml0ZSAoZiIgICAgR1JVQl9VVElMX01PRE5BTUUoXCIlc1wiKXtlc2NhcGVubH1c
biIgJSBtb2RuYW1lKTsKKyAgICAgICAgICAgICAgICAgICAgICAgIGZ3LndyaXRlICgiICAgICwl
c1xuIiAlIGVzY2FwZW5sKQorICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoIiAgICBHUlVC
X1VUSUxfTU9ETkFNRShcIiVzXCIpJXNcbiIgJSAobW9kbmFtZSwgZXNjYXBlbmwpKQogICAgICAg
ICAgICAgICAgICAgICBpZiBpc21kOgogICAgICAgICAgICAgICAgICAgICAgICAgaWYgbm90ICht
ZG5hbWUgaW4gbWRibG9ja3NpemVzKToKICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwcmlu
dCAoIkVSUk9SOiBVbmtub3duIGRpZ2VzdCBibG9ja3NpemU6ICVzXG4iCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICUgbWRuYW1lKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGV4aXQgKDEpCi0gICAgICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoZiIgICAgLmJs
b2Nrc2l6ZSA9ICVze2VzY2FwZW5sfVxuIgotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICUgbWRibG9ja3NpemVzIFttZG5hbWVdKQorICAgICAgICAgICAgICAgICAgICAgICAgZncu
d3JpdGUgKCIgICAgLmJsb2Nrc2l6ZSA9ICVzJXNcbiIKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAlIChtZGJsb2Nrc2l6ZXMgW21kbmFtZV0sIGVzY2FwZW5sKSkKICAgICAgICAg
ICAgICAgICAgICAgaXNtZCA9IEZhbHNlCiAgICAgICAgICAgICAgICAgICAgIGlzbWRkZWZpbmUg
PSBGYWxzZQogICAgICAgICAgICAgICAgICAgICBtZGFyZyA9IDAKQEAgLTM2MSw3ICszNjEsNyBA
QCBmb3IgY2lwaGVyX2ZpbGUgaW4gY2lwaGVyX2ZpbGVzOgogICAgICAgICAgICAgaWYgaXNjIGFu
ZCBub3QgbSBpcyBOb25lOgogICAgICAgICAgICAgICAgIGJzID0gbS5ncm91cHMoKVswXQogICAg
ICAgICAgICAgICAgIGJpdHMgPSBtLmdyb3VwcygpWzJdCi0gICAgICAgICAgICAgICAgbWRuYW1l
ID0gZiJfZ2NyeV9kaWdlc3Rfc3BlY19ibGFrZTJ7YnN9X3tiaXRzfSIKKyAgICAgICAgICAgICAg
ICBtZG5hbWUgPSAiX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyJXNfJXMiICUgKGJzLCBiaXRzKQog
ICAgICAgICAgICAgICAgIG1kbmFtZXMuYXBwZW5kIChtZG5hbWUpCiAKICAgICAgICAgICAgIG0g
PSByZS5tYXRjaCAoIihjb25zdCApP2djcnlfbWRfc3BlY190IiwgbGluZSkKLS0gCjIuNDkuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
