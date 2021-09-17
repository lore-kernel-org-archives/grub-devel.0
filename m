Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRMuK-0005YA-0y
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59230)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuI-0005Vk-SC
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:34 -0400
Received: from mail-io1-xd2c.google.com ([2607:f8b0:4864:20::d2c]:37407)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuF-0005n2-PZ
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:34 -0400
Received: by mail-io1-xd2c.google.com with SMTP id s20so5539307ioa.4
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 16:04:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=tuHEp+H55pIi1k29j3MfKjnZTn6BIAwLhMHY33ZMpM4=;
 b=zDsV+bHx4e8WFvWXt0t8vWTb9KLnnL+Ar3+elLIvV2n6piYgjHWQyVW9TG9vmbUikK
 D5d7SE/zJyBnUBn7NdmmyvryXYjR9BSQ3/mVdMwajjm31ycu+kyrug8jhcucD4PyEZV2
 L33McfkcnGV94q6xloIJnNp/ZnKDUjC8vafKtRbWb4UzJXdjJaC0k8LjoW//zA/bJi9W
 E1dy3G2MpYEgvDeUvPZdLEnp08uE4dhErKN8ycixhF9fE4HKQUQD29fw8N4lGe2vvyEB
 /nw547KBqIRYEJLBFNSj64HEgzsDx/w8OGN4OAl9tSDAIe/BmE7zgnYLF0HGZa+ut6t0
 IkuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=tuHEp+H55pIi1k29j3MfKjnZTn6BIAwLhMHY33ZMpM4=;
 b=km19WcN6QiRuvc1cP93ljS5WrFfcRav8RO1r8kwvwfwp9JTJVbP5LB28w7t5NJegfv
 sUMR8AELX5kC7Ve5jb6hOGw6CJ4fPMM5pppb2clIfGJirdNRf1cwr807yw5VvMUT0auY
 VZ/FhW/UdU1G51JbltAvvZ/iG3ICaWK7d4SMfFsK+j6l+EM56xsCiyZaHn9srviUKLhB
 XWM3hIKV8K1PhliXgzztr7yrjtVLl45HVda2IyfCOGs9hAmHbzFdYPcJKbETApTQTWBG
 9dH1Gp22jP85iUbQ6QSBsa51X2boA7iQN8hQrm7pA/njh0vuEKTH9Kor/LGMBcyZ8Z3R
 At6Q==
X-Gm-Message-State: AOAM532axIop8kx71rbZ/x2WMDjY3YN0edDVAMzCIrOJd5iLnWRS+tne
 0ti5y9fldwSI/5VSoihcKmxk7jZueXQvjMiS
X-Google-Smtp-Source: ABdhPJwZftAURqoeTZq073JLLFMPtB+Ad5A2UGg+uRG5CYbAEj6bv8OdxMgWipcT/HpAS8y1FetNdA==
X-Received: by 2002:a05:6638:339e:: with SMTP id
 h30mr4157264jav.148.1631919869048; 
 Fri, 17 Sep 2021 16:04:29 -0700 (PDT)
Received: from localhost.localdomain ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id s7sm4218127ioc.42.2021.09.17.16.04.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 16:04:28 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 00/10] More test fixes/improvements
Date: Fri, 17 Sep 2021 23:03:54 +0000
Message-Id: <20210917230404.1587915-1-development@efficientek.com>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2c;
 envelope-from=development@efficientek.com; helo=mail-io1-xd2c.google.com
X-Spam_score_int: 0
X-Spam_score: 0.0
X-Spam_bar: /
X-Spam_report: (0.0 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 17 Sep 2021 23:04:35 -0000

Here is another patch series of changes needed to get the make check tests
passing on fairly recent Ubuntu/Debian systems, though most of the fixes
are for issues on fairly old systems as well (eg. reiser fixes). The FAT
volume label change is only needed on fairly recent systems because up until
very recently a fairly old version of dosfstools has been used which didn't
do invalid character checking.

Glenn

Glenn Washburn (10):
  tests: Rename variable filtime -> filetime as its meant to be
  tests: mkreiserfs only supports 4096 block size
  tests: Disable reiserfs tests for old format because newer kernels do
    not support them
  tests: mkfs.btrfs now supports only 4k sector sizes and above
  tests: Only test minix3 volumes of 1k block size
  tests: Change FAT volume label to be with in the valid character range
  tests: Skip hfs test only when mac_roman module is not loaded and not
    loadable
  grub-shell: Boot PowerPC using PMU instead of CUDA for power
    management
  tests: Output list of devices when partmap fails
  tests: Do not delete filesystem images on error

 tests/hfs_test.in            |  2 +-
 tests/minixfs_test.in        |  5 -----
 tests/partmap_test.in        |  2 +-
 tests/reiserfs_test.in       |  4 +++-
 tests/util/grub-fs-tester.in | 28 ++++++++++++++--------------
 tests/util/grub-shell.in     |  1 +
 6 files changed, 20 insertions(+), 22 deletions(-)

-- 
2.32.0


