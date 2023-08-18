Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55131EE4982
	for <grub-devel@archiver.kernel.org>; Fri, 18 Aug 2023 17:28:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qX3GB-0003PT-G3; Fri, 18 Aug 2023 13:27:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qX3GA-0003PG-1j
 for grub-devel@gnu.org; Fri, 18 Aug 2023 13:27:42 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qX3G7-0003xL-BB
 for grub-devel@gnu.org; Fri, 18 Aug 2023 13:27:41 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-4ffa94a7a47so504978e87.1
 for <grub-devel@gnu.org>; Fri, 18 Aug 2023 10:27:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692379656;
 x=1692984456; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=cgSDE4bbuItvhSM3rX/9/kBfT/LjS2QIGxBgu5yumgs=;
 b=2XmbuWZV8px9PQHFq0hCjKriSuUovGpnmtgalqMR7R7KsvOAl8OmznHJE/6Qx0XK9Z
 /glJ5JaRXjsgimR6W0iMpFcJvjgqB/08YrfG/Lu3E+SYD4Hb6W+rUEUk9V4prU9nkufy
 ZCGYs+dJ9TKWTkBzjnq+KgFSnx8O5TpPLMRjcskxiXGqeCXJvmlOlonXjgm5pZxtcqVB
 7GuPGXM1TjcQOqhIkTMDcSXM+evZur5FB0zewWGN29gCpYvDn5X50cquXf03FNXKY2lI
 fqhwzM4ZeL9bMNIXr1xjNqiGTcXsbionuwSmYFM/v4VkkO3U5WT876jGw/QPX2eR3N0U
 x38g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692379656; x=1692984456;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=cgSDE4bbuItvhSM3rX/9/kBfT/LjS2QIGxBgu5yumgs=;
 b=mCMwQA8gAaD6opOBO0YJqmNoeTd5mU6sRwAAKSe1cRl58ip/oAscnBoZsRD28wynIV
 MopxtNef63umC+Xa3ZwaFoH73BswnlqYnpZlI+slFSC6rl+TOWu5At6xfaEIgXUeiR2o
 Ooa/Jq4fLPf6vpDETkn9OLVJLC7sqV6gIO7NPB2Ons2sdSobk2Y4EsdWcq3kDsm9HD64
 P8EuvbkGyoEbTKFA+HPPlj0zNnk9k+U8RdpMZ9661bK4faUcF7osqNk+FFDSUNyxX4Yg
 LxLN8OTjk470ZftWrelgB4QfSTE2t8/7n5Mgf2Fm0MNos4DV2ASwLI7QzbLOMs0ifFrf
 MzGA==
X-Gm-Message-State: AOJu0Yz5WLptYRcvbeTPP6fqD1BIke58YdSfhdTEdwVp37MpnLMgkx+T
 IP7tRs6YNrjzrAi8gHHKusa4IgrFIYqrT8YXk4Y=
X-Google-Smtp-Source: AGHT+IFQ4RD5aPek0I9NgpmLQzRN7Dau4OnY6VCf19w6O5QVZ/NO2FWX2mkAFlzm6itH5cbfB645ow==
X-Received: by 2002:a19:5e54:0:b0:4ff:7972:26d0 with SMTP id
 z20-20020a195e54000000b004ff797226d0mr2366182lfi.14.1692379656625; 
 Fri, 18 Aug 2023 10:27:36 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 f14-20020ac2532e000000b004fe4ba4cdc3sm419518lfh.89.2023.08.18.10.27.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Aug 2023 10:27:36 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>,
	ps@pks.im
Cc: Glenn Washburn <development@efficientek.com>, Olaf Hering <olaf@aepfle.de>
Subject: [PATCH] disk/cryptodisk: Fix missing change when updating to use
 grub_uuidcasecmp
Date: Fri, 18 Aug 2023 12:27:22 -0500
Message-Id: <20230818172722.2698000-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=development@efficientek.com; helo=mail-lf1-x134.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

VGhpcyB3YXMgY2F1c2luZyB0aGUgY3J5cHRvbW91bnQgY29tbWFuZCB0byByZXR1cm4gZmFpbHVy
ZSBldmVuIHRob3VnaAp0aGUgY3J5cHRvIGRldmljZSB3YXMgc3VjY2Vzc2Z1bGx5IGFkZGVkLiBP
ZiBjb3Vyc2UsIHRoaXMgbWVhbnQgdGhhdCBhbnkKc2NyaXB0IHVzaW5nIHRoZSByZXR1cm4gY29k
ZSB3b3VsZCBiZWhhdmUgdW5leHBlY3RlZGx5LgoKRml4ZXM6IDNjZjJlODQ4YmMwMyAoZGlzay9j
cnlwdG9kaXNrOiBBbGxvd3MgVVVJRHMgdG8gYmUgY29tcGFyZWQgaW4gYSBkYXNoLWluc2Vuc2l0
aXZlIG1hbm5lcikKClN1Z2dlc3RlZC1ieTogT2xhZiBIZXJpbmcgPG9sYWZAYWVwZmxlLmRlPgpT
aWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29t
PgotLS0KIGdydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDMgKystCiAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2Rpc2svY3J5cHRvZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCmluZGV4IDM0
YjY3YTcwNWZiYy4uZmI4MDdlMmE2YTI3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9jcnlw
dG9kaXNrLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCkBAIC0xMjM2LDcgKzEy
MzYsOCBAQCBncnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2UgKGNvbnN0IGNoYXIgKm5hbWUsCiAg
IGRldiA9IGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChuYW1lLCBzb3VyY2UsIGNh
cmdzKTsKICAgaWYgKGRldikKICAgICB7Ci0gICAgICByZXQgPSAoY2FyZ3MtPnNlYXJjaF91dWlk
ICE9IE5VTEwgJiYgZ3J1Yl9zdHJjYXNlY21wIChjYXJncy0+c2VhcmNoX3V1aWQsIGRldi0+dXVp
ZCkgPT0gMCk7CisgICAgICByZXQgPSAoY2FyZ3MtPnNlYXJjaF91dWlkICE9IE5VTEwKKwkgICAg
ICYmIGdydWJfdXVpZGNhc2VjbXAgKGNhcmdzLT5zZWFyY2hfdXVpZCwgZGV2LT51dWlkLCBzaXpl
b2YgKGRldi0+dXVpZCkpID09IDApOwogICAgICAgZ290byBjbGVhbnVwOwogICAgIH0KIAotLSAK
Mi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
