Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8E92C36010
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 13:01:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzbEf-0002lB-Im; Tue, 01 Apr 2025 09:00:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzbDX-0002Sc-QA
 for grub-devel@gnu.org; Tue, 01 Apr 2025 08:59:50 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzbDT-0007DT-Ov
 for grub-devel@gnu.org; Tue, 01 Apr 2025 08:59:45 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-43cfe63c592so56595305e9.2
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 05:59:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743512382; x=1744117182; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KwFJQCst1mmeIjV9styaxnZpO7dwOPdPhYekEw6C7Nc=;
 b=A5NmIH6eIKGUvRFwYe0SWBP/jEYGsXAXIkL6TjZO8lNDFUttGHtsBg4ihyFnmbadk7
 /DHpBdI0OzLKLeVXlnk7natnncXTke2+eyotZ4JmrsxHJvF+VNsbzvWlJ9bzBaX79/Fe
 8h8xddlJFNJfKGakrlgzgQPh9EDmCw/2+IJ0vhlRBXoKgyrs8weHFQ24Lzowcr2EauYh
 uhU/LmD0bPYIVBJTDf1c5doNqtyqFfm0iHGBXTlvcZMP2YE6kuNYyMdJnDX7IRprb9Xb
 6WAT2YM+weWE75iUZHgyXe7K/Z0uZHWuTf0IuXF3Ji1GcwKeVLppbJ9bG/gTp7oT2dOv
 ezdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743512382; x=1744117182;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KwFJQCst1mmeIjV9styaxnZpO7dwOPdPhYekEw6C7Nc=;
 b=PeHg8nphzf+V76Ux/5xQgg3Ue5JCZJGTxfF4CdquVqRirxyhWC6tzySJ9kmdrJfdxi
 jjqICqi229ec7MWL5m4Rz1bJl5QtbGmmTR8AcD1l3et31tziotCy/nuLGX68pReb/nDc
 D4lggUEliyIuzdDmgz9lki/Ak63KXeuFWdmDRZ4lMkqL7gVQ+bMB2iEcWYGqwemqUkUN
 tUqfqMf5VVXR+q1ztBB1aqKQ6dmq3mvC5W3YQM/bty2OXMIiwUY06462rvKIS5EV1WZF
 4tW4+FOFJftnRsS0TgD3UQRZhdOu54HbGYX+vfTmk2+RlYCo2DilQiYbosRiev7R+JN9
 fHrA==
X-Gm-Message-State: AOJu0YyWeHr/3jy6icBroh+1D1CvZGvdWoG08gMlxSJy4TevLeBTvrc7
 66fp8dKiaJ/JR/d0hJcfQ/8T1Iqpstn+TSVNYDkA8k33IAMRZvec3/1i6K1V
X-Gm-Gg: ASbGncv9vho06/Z+vHMao1mFyZFVA2HFu7peO7PZnaLqfgCEqVJXP8d/RHfRIxhncDj
 Gsuof7rLZZ7o2Z1bizV2GfY4anzTrPEdYwckJ94N5KjV0i3Mbg4SsNkMSEh9+aGPYH5DT7tuMyb
 iYYX8zYeFFx+bfbzmubWnlshif/QVF3/YwELg9oUx1YpfDTEC/kE8kS4ULWnFH/PiMsb764BBOf
 +cBsTdbQjK6FVZYu8Xyjo+u0oqOLRPlFHcq4vIvvluwxC0BG9IYVsG7mZpUVjXTW1pVekLLw5RE
 4pix8hXbiNzTI8jqI/bfhp50nFJFDoU7bXql
X-Google-Smtp-Source: AGHT+IGn0YT85JqdC4oyjLGA5ffuMz7J5r+pB8S16Lp6UdbIjFIrhzsKrkq7nz2qmQVPROiX5CClvA==
X-Received: by 2002:a05:600c:4f43:b0:43c:fad6:fa5a with SMTP id
 5b1f17b1804b1-43db62b77acmr115653945e9.24.1743512381758; 
 Tue, 01 Apr 2025 05:59:41 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43d82efeacasm199118225e9.23.2025.04.01.05.59.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Apr 2025 05:59:41 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 7/7] Remove now unneeded gcrypt compilation flag
