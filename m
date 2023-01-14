Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGgVb-000508-3q
	for mharc-grub-devel@gnu.org; Sat, 14 Jan 2023 08:23:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pGgVZ-0004zv-Qc
 for grub-devel@gnu.org; Sat, 14 Jan 2023 08:23:41 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pGgVY-0003Cs-3p
 for grub-devel@gnu.org; Sat, 14 Jan 2023 08:23:41 -0500
Received: by mail-pl1-x636.google.com with SMTP id k18so2057874pll.5
 for <grub-devel@gnu.org>; Sat, 14 Jan 2023 05:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=G2+o0SZvWmrbIpQBZfZg1S1vo+ONrokp8OXGbLOoyZY=;
 b=leDLxObk2zUiTg4PjAjDC/sHgC5y9gygFW3Ktkeh0oWDL4PY6C+eaUGZ0Le1FPY5Gz
 Sat+E4CHuG54Cy0AJxw7ghnR+N2mO6sFzDnUJRhPmhBru7uMnC8910O7pvXjaizWY2Us
 42hByvp8pjEnYtJpTDp+7lTm8Est6KT4N4bSnR9kKVd/9Qmpx5XXiy5xE16VYqw4H10u
 44FHF8cXR1ZyoVDDruB/aWzzNZqDhZiJQ+msDkcswMN2LCq58wOPHE27zOV/IIMsM1in
 7X+UASCVKQ7TepFe9S+MZRzIrRkFlp7KAvAZ2cTMl0Epk+0X66MDdj9zGi+endRPCoIv
 0SLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=G2+o0SZvWmrbIpQBZfZg1S1vo+ONrokp8OXGbLOoyZY=;
 b=WBbHto6yuoV2NmFTc3VeQFPmpBxhhXaNHxrdrCVGwPpWe2GUk/7podxDMb6YyO5LNx
 Qpfhk+/aZES/EOjp9MEiS/gxLlW/W35fTfJ5d1jPS0YEb4EnOezCmtQgeAMpWSXtj42Z
 cvBBOszguK720Xmjh2kty1rAn5+oWRyS/8Ny47v19H4YMg+Pnk5Q/DGqnumgSaP3hppX
 KS2hW30C90toIAGBS0e2o9+SD9xEwUK4+gYVybxj0srVtRX+vkCyXOVpWQw70zpyTHfh
 wE39cFNKRPGSyUJi8YWL+zr+pA9GhgvHXaXOhzluCVldRR2xNzawOUcD7a7JrYOQIxQP
 VTnQ==
X-Gm-Message-State: AFqh2krS+CgQjJLO5u3UiIIDz2YZPAWgT4AXnFdZNgMNqmvp0Ky/Wpy+
 MlyNvFmLY611WMSOb6mcQvPPM8tdiGU=
X-Google-Smtp-Source: AMrXdXsAy+ku6FdKWjwZ4Z2HoeWu+tGmbX1Kqr+cxfT2VxH5Ne7cHGSIB5By7M+kpl1OznSRrdjE0A==
X-Received: by 2002:a17:902:f7cf:b0:194:5c63:3638 with SMTP id
 h15-20020a170902f7cf00b001945c633638mr9963089plw.61.1673702618615; 
 Sat, 14 Jan 2023 05:23:38 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 u10-20020a170902e80a00b001947982eb8fsm1737022plg.60.2023.01.14.05.23.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 14 Jan 2023 05:23:38 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [PATCH v4 0/2] mm: Better handling of adding new regions
Date: Sat, 14 Jan 2023 21:23:21 +0800
Message-Id: <20230114132323.132210-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x636.google.com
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
X-List-Received-Date: Sat, 14 Jan 2023 13:23:42 -0000

Hi,

This is the V4 patchset.

V3 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00271.html

V2 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00164.html

V1 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00147.html

For changes in V3->V4, please see my reply at:
https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00099.html

Best Regards,
Zhang Boyang


Zhang Boyang (2):
  mm: Adjust new region size to take management overhead into account
  mm: Preallocate some space when adding new regions

 grub-core/kern/mm.c | 70 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 67 insertions(+), 3 deletions(-)

-- 
2.30.2


