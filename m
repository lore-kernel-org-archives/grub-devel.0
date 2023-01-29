Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pM6C2-0003Ul-6P
	for mharc-grub-devel@gnu.org; Sun, 29 Jan 2023 06:49:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pM6C0-0003US-Oy
 for grub-devel@gnu.org; Sun, 29 Jan 2023 06:49:52 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pM6Bz-0002DM-0v
 for grub-devel@gnu.org; Sun, 29 Jan 2023 06:49:52 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 e10-20020a17090a630a00b0022bedd66e6dso12828067pjj.1
 for <grub-devel@gnu.org>; Sun, 29 Jan 2023 03:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=VMw9esWtaktddIrIaSiU5wZpUCqKci5a3UX4sEEYK0Q=;
 b=iskzTWUtSuieryPgOqcl9dPpsONLvNR0iXNiqvRYf/Y+ZuT3O+pxj/OmdKSeEYpJIT
 jWQgt8X6j623mOdJidemDXBGq2bjuqUR0MR5rYTec2ltRG6zJVmS/bsWeg4BPtSWK8BH
 BnVecI6IWdxHh2Z0+gWr3NgXcULTf91Xe8xYr6gqcwTiccTElqStSoVhal2oEJS86WcA
 dYbDK6Fv11858FjczCJv4u5AuCGnTWG8UJrSbuBOSy7qDGT+J34UhRfCQ50m0uAeiVhI
 Kinm/xWlwDD0LeP4DyeLWyC2DUWVnnKh1JzaYl3QiCEVJ9xUvj84o3tNRZswpD6R+H7M
 QE/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=VMw9esWtaktddIrIaSiU5wZpUCqKci5a3UX4sEEYK0Q=;
 b=c3ftSv8Ot38ZeW8DL6TDEO0sTyQ9uBR4UQvcC0zjHvz8FPydrSnGN3kxZ+7osOI1e0
 70jkp8sWS2SE/BtAio/cBuA9U7ZDlGKL1N+MOYQLK+vfMg447GOlA4geSYUY+k5C3Kqs
 Os/3mjuANgxpeMeUeW47Zusf4vF+0BgNjk+LwvK/b1+J72jorYUGZX3By78vb8OWcRvK
 +ZVpdsq9YvRxoqmKPHqZuYUgIT7+X6gCnlOhrotN7z9sc84Wpi6+OtVVXsn+VCQC5FDa
 LicHs2Tri21EVy4OHxQFc9AhaC0ddfNWGrJheTyIb0mCeMHVHDIzwaGUuf4MvYXgKZbc
 FNNA==
X-Gm-Message-State: AFqh2kotIL20lmW+VKMVlxVLmehvf2+nyZQdkiQ9TBb9YxClm70tIbS8
 cxv9Uvgdfgs9gqRZouApKhh1WIdl6Ao=
X-Google-Smtp-Source: AMrXdXty1wOYq1dKURrWh6TM2LyCI28HWMRTiSE9UvwT31NPeSPpSqXe6nFz1c7kx/kcFBhX/v9LPg==
X-Received: by 2002:a17:90b:1e4b:b0:229:ff05:691a with SMTP id
 pi11-20020a17090b1e4b00b00229ff05691amr36176031pjb.16.1674992987176; 
 Sun, 29 Jan 2023 03:49:47 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 md24-20020a17090b23d800b0022c1fa729e6sm6019685pjb.7.2023.01.29.03.49.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Jan 2023 03:49:46 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [PATCH v5 0/3] mm: Better handling of adding new regions
Date: Sun, 29 Jan 2023 19:49:30 +0800
Message-Id: <20230129114933.192259-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x1031.google.com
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
X-List-Received-Date: Sun, 29 Jan 2023 11:49:53 -0000

Hi,

Sorry for late reply. This is the V5 patchset.

For changes in V4->V5, please see my reply at:
https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00174.html

V4 is at:
https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00101.html

V3 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00271.html

V2 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00164.html

V1 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00147.html

Best Regards,
Zhang Boyang


Zhang Boyang (3):
  mm: Adjust new region size to take management overhead into account
  mm: Preallocate some space when adding new regions
  mm: Avoid complex heap growth math in hot path

 grub-core/kern/mm.c | 76 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 73 insertions(+), 3 deletions(-)

-- 
2.30.2


