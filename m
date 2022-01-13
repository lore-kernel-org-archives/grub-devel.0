Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n7rHc-000670-13
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:20 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40036)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7rHa-00066k-9t
 for grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:14 -0500
Received: from [2607:f8b0:4864:20::f31] (port=33505
 helo=mail-qv1-xf31.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7rHY-0001ed-Fr
 for grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:13 -0500
Received: by mail-qv1-xf31.google.com with SMTP id t7so5432486qvj.0
 for <grub-devel@gnu.org>; Wed, 12 Jan 2022 20:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=fw7OK+9An3koW/rW13nowU5y7yZoEbMpwoejL97zJNU=;
 b=3ZNfzqKHTaIS6z4daDF5gnwCBO2JADciPSzhaf3MGruIH+YZqbLHIH4IvN6GzG/Jiq
 YyE6II1tjyu8YTYv5E7lsb4yf2wFI0ctmrEJNCcbgvzp7egIDtCiMfKPF2BCAm+xEFYI
 KDBfMyxHoPV9UToy/VNi5tkqwxaEDv3pqIK5gCA+eEpxpoyZXlWPBUSLVGovhvYm7hyI
 h1kCd9ftAH4SAZcGto+gjgDFZY6rlgZjJ399BqIzXhvX6qnTL1uK/xczPdcPxca5fe1f
 +gEEuF5YWHd1MXjP9scc8YmYBr2ehNh8CUhI5Fa6c3Ta2RFDmCcBEl7IKDKvWPS0nFTB
 IkFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=fw7OK+9An3koW/rW13nowU5y7yZoEbMpwoejL97zJNU=;
 b=39of9OglgP40B2IoG0N8owqyx109dPhHrDuVfLxCYCdqFfmFPmCg8PtpqxX7GUuAdD
 qgy49ErH7OHApP/RPo6gz5LHmG8zo/UiiKThV2pcgk35ytbldLUNcIM6NHMoqwlXZ/lo
 Br6n4h+7HhzFjO6ems2SXChCduyU0z4kQFG2os0/4sqzTR0lEhhglsRbvLXiLabRdVcQ
 Jippidy7jaGRlKluL9XlrhZmA1PT30rwA8ctShCt60IduDHRLl62uajs5Y8t8fF3bybN
 rJOAQTlQ5s8K3D9ntPVdfGt+LwJSgjusgl6fZbMZA8gMF0vn2x2MhRbn/jIDlhIBThp+
 tzPg==
X-Gm-Message-State: AOAM533ApYVRdh20rP9mD+AQEbGMKd8HrbT3r4DWfE+wc1rZtLlarWil
 8JwXlNsDknCbQuXF0MQyXDmemA==
X-Google-Smtp-Source: ABdhPJydnMhEwbJN1GCi/TAemETMBAx3cjyYFrnQ60EsMGEFZEBICzDeKkN10wKVxGd1VawY1A3hew==
X-Received: by 2002:ad4:5e8c:: with SMTP id jl12mr2549465qvb.41.1642046409848; 
 Wed, 12 Jan 2022 20:00:09 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 94sm1100138qtf.87.2022.01.12.20.00.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jan 2022 20:00:09 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/5] Various test fixes and improvements
Date: Wed, 12 Jan 2022 21:59:38 -0600
Message-Id: <cover.1642046227.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f31
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 13 Jan 2022 04:00:14 -0000

I believe the patches are fairly self explantatory.

Glenn

Glenn Washburn (5):
  tests: Do not remove image file on error in pata_test
  tests: Skip pata_test on i386-efi
  tests: Remove $((BASE#NUM)) bashism in grub-fs-tester
  tests: Ensure that mountpoints are unmounted before exiting
  tests: Ensure that loopback devices and zfs devices are cleaned up

 tests/pata_test.in           |  4 ++-
 tests/util/grub-fs-tester.in | 57 +++++++++++++++++++++++++++++++-----
 2 files changed, 52 insertions(+), 9 deletions(-)

-- 
2.27.0


