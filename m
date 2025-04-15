Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13F20C369B9
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 23:00:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4pFT-0005C4-Vw; Tue, 15 Apr 2025 18:59:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFS-0005AL-2z
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:22 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFQ-0007qe-Bg
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:21 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-549967c72bcso7602624e87.3
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 15:59:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744757957; x=1745362757; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=iRQJocEd12iBiuHor0nmDTW0j2KgD9UicQBoRXsU5pY=;
 b=X/Aubz5MZ708JHE1bh82apjvR7fTTDpSMcqrPiSp0EFz4Fsr4Eut1q0+NnPAP8RKdt
 MLiFmUITx84wznCYkm5q7CjOvrNT/9NlNltL2/mhRe2zRkPbe8p5Bw0OF1PD5QQMUiKQ
 JjRbcMHCkwoB/xyU7wKuLxjC/X/jR5HRzGwdWHdeFXiGhYVgiBSydQ0xk2NqN+CsYDuX
 g0ORhZD6ai3JfiiqIHSbI89oxPqsrNTjb/ZhJ09Sy1VpqBugcorfaqjaxxlMf6jopnbU
 GBtDryK6UJQA4iDCb4RI/9UFvegGvyHBKaxLZywVeCOI5vjXMffeV3lsoM1Ry9zALB6/
 w9EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744757957; x=1745362757;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=iRQJocEd12iBiuHor0nmDTW0j2KgD9UicQBoRXsU5pY=;
 b=PnUdr3pzmhWj31mI6MDwEdLRiGDAeWS8Xu5//7RY0bivJHPpqtZ3iReecbsmvQzNKX
 Cc/HzdfcKTDjpUaoZ0aZ94mVxeQ08GNWQxziAtJwUvkkQ8xD1Ujr3fMyUNjHtBoHdxke
 FmLHQ55u7M0zeiUILm97K3+1NjUYE4hrwra94Cc/1TYcLvTtE/Kb+AAKpbdSfK741lgZ
 eZDEPqSlWbbJ/xiasEYwoUg3xMNml8fujC7FUs2GyxXETYNcNciqpXHOlATh7tswfpQ1
 j0CPK8BGre4fJSH3MkT3LJRI/7nUsqgn7QVDmdaIiw1dbKXAeBMcUkcEgZXHOH1g26qw
 Vebg==
X-Gm-Message-State: AOJu0Yz6FUs8gvTOS0Pu8lq8vRGbeDIh8aR5ng73u0DuwAW94Y/lSfTd
 GMohfbDadKPck6FvB87GlTTVTMxi20PimFPI/hnG6lLlCXk1btXxlRPL4xhN
X-Gm-Gg: ASbGncsmjGiEW25YG2uHW65kuC7AnpgnudNCmS0GjFJtD3rBaZtqixdomkfAcadkzjo
 t5eRc6lnGAJCZAa/ONwtJrPnX+NwkuXE7yt0J8GZTtDQuIq2xXcQI1owTZn8mzfdaxa5VlyEf+K
 odmnq5imN3/YGPikbSg59gdc2be8jqesbuJvETI3NhS+aFYCIwJ/Jy5LYDR4xB+2QfOdMKPIEmf
 9Vmqj8Rbvdv/Rv25xizK6HevLBuyyqTDukgRZqIuvsUmxzk57wiXVUggy48BIzTPVadXO7PzrUT
 6cxUOmPK7In1hz/Ft8yKexcwYckbKLbokv5xZecfZ7/ij7fsmTfGaAo=
X-Google-Smtp-Source: AGHT+IHcGP6Zx2JFGM7ys8lO5/4se4b754ZGdQG0y2lpxZclY/kHePZmK69vFO0d8bQs63ZL0xy3/g==
X-Received: by 2002:a05:6512:220c:b0:545:ea9:1a1d with SMTP id
 2adb3069b0e04-54d604cf8b1mr215010e87.1.1744757956987; 
 Tue, 15 Apr 2025 15:59:16 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54d3d12358asm1537104e87.35.2025.04.15.15.59.16
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 15:59:16 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v12 00/13] Upgrade libgcrypt to 1.11
Date: Tue, 15 Apr 2025 22:56:55 +0000
Message-ID: <20250415225914.361036-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x129.google.com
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

Q2hhbmdlcyBmcm9tIHYxMToKKiBSZW1vdmVkIDY0LWJpdCBkaXZpc2lvbiBpbiBtcGkKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
