Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCvpV-0006c3-MJ
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35780)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpO-0006Oo-Ej
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:34 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32]:41181)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpL-00009i-V2
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:34 -0500
Received: by mail-qv1-xf32.google.com with SMTP id t18so2002681qvn.8
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=HT+lnmDKvUXO2OWUWus+igzTYOwnoa7mfzkw3aSZJuo=;
 b=vGOITP0azbS7s6al2h1j1/+/BFNN5+/Xhidp8L1hEDEmr066dCBfTT52qffKI+KAOq
 YpG/lSVMYXs9qdmER/7S5o89Z2lxIsx8cbWkuT7XwCt943NvCjZtPHdjfW/aQvN1PEyS
 W3a8Qi+XBaxKpgYEYq66bI5gmNIFwRxhqIMejo0L0K0dSYNugtwB01e6lsaQP/vfv19l
 +AZ5Mtca3Ls/oL56OXrmbc7kyI1q9CGAAdEk9pu0Ar2mftcsFwHFm/U5cONCaLSIiI6i
 lW6cC2vvlPvFlPrsrNIsLQJvjK+zxyo6f2KR1wD3o6kwH0dq2L4qVVl5fJeMferdYTEm
 lv+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HT+lnmDKvUXO2OWUWus+igzTYOwnoa7mfzkw3aSZJuo=;
 b=KdfEkayaWAKWqMlZMdkBjUjMRo+MMww6172lrr25KmjI2eafzOegxZvONih7IVCgYx
 P95vRLJa//K6turiViMmtx+Hq51zYkzDfMgxFmn0U26gD+mPRVeI19foNi8LujPM16PG
 W4kFTn0qQH4wLPWb6XVNHtA0G7Ufd9H+jpupNlB2Ah5KYfGr4ieubffxm7FoYEy8rsl5
 viuFevvfQ43LnL5HtbLkd7/bWtJqA7XDg6dkvsW/8M+Za6gOxjDg/Bd+G2TdCur2kCun
 4LwJ9UqtNxxgC2lwrkDhJFV0nFkzapsHY+wsWCovi00ePscZgLoebah72bDPqA8/sQa4
 PgyQ==
X-Gm-Message-State: AOAM532QQWD8Ndku7+UA9St27vw/FAlhC2vRgLODeCm6d8MtvVagOoVy
 kEWAz2aySIjDqIP8FdMwvVwgG8gslwESsA==
X-Google-Smtp-Source: ABdhPJyqJ6AaTjX23b9jUc+Ay/FR+jZC+/by/RCHD2LeRBVgmNSuVQ3FFdjB9pk4Y6Db5j84qMJdNg==
X-Received: by 2002:a05:6214:f6d:: with SMTP id
 iy13mr7589775qvb.24.1613702849951; 
 Thu, 18 Feb 2021 18:47:29 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id y2sm5341515qkj.56.2021.02.18.18.47.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:47:29 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 12/13] error: Use format code llu for 64-bit uint
 bp->blk_prop in grub_error
Date: Thu, 18 Feb 2021 20:47:13 -0600
Message-Id: <041adc37aa48c09c7e63f07406afe9b0b4031f50.1613700218.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613700218.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Feb 2021 02:47:34 -0000

For some reason PRIuGRUB_UINT64_T is not expanding to llu, but to lu, which
causes the format string check to fail. Use literal and force cast until
this is debugged.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/fs/zfs/zfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index b6e1e178d..a3691d220 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -1869,8 +1869,8 @@ zio_read (blkptr_t *bp, grub_zfs_endian_t endian, void **buf,
     {
       if (BPE_GET_ETYPE(bp) != BP_EMBEDDED_TYPE_DATA)
 	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
-			   "unsupported embedded BP (type=%u)\n",
-			   BPE_GET_ETYPE(bp));
+			   "unsupported embedded BP (type=%llu)\n",
+			   (long long unsigned int)BPE_GET_ETYPE(bp));
       lsize = BPE_GET_LSIZE(bp);
       psize = BF64_GET_SB(grub_zfs_to_cpu64 ((bp)->blk_prop, endian), 25, 7, 0, 1);
     }
-- 
2.27.0


