Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA33FC3601A
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 23:07:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0Tdz-0005K6-TM; Thu, 03 Apr 2025 19:06:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0Tdv-0005JO-GA
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:06:39 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0Tdu-0003AE-16
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:06:39 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-30bef9b04adso12553341fa.1
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 16:06:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743721595; x=1744326395; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=MoWp/fHppSGGWOgX6OWJxB023c+umaoGADvoGTa4QSw=;
 b=BxM91kEWHSw1XLDLk+17qghqdjs9g9LpYYghx0DSLsA7GjFa0KwMaysvJYI7dSuzn2
 Nwkoa1JPt2e9A9FP1WeKAQRkDj+sVPeesaTK8b+yDRPcLMSqUu2PNCmwetxfz3Xgj+8T
 2ND24Y+/jNrijniQcASNlmghXFl/5cl8SKykXt2i29yj9bI9scSjUqujG6fCNMME49c9
 VqqOv5CqIfBuwX6dFUoZoMsMJuk76A530hnROMSjXfWILJ5vrhfXlnfJFwAuh/0aTGjP
 nMN1TTOeaDPTQ2iTw5FsFWWIHEoUwkPpEAfYzgDvmXnDfyiKTks7u9S28CiUnbangkO4
 YhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743721595; x=1744326395;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=MoWp/fHppSGGWOgX6OWJxB023c+umaoGADvoGTa4QSw=;
 b=HSjg5sm9u84VYr7L7srRiPF6ihWJ1OGBKWQbwiKND+QfpUNwOD2mEQhx7yhM8Z2E4j
 9vVyRldRVdL5/G7+xWUR1jcv9PUz1vj7Qchu3RU84hbVscbnkgM8whWl1T0Ck/9z8wrz
 qPYhMaOA520Qm9G0D/kUWNpz41Hm+A/GndbiTx0NwHD/miHu90UfxK+1k8qu/vlUObLc
 ttL3sgInkJAUKGNRzF6d2xlidhsSqDboHgfE2so2H6JYSM5IhLFdLyR4ppUj29shUYlm
 SiqQNd/qyq9QqQudMRxfXK9VCaA7rzWw5V/JI6G/0GI6lA3EMDQObyqVYYQnOZS6TKcf
 5baA==
X-Gm-Message-State: AOJu0YxbMHpTGbZas/eJ0XK2RjQTZdLBjVDAh6vQCurvK8T5r+QT6LgR
 Snn9YQ/7Bs4SOO4Czdl+pEfPxt2WuZq5Mxp4n2nh+sOc1W1aSJfbPSsEA00m
X-Gm-Gg: ASbGncvtfudTjHUfaFSLO3Klw+S9OF22t5SODSL+/UN28u2rcjjZuBKJg3bSdCFQK1a
 hFnCzqf2Qm89he6tX9gsbwsCAHsdJt23Y4eb6slTbEkU7Ajuem7+f6arm3OHIpFe9Cog6PiqN1t
 Jbv7j5IUFPWaIVSEC4iTYp7JOm6p+bEE7KQk3/Ce0dsIltaeUvBzzPcX6h2cYE5cQvhk30V8JGs
 2tsQREmpjsPANbyI9B0MYWZu9eSP+xmbSCPZ2HhSZfNZ10N6fwzj5RM8L5+QjPW9qP6jH+Lh52S
 LgpYQvFtPbfXQl/pb1g8NDnlhL5tOW/WlTYt
X-Google-Smtp-Source: AGHT+IFmKfJhuqdxA9vSc3Hkuuk8Znu8SbYoHuRXzVHUBDfcVWDwbAfYJAX0cSVxQ/2og3eM4v7J7g==
X-Received: by 2002:a05:651c:1602:b0:30b:c96a:775 with SMTP id
 38308e7fff4ca-30f0a1246e6mr4011471fa.14.1743721595275; 
 Thu, 03 Apr 2025 16:06:35 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-30f0312467dsm3628121fa.4.2025.04.03.16.06.34
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Apr 2025 16:06:34 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v8 0/9] Update libgcrypt to 1.11
Date: Fri,  4 Apr 2025 02:05:02 +0300
Message-ID: <20250403230630.3572282-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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

VXBkYXRlIGxpYmdjcnlwdCB0byAxLjExIGFuZCByZWxhdGVkIGNoYW5nZXMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
