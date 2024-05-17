Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E7D9C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 07:53:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7sP1-0003lY-1U; Fri, 17 May 2024 03:53:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sOw-0003eC-G7
 for grub-devel@gnu.org; Fri, 17 May 2024 03:53:14 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sOu-0004wT-PK
 for grub-devel@gnu.org; Fri, 17 May 2024 03:53:14 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-51f0602bc58so280013e87.0
 for <grub-devel@gnu.org>; Fri, 17 May 2024 00:53:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715932390; x=1716537190; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aiENf6OBju5qxxY2L0ZDfxFKRKzhmNoiNsDgkQM7mY8=;
 b=f6A4kG6ED7pbT0KI2jsULYmgLB6QlepA1QOpmm+RKmYpIjA3jG92Ey9j/FzQT1LGzj
 2o2OS/3Rghm7dN+r92ozd0GlB6M3CXWFMexPSuvEna5daJtHAZii1GP4xrfQa1TNmLU8
 Y+E5hX/NPH3Q5iOILBDkjjLMr4qoFEkfi7UeV8DYC8u75B3k5B+HSCtbonwANkma3PC0
 MH2CSpb9kOXoT93oSv4yaSPL+Ssm0FGUZkZTdzwzTzAT4fHtKt8VsXUsxJ2lM/Koi7X7
 c49HB+aMpaWGgefJs2eVYZ0jCa0wIlAD6pJyoHBTfkgZX9QfNaQlqyxYvG4ySSUGuTa6
 NOKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715932390; x=1716537190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aiENf6OBju5qxxY2L0ZDfxFKRKzhmNoiNsDgkQM7mY8=;
 b=sPRiohogxCXCqYJV9+mwLCEInLEI/JFyBXZqLrNFt/LGt1ZF2eNFL4vdy6hLEXsqaG
 66QzwtwKSBbsqM/HuuXfQrinmBeY7yYCCI1m799EjjE92ZHvaqVpKJmfe7ueqMPyO/rB
 HgohWsMGXEM9Ix/vQMVmk+qmpHPFAix9X1c240IG7GcAzco6ci4IiPi23D7kNn2MpcX4
 iuwLopH9J/UN5exuDixoh0n0m6UXfmZ4KoYxOLBOyXpIddVFsjog4B2/feOUc0m3oSJ+
 SK5tHZQ4zNRxXaCckfb/H++PkK9A7SjVZneRT/OQLnxkUYiYHrNwUAJy9TWLn7mhR4mX
 ZwRA==
X-Gm-Message-State: AOJu0YxGMhA49LHAWinHPFT2y1VX/Z9woTE1V2vA1HvPm4QMBkR6feJL
 V6Q5qhhCmCHP2qiF0HO5ZTTggeOB7zYcDERPe6gj3lNZ7SWp6MPAjtf2eaiHVVdJWQ==
X-Google-Smtp-Source: AGHT+IF9QtT1mxbgzXW5BeH1u29HcxAvJ3k7+uyqHr7QbRmf1aGubXAbDo+IEzcLEFOK1bBkCT088Q==
X-Received: by 2002:a05:6512:214f:b0:51f:33d5:31fd with SMTP id
 2adb3069b0e04-5220e373b01mr5776487e87.11.1715932390019; 
 Fri, 17 May 2024 00:53:10 -0700 (PDT)
Received: from localhost ([5.165.219.191]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-521f38d9192sm3213406e87.241.2024.05.17.00.53.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 May 2024 00:53:09 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH vRESEND 4/4] 10_illumos: Use --noescape so that $ZFS_BOOTFS is
 passed properly
Date: Fri, 17 May 2024 10:52:50 +0300
Message-Id: <20240517075250.2760-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240517075250.2760-1-phcoder@gmail.com>
References: <20240517075250.2760-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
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
LQogdXRpbC9ncnViLmQvMTBfaWxsdW1vcy5pbiB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2ls
bHVtb3MuaW4gYi91dGlsL2dydWIuZC8xMF9pbGx1bW9zLmluCmluZGV4IGExMzNlMWIzZi4uNTY0
OWU0NDFmIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8xMF9pbGx1bW9zLmluCisrKyBiL3V0aWwv
Z3J1Yi5kLzEwX2lsbHVtb3MuaW4KQEAgLTQ3LDcgKzQ3LDcgQEAgbWVzc2FnZT0iJChnZXR0ZXh0
X3ByaW50ZiAiTG9hZGluZyBrZXJuZWwgb2YgSWxsdW1vcyAuLi4iKSIKIAlmaQogCXpmcy1ib290
ZnMgJCgkZ3J1Yl9ta3JlbHBhdGggLykgWkZTX0JPT1RGUwogICAgICAgICBlY2hvICckKGVjaG8g
IiRtZXNzYWdlIiB8IGdydWJfcXVvdGUpJwotCW11bHRpYm9vdCAkKCRncnViX21rcmVscGF0aCAv
cGxhdGZvcm0vaTg2cGMva2VybmVsKS9cJElTQURJUi91bml4IC9wbGF0Zm9ybS9pODZwYy9rZXJu
ZWwvXCRJU0FESVIvdW5peCAtQiBcJFpGU19CT09URlMsY29uc29sZT10ZXh0CisJbXVsdGlib290
IC0tbm9lc2NhcGUgJCgkZ3J1Yl9ta3JlbHBhdGggL3BsYXRmb3JtL2k4NnBjL2tlcm5lbCkvXCRJ
U0FESVIvdW5peCAvcGxhdGZvcm0vaTg2cGMva2VybmVsL1wkSVNBRElSL3VuaXggLUIgXCRaRlNf
Qk9PVEZTLGNvbnNvbGU9dGV4dAogCW1vZHVsZSAkKCRncnViX21rcmVscGF0aCAvcGxhdGZvcm0v
aTg2cGMpL1wkSVNBRElSL2Jvb3RfYXJjaGl2ZSAvcGxhdGZvcm0vaTg2cGMvXCRJU0FESVIvYm9v
dF9hcmNoaXZlCiB9CiBFT0YKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
