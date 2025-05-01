Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5B64C3ABAA
	for <grub-devel@archiver.kernel.org>; Thu,  1 May 2025 20:35:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAad6-0000VV-Mp; Thu, 01 May 2025 16:35:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAad5-0000V4-E1
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:35 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAad3-00013j-U0
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:35 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-548409cd2a8so1407165e87.3
 for <grub-devel@gnu.org>; Thu, 01 May 2025 13:35:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746131731; x=1746736531; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=R3rnQ8mrS20pehPZPSkx28H+DdC0IEqIM8m/3AC+U0M=;
 b=R5vgSlI+frlF8cT0vUua7BbQbJySlCtSy+Kodb+UedccdscYOKicv0H5EutgHcgzDU
 2RBBvPC0JtsTnJnYqCi5s2Elc536iwh8g/DnJjV9iNRCAKkNUC2JXMyGWTONNDoXsdyP
 kjeP68u2FBEHKIu9M132cHh7TY8Vu3g2dp9t1OgFVKeEdWiWUx0GTcT1hZh5z3g1M7hU
 W4M7H+ZOexiJ8fypi+vW6cK0+aER4jaJh+ZALU2zecV7BqCQq7fAZpTV0WXCy+grnaiD
 DrVN3jozQocAUe2ZZmJK+J6qrXV/9KrKLZ7BrKM+VeTMt48sHkkgfvSDtwSZtCLDO++q
 p5Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746131731; x=1746736531;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=R3rnQ8mrS20pehPZPSkx28H+DdC0IEqIM8m/3AC+U0M=;
 b=jGIL8bGFqavKk6eIQ8mk6BSOBQUSy/vzrFrFDPden/YKIfwj3mrA8t06za8HJ2nxMp
 8JPZpoG9ltf38D8sNfaWyxNT4Xehowxl145bWvWiqlVU3aKIaTHVnJKD75M/HBqSlBqm
 5UunFTghjUa8Nx/T04sRJz32viV2AeBb+HLjZnnHokjuYpV+OxSE0BU7sphiTzjI2Z/3
 ASIEsi0DLpmoTycEdep+q6nc7JqwEUPseufDWKb5E/71j/mMBjAzsg1L/EEn6rqlEmwx
 +Cs84gLOBmx406A3f1BcL9Ji4583lOCg//KLnkLK0eI/IQLZFWCutKBInHl9d63UlEmv
 CKmg==
X-Gm-Message-State: AOJu0YzWioB/CzM3G2JY4zDzkFa5BuLiVfn11dp6txLw42Ol3tC8CCMF
 g9ch5rY+hMpluvzjyY/dkbMDw+BUSRka3BjbNQlLUmSQQR+a4iXnuMNlfQ==
X-Gm-Gg: ASbGncutlB/hT7QdJ+LESso8HJdqa2dB8HoM8t5LxxfSdr0ocr7o2EkCZFEohiYqE7p
 J/SFWO0cRNjB6XP63Xh/oAwqtYyOKpw11Dtj/1N4Bjfqz4PFOlfSOiWtDvZPiQQ1O90wGSWCTz5
 Di4jTWgeUl0X8uI6Ld/2gNk2pgjyg7LSfC0TVv/9+HHWU2RlQzmVDBAS6sZ+mBDeQtUAGgzJ/Ui
 ONYyl4BcvolOENoECYJWWe+12nQrTuA9hlSibviqoA1I7TlxpR675Qjo/JUPr5Ay4QKn93U7MQV
 A9cIC+YZKhxEaeuYqi31Fhv9ryqknsaNa/vr7e/8vER4ezk=
X-Google-Smtp-Source: AGHT+IGuBlP068P900MYsQ1xHKeVaRYLhDgNA/oEeIfE9BR9sA7sWXLIJCZE90i6MSO+cZKSTdMFcg==
X-Received: by 2002:a05:6512:251f:b0:54e:8db3:4608 with SMTP id
 2adb3069b0e04-54eac1ed9cdmr84345e87.2.1746131731116; 
 Thu, 01 May 2025 13:35:31 -0700 (PDT)
Received: from localhost ([178.176.231.137]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94bf00dsm182790e87.65.2025.05.01.13.35.30
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 May 2025 13:35:30 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/3] Fix mingw compilation
Date: Thu,  1 May 2025 20:34:18 +0000
Message-ID: <20250501203527.725790-1-phcoder@gmail.com>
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

VGhpcyBmaXhlcyBtaW5ndyBidWlsZCBvZiBtb2R1bGVzIGFuZCBrZXJuZWwuCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
