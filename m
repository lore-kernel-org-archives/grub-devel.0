Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8Hiv-0008Uf-0Q
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2022 04:18:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p8Hit-0008Tw-Gz
 for grub-devel@gnu.org; Thu, 22 Dec 2022 04:18:43 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p8Hir-0008F4-4i
 for grub-devel@gnu.org; Thu, 22 Dec 2022 04:18:42 -0500
Received: by mail-pj1-x102b.google.com with SMTP id p4so1318221pjk.2
 for <grub-devel@gnu.org>; Thu, 22 Dec 2022 01:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=AFY/Uuf9fNk4AvtBVEuHyPNdn5rnnYWYWioIOeh5rRI=;
 b=QJzWZ6L6vdusN3Wr1vzDeagcyNiVujQq1ryO0ui4JMp3qGw/EzLJqkfSrhG+leVd6a
 VUCubmB3Yi6g7z6ELfT95hWURr9z6YuDPlGAH9jFUO7dQBZeqn4lawTq4gt5sJ8ApnjG
 sjrNB9+s/7B7fl/C9ZNmnj2+7fn+99zaYfNft9ig9dhWC1HLHl28LR22ThqtFcp+Nk03
 gwWTX1h/c2G5HWnm/FOXSbDPhGv5hOOzw/mWwwkdu7M2Lr86GCbrIxqAR5xx4gFwmLEo
 KeNq2HJox3j/dMzcRETu3OEPCphEQflfCjNbtgRn0aFLDoFTtKtmQuxnm7byX+PSdzaa
 ZdJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=AFY/Uuf9fNk4AvtBVEuHyPNdn5rnnYWYWioIOeh5rRI=;
 b=CUCxRUCWcBIG7M+nnTCRltnAj12gfW9YYpB+YD06gMFjyfUHLyhpYn2KwDcqD5/VT+
 mkyuHY4xxb4WD6LdbX6mq8ukqNMB0aXMSBAwKtSFJZ9o5MZYEAuXL0Dh9sAdRYVKyUvT
 6K7lA3lVARg1tjiGHzQoFyaa2DLoNrpDvdZTD21NomcQsMfjtCFVsBhA9/AdpGX0Kk7i
 h8rDk+p/9x5UgfkYeEeqlQqH1DC7oMdzNhvLCoINOo9dTkfFb+xThsPEt613NBe262Xf
 VslePDW3F4JiFjl/2hHj3cMxjXHBicuZsn1rFpNFgw7NRUFert+/bnSP7V4k0QUKJp7R
 6SdQ==
X-Gm-Message-State: AFqh2kqu3/rUw4gmT8T0kzbAWYQtUvjaYX+rpQGr2GMFRFApJUFIOUY0
 XlfDuACQRMKnbSK9r3ma/RPS2dgHP2hGWQ==
X-Google-Smtp-Source: AMrXdXt4y73IG1N65Od04bLb00dtKcEeUIw+qbYAGEjtbBJRK+TbxxJNEZwC8UX/YDpNosFh4c+CAw==
X-Received: by 2002:a05:6a20:47df:b0:b2:8c0b:c4ae with SMTP id
 ey31-20020a056a2047df00b000b28c0bc4aemr3150059pzb.31.1671700719517; 
 Thu, 22 Dec 2022 01:18:39 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 p2-20020aa79e82000000b0056b8b17f914sm155657pfq.216.2022.12.22.01.18.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 22 Dec 2022 01:18:39 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [PATCH v3 0/2] mm: Better handling of adding new regions
Date: Thu, 22 Dec 2022 17:18:22 +0800
Message-Id: <20221222091824.233227-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x102b.google.com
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
X-List-Received-Date: Thu, 22 Dec 2022 09:18:43 -0000

Hi,

This is the V3 patchset.

V2 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00164.html

V1 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00147.html

For changes in V2->V3, please see my reply at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00250.html

Best Regards,
Zhang Boyang

Zhang Boyang (2):
  mm: Adjust new region size to take management overhead into account
  mm: Preallocate some space when adding new regions

 grub-core/kern/mm.c | 58 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 56 insertions(+), 2 deletions(-)

-- 
2.30.2


