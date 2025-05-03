Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7E46C369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:12:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7yH-0006Kq-Jc; Sat, 03 May 2025 04:11:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7yC-0006Jb-7X
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:37 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7y9-0001Mo-Rc
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:35 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-549967c72bcso3147236e87.3
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259892; x=1746864692; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CrCLn5v+h8aCZ+/U+sxyveWjO9Cj8us7YS8+i81ObI4=;
 b=LPMvZGalQU52w/dZAwWavXgctgb2pNkDbgkhaV3YtNPj+xu405Q0NZZgbYSSFn4ylP
 AxXtdP2nM/E63Ik+g7sg5vOJ2JD/m9t3BBPDQ4oKgLmCrH9MZ1RlmetkadqZuzzKbKS1
 goqbv50maFXfv/LpsJ2S1zHWavOUDoKDdmbwmTaZt3dCLkaY8vs9C5Qy5PfUI1hSr6pL
 oOhyMt3nSl0hEMHUbVRE0+c8VMQ9axNDnYJd6MHf3EwpelDnWgtqTtGbtf8/E0aMRKTi
 8oEo04o0uNUgXA2dRAl9pxhFBMqV66FEDx8dtlOYAr/c8dSRvKFPeE91lmJ9k4MqxayY
 2BPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259892; x=1746864692;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CrCLn5v+h8aCZ+/U+sxyveWjO9Cj8us7YS8+i81ObI4=;
 b=HycOdjpLvfvp0vgj4xvWqWHrTAMFaHPlmgYx7FhGgBRKGOBAcxWo8Mk0JtmQDgA8Br
 t3wl+ku38B5TpNABdrCnglKBqoIm7P/FlyERQHsZHGK1WRpHDuJ2z9DibJwW8EIddthq
 fwM7Ya8l0EbQcClwgItJNw3LcZmPpecz+n8j7yylQWxtYaMtxnuB4Tf/Ww2+TKh+Qcu0
 YR1+AqJe3T/aQR37XF913sbxXU2/SEereRVCSu2bjPoxRxjVUjZchfwFSfpMFFi30lem
 IN7w3XtjhyegY5S/FJVij2i+nbP98TmRPp20ZLF9FypOayoF4klfbiUIZS5/U3f8DUmr
 ZsGg==
X-Gm-Message-State: AOJu0YxCVk2WAlMIWNptlDlJrG/5AHQCT5cIFsEm/2/L/MtqTkjU3wQu
 o1SbXQ6TJzJ8dIWqa9yMSSST+SJa1PWzNrPVnOFiY9jZljTWDvORz1p/zQ==
X-Gm-Gg: ASbGncskGTaUh+HsRe8EvNGkGCBoJr48ZZEslk+XGPFjuTKvoPJeJi/NwcUFJyPMVt7
 ECqb3uvLSzaQvl9Li2jDmXZ/Q68iFZshyeRx4O8m6lcTa/6XefCMSffPZvsqU4wV/nuHlVoG0vc
 vKqPOTdBIq/LBQbfKoJQd75+/ycQw4S9XlsH+E9X0YbubJSlRXotgSt7NKdHgtz7/VlHFGeLs0V
 nxyvx2gbhRkpP8+AtyV0hhetqC2ZnJ2ANm5NHlYjEF5dTIRyPAJndl2rBTCh7O/P+p56SKMV/iN
 8ezQYDrFbnxsbkc9PcJjJMIrHb992hoMjw==
X-Google-Smtp-Source: AGHT+IFLO34aA6qLGuFXa7IycQGyNRRBaXnJxaDbbl1qzaxSzNM+x8rQa/KO0OV/va28vIkS5XvHTw==
X-Received: by 2002:a05:6512:3d05:b0:549:792a:a382 with SMTP id
 2adb3069b0e04-54f9efd96d5mr123863e87.32.1746259891416; 
 Sat, 03 May 2025 01:11:31 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94c8d4bsm698684e87.89.2025.05.03.01.11.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:31 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 6/9] Strip extra sections generated on cygwin when creating
 binary images
Date: Sat,  3 May 2025 08:06:54 +0000
Message-ID: <20250503081104.13555-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12b.google.com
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
LQogZ2VudHBsLnB5IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ2VudHBsLnB5IGIvZ2VudHBsLnB5CmluZGV4IGQ4YzY5
NjVkOC4uZjIwNzk3MjI4IDEwMDY0NAotLS0gYS9nZW50cGwucHkKKysrIGIvZ2VudHBsLnB5CkBA
IC03NzUsNyArNzc1LDcgQEAgZGVmIGltYWdlKGRlZm4sIHBsYXRmb3JtKToKIGlmIHRlc3QgeCQo
VEFSR0VUX0FQUExFX0xJTktFUikgPSB4MTsgdGhlbiBcCiAgICQoTUFDSE8ySU1HKSAkPCAkQDsg
XAogZWxzZSBcCi0gICQoVEFSR0VUX09CSkNPUFkpICQoIiIiICsgY25hbWUoZGVmbikgKyAiIiJf
T0JKQ09QWUZMQUdTKSAtLXN0cmlwLXVubmVlZGVkIC1SIC5ub3RlIC1SIC5jb21tZW50IC1SIC5u
b3RlLmdudS5idWlsZC1pZCAtUiAuTUlQUy5hYmlmbGFncyAtUiAucmVnaW5mbyAtUiAucmVsLmR5
biAtUiAubm90ZS5nbnUuZ29sZC12ZXJzaW9uIC1SIC5ub3RlLmdudS5wcm9wZXJ0eSAtUiAuQVJN
LmV4aWR4IC1SIC5pbnRlcnAgJDwgJEA7IFwKKyAgJChUQVJHRVRfT0JKQ09QWSkgJCgiIiIgKyBj
bmFtZShkZWZuKSArICIiIl9PQkpDT1BZRkxBR1MpIC0tc3RyaXAtdW5uZWVkZWQgLVIgLm5vdGUg
LVIgLmNvbW1lbnQgLVIgLm5vdGUuZ251LmJ1aWxkLWlkIC1SIC5NSVBTLmFiaWZsYWdzIC1SIC5y
ZWdpbmZvIC1SIC5yZWwuZHluIC1SIC5ub3RlLmdudS5nb2xkLXZlcnNpb24gLVIgLm5vdGUuZ251
LnByb3BlcnR5IC1SIC5BUk0uZXhpZHggLVIgLmludGVycCAtUiAucmVsb2MgLVIgLmJ1aWxkaWQg
JDwgJEA7IFwKIGZpCiAiIiIpCiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