Date: Tue,  1 Apr 2025 15:58:58 +0300
Message-ID: <20250401125921.2794962-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250401125921.2794962-1-phcoder@gmail.com>
References: <20250401125921.2794962-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x333.google.com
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
LQogY29uZi9NYWtlZmlsZS5jb21tb24gfCAyICstCiB1dGlsL2ltcG9ydF9nY3J5LnB5ICB8IDEg
KwogMiBmaWxlcyBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYg
LS1naXQgYS9jb25mL01ha2VmaWxlLmNvbW1vbiBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCmluZGV4
IDVjYWRhNDU2OC4uMGRmNGQ2ZTdhIDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmNvbW1vbgor
KysgYi9jb25mL01ha2VmaWxlLmNvbW1vbgpAQCAtODIsNyArODIsNyBAQCBDRkxBR1NfUE9TSVgg
PSAtZm5vLWJ1aWx0aW4KIENQUEZMQUdTX1BPU0lYID0gLUkkKHRvcF9zcmNkaXIpL2dydWItY29y
ZS9saWIvcG9zaXhfd3JhcAogCiBDRkxBR1NfR0NSWSA9IC1Xbm8tZXJyb3I9c2lnbi1jb21wYXJl
IC1Xbm8tbWlzc2luZy1maWVsZC1pbml0aWFsaXplcnMgLVduby1yZWR1bmRhbnQtZGVjbHMgLVdu
by11bmRlZiAkKENGTEFHU19QT1NJWCkKLUNQUEZMQUdTX0dDUlkgPSAtSSQodG9wX3NyY2Rpcikv
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHRfd3JhcCAkKENQUEZMQUdTX1BPU0lYKSAtRF9HQ1JZUFRf
SU5fTElCR0NSWVBUPTEgLURfR0NSWVBUX0NPTkZJR19IX0lOQ0xVREVEPTEgLURIQVZFX1NUUlRP
VUw9MSAtSSQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAorQ1BQRkxBR1NfR0NSWSA9
IC1JJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdF93cmFwICQoQ1BQRkxBR1Nf
UE9TSVgpIC1EX0dDUllQVF9JTl9MSUJHQ1JZUFQ9MSAtRF9HQ1JZUFRfQ09ORklHX0hfSU5DTFVE
RUQ9MSAtSSQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAogCiBDUFBGTEFHU19FRklF
TVUgPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2VmaWVtdS9ydW50aW1lCiAKZGlmZiAtLWdp
dCBhL3V0aWwvaW1wb3J0X2djcnkucHkgYi91dGlsL2ltcG9ydF9nY3J5LnB5CmluZGV4IDEwMmM3
ZDhmZi4uNmIxODE2NTVjIDEwMDY0NAotLS0gYS91dGlsL2ltcG9ydF9nY3J5LnB5CisrKyBiL3V0
aWwvaW1wb3J0X2djcnkucHkKQEAgLTYwOCw2ICs2MDgsNyBAQCBmb3Igc3JjIGluIHNvcnRlZCAo
b3MubGlzdGRpciAob3MucGF0aC5qb2luIChpbmRpciwgInNyYyIpKSk6CiAgICAgaWYgc3JjID09
ICJnMTBsaWIuaCI6CiAgICAgICAgIGZ3LndyaXRlKCIjaW5jbHVkZSA8Y2lwaGVyX3dyYXAuaD5c
biIpCiAgICAgICAgIGZ3LndyaXRlKCIjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD5cbiIpCisgICAg
ICAgIGZ3LndyaXRlKCIjaW5jbHVkZSA8c3RkbGliLmg+XG4iKQogICAgICAgICBmdy53cml0ZSAo
Zi5yZWFkICgpLnJlcGxhY2UgKCIocHJpbnRmLGYsYSkiLCAiKF9fcHJpbnRmX18sZixhKSIpLnJl
cGxhY2UgKCIjaW5jbHVkZSBcIi4uL2NvbXBhdC9saWJjb21wYXQuaFwiIiwgIiIpLnJlcGxhY2Uo
IiNkZWZpbmUgTl8oYSkgKGEpIiwgIiIpKQogICAgICAgICBmLmNsb3NlICgpCiAgICAgICAgIGZ3
LmNsb3NlICgpCi0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
