Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF2B5CA0FE8
	for <grub-devel@archiver.kernel.org>; Mon,  1 Sep 2025 02:41:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1usuTf-0002aW-Cw; Sun, 31 Aug 2025 22:41:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1usuTd-0002Z5-BV
 for grub-devel@gnu.org; Sun, 31 Aug 2025 22:41:01 -0400
Received: from mail-il1-x130.google.com ([2607:f8b0:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1usuTb-0006MA-Dl
 for grub-devel@gnu.org; Sun, 31 Aug 2025 22:41:00 -0400
Received: by mail-il1-x130.google.com with SMTP id
 e9e14a558f8ab-3f3b00f738cso21098435ab.1
 for <grub-devel@gnu.org>; Sun, 31 Aug 2025 19:40:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756694457; x=1757299257; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=09UVjGJk1Uspc92N48AiqApTGvEtOAK1PxUKP455740=;
 b=JVLCtKiuk9NA+eR5QlqKJ1Zf4DD6cIVIgriAMuoMCgYN2ft+HKP45+PRyHgyXZOuAg
 DMPiVZiAjb85QlkFLsUfrgVgj2VSE1AGp1JZG3E0LH0YRHR3NtBxUbUnPA22Dzg1s3YZ
 3UsgNpiALLWQq12Sd35p1rOD2m7a1ekGFZgWTfe/Adg4RlJtPJ/sYJ6e+eRCRh24Dzhi
 NBNsWu7G5cH+mJO4LRMSpAP53Sg75MZ4gaysGH6VgqRFJPeQ3p3MSszj6/xgPvqQ5Py4
 Onk1HY+5K0CH2+JQsw2lzFujSc8ZFgccFbX7Kc0KoO6ZRZus3u8x9aRcwNeePKmdZ5Aw
 9VmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756694457; x=1757299257;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=09UVjGJk1Uspc92N48AiqApTGvEtOAK1PxUKP455740=;
 b=Q5s3wOLtP65GNwlyP7hGh1L9MA6UyM5Xx12/RdVA1IuSiXOT49kgugFu5xdkC9bB0E
 1RLbavrG5Ea6CCEZuMxFO/yquJ9ax1E9QJQ8oB5FJm+NRs1c26knsNLhpIyhhsxuxuZE
 YBC2t4EBDCMK/tHz5JyWz3BRspA0pFsTifBO+nXzap7TiATW5E4uxISdrV+BnqoSCmwp
 WkWoFu8EMG1r9XbCTvpdizCaZ0sMXLEz/J8MFol6CbhH3OBWc6lfGdPX9Q/vpj4aNvi6
 QLe1WZPtguVOu+qGIuCVCTKmOZZKSSR/I8CR0cGftYk4xKU0/9TYRs0UsaC+l2H9zZcS
 xKXg==
X-Gm-Message-State: AOJu0YxuIZrB20GBYd81MuA1vCKGCGyIGZmjOiRVjmUaNnLFwQXDtKAD
 5copz69JuQCFk8ZWCyQPWXD9EHb5gvcJY3GLzgN2NP9u5QaJ8zzUpQCQAH1wUg==
X-Gm-Gg: ASbGncv6tIwOvEqm4QQQ4WbWuNza9XELyxEC8ZZcKA1uNCBZlDZHRuRgHMhVEt91hEr
 daTlA04smth4mEYy6kHALhnSpV/Aw0EQqKxcU3t5ZMLnmVdWYB+xkAbasDwl3Xr/UXqzqqvwh3r
 IfGOcvuc72ggWL0T7jpGeKg3Z/b7y6quNm/msU4dSqI3Aj6Fq2X1L4XFeSFrEcUCtd2UOEElXXS
 Is2Ht28teVkN2niRbzOAKTJZjLG0874QNtziDI6WrRBR+3BNovU0k9wck4n9CHvQpCgdcuapaFP
 lPRooR7CzHcve0HYZxahxHMD4M1ArFQgBzzeg+R0MDUUNUpevh2J4fOwfoGKMteQ27fA6PgQ84b
 2clpOTiWwqtI27ZDhHpvRruFL0qIllBEOuJftymbNP47nrrteYWMex91ywB0+NgxztJTcsfgu/Q
 F7gQx8K3h1QRazYzYlQM0/5J2JF6fA2aakox2Y
X-Google-Smtp-Source: AGHT+IG9rQ+pnt+qx+dG8eKPKy8Qja6rT2MscZDrd/SVuP8MRuk7H0/xG3zcO2GSsJdG1pjvDz1k2g==
X-Received: by 2002:a05:6e02:180d:b0:3e9:e509:110f with SMTP id
 e9e14a558f8ab-3f4021c4e19mr137845965ab.25.1756694457459; 
 Sun, 31 Aug 2025 19:40:57 -0700 (PDT)
Received: from e039302dk.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3f3de72124csm24727525ab.19.2025.08.31.19.40.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 31 Aug 2025 19:40:57 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH] tests: Add test ISO files to Dist Package
Date: Sun, 31 Aug 2025 21:40:49 -0500
Message-ID: <20250901024049.82641-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::130;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x130.google.com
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

QWRkIHRlc3QgSVNPIGZpbGVzIHRvIGRpc3QgcGFja2FnZSB0byBhbGxvdyBJU08gdGVzdCB0bwpw
YXNzLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+
Ci0tLQogY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAz
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgYi9j
b25mL01ha2VmaWxlLmV4dHJhLWRpc3QKaW5kZXggNDliY2E1NTc3Li4xMGNiZDRmYTQgMTAwNjQ0
Ci0tLSBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAorKysgYi9jb25mL01ha2VmaWxlLmV4dHJh
LWRpc3QKQEAgLTE1OCw2ICsxNTgsOSBAQCBFWFRSQV9ESVNUICs9IHBvL2hlYnJldy5zZWQKIAog
RVhUUkFfRElTVCArPSB0ZXN0cy9kZmx5LW1ici1tYmV4YW1wbGUubWJyLmltZy5negogRVhUUkFf
RElTVCArPSB0ZXN0cy9kZmx5LW1ici1tYmV4YW1wbGUuZGZseS5pbWcuZ3oKK0VYVFJBX0RJU1Qg
Kz0gdGVzdHMvaXNvOTY2MF9jZV9sb29wMi5pc28uZ3oKK0VYVFJBX0RJU1QgKz0gdGVzdHMvaXNv
OTY2MF9jZV9sb29wLmlzby5negorRVhUUkFfRElTVCArPSB0ZXN0cy9pc285NjYwX2Vhcmx5X2Nl
Lmlzby5negogCiBFWFRSQV9ESVNUICs9IGNvcmVib290LmNmZwogCi0tIAoyLjQ3LjIKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
