Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5mIu-0008AR-QK
	for mharc-grub-devel@gnu.org; Thu, 15 Dec 2022 06:21:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p5mIs-0008AH-Tg
 for grub-devel@gnu.org; Thu, 15 Dec 2022 06:21:30 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p5mIr-0002lE-Aw
 for grub-devel@gnu.org; Thu, 15 Dec 2022 06:21:30 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 n65-20020a17090a2cc700b0021bc5ef7a14so2403670pjd.0
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 03:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=u5AMHBSSkVV9Wm5B9f0jfmgZyGIBx4r3FlVBMX+F+1Y=;
 b=jDlljU0GOOS+AuPWyafppaXD7cjCDumYqSGJ7yTSt8Rt7wOZDloQ6xoSzrN7T9keED
 RI5VEpRfhFmjdErSeTIObR1/rm7tS/nYOuzmGn6l4yuONvdVx/dNwdJTpsxtq2jiMvjT
 tNb0zWZeQ7JA+4sEd2XpjSvlF7cR9Xgl0HNoIadh1ZP7kDhAXp+rzhyU7ZP7IjNDQ8GQ
 PPziq8ALtHxs9c1tV0CkHsZNnpEsHXRf9MqdinqgyEiR4ADP0J1oBJW9GTbzHk4cMnYu
 lTyr+CUVNwTvy6Q3EmNOahwO6NXi2AUX+K7YUWU8cXXdz0Xd0EVQDLi5I9e2u6/yjBdf
 3uPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=u5AMHBSSkVV9Wm5B9f0jfmgZyGIBx4r3FlVBMX+F+1Y=;
 b=mu7mLDv103YfhkRZHG+IeNCaJ+3jHHXrRlpsNF/sil3K4R1LyR8KvanxHOIPshmbj7
 rS8gowO5YXba9/dEaIlftmxFoV3+wYVUbEX3aQ3hDHXi2IHhl2HdnzMPTybnlYzVHe+5
 Xus33MUPxRH+MgC68JeuVemzdl+NEVk1Z8+xAcNDS4vPZ1zneEfAfRH/zREViPn8k5OF
 44JZLOAe49mRC7znramGSCNQ3A8FqxBkAM04coTpw6jEFHvDYmxNUMTR2KzogR/BVKch
 SXlVJJui0NsgfAeafr3OGcfdXBdLlNZkKq5U7n5SacxAVc1DA10D1yM3IPauucztIQdq
 7+Eg==
X-Gm-Message-State: ANoB5plhnOpSUHx7Ngu3jQLxIMbu5YMcbIV7qU9bYGe3J7M59IzMDubq
 GxIzWoSwltU2e8GnpzA3QYgbhybBwiU=
X-Google-Smtp-Source: AA0mqf7nOgr8aj27kQVbD3+z//k/xfR48AkTynp0lHqHICIKaGcPFNwDDboQuVNLH78YXiO+WFt6IQ==
X-Received: by 2002:a17:903:248c:b0:189:c7e3:275f with SMTP id
 p12-20020a170903248c00b00189c7e3275fmr27312112plw.38.1671103287597; 
 Thu, 15 Dec 2022 03:21:27 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 z5-20020a1709027e8500b00176a2d23d1asm3589386pla.56.2022.12.15.03.21.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Dec 2022 03:21:27 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: Zhang Boyang <zhangboyang.id@gmail.com>,
	dkiper@net-space.pl
Subject: [PATCH v2 0/2] mm: Better handling of adding new regions
Date: Thu, 15 Dec 2022 19:19:21 +0800
Message-Id: <20221215111921.132967-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <78b71224-5956-e806-2638-4f66dca99d08@gmail.com>
References: 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x102c.google.com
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
X-List-Received-Date: Thu, 15 Dec 2022 11:21:31 -0000

Hi,

This is the v2 patchset. V1 is at
https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00147.html

For changes, please see my replys to Daniel.

Best Regards,
Zhang Boyang


Zhang Boyang (2):
  mm: Adjust new region size to take management overhead into account
  mm: Preallocate some space when adding new regions

 grub-core/kern/mm.c       | 38 +++++++++++++++++++++++++++++++++++---
 include/grub/mm_private.h |  3 +++
 2 files changed, 38 insertions(+), 3 deletions(-)

-- 
2.30.2


