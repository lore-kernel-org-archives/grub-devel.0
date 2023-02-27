Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWkqu-0007Lq-C7
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkqs-0007L9-VR
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:06 -0500
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkqp-0000Lj-03
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:06 -0500
Received: by mail-qt1-x831.google.com with SMTP id z6so8407073qtv.0
 for <grub-devel@gnu.org>; Mon, 27 Feb 2023 13:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=G+Gmu+JeNk+XSr7MPHgDLvQJ2C9Wgn/D5GVyUFw7VMM=;
 b=3XXAYg5pLKKLJqZpwucm5P1BVgC2ANfXIpacg8+OKk9nJ5QmQ6iiZu+D9JljeMZO74
 eoGdKDqO+gzz/o1PR4gwA38JtQv9ZrvgZSIIIi8BiIOGVLHcW1eUM9V0mTvta8lJr98m
 aoXP0HrJLMti80r4rE63LL2YuguriLfQIYUgsfD3Otad4TKqmGWSdo/urqY0+U4lGvJh
 VEyFjvwbnY0EhSFVW/uXjXXm6FaS2xWSDH1CYeynjEWCnE+padXu4/8YR1GMYKBuAnaI
 kojhbz5rB1DUwgoh9M42rlUTwhGrnBMSYbgHT8HiqEUz2HYis640oZ97lodKLpu/OLxj
 SPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=G+Gmu+JeNk+XSr7MPHgDLvQJ2C9Wgn/D5GVyUFw7VMM=;
 b=LI9lzfSvF8hlYLB4CnLSjVDbAr5evofMaW8s+Bj9aYvjN1VfrSxGdT2yENnAGJVc+e
 IPn5vju0bdPRGwDZ4CNta6fDFCopCMQ+/bW6fdjgNZGkQ7JSMKuiVaL2w3CbyZnES9t/
 XCJng2wt77LDKjRl+aJ4xjeeu9wEAaNR7zFNxcOSGanJ7RIcBfVJSbKY95oIPvwkgzqK
 O6hT3iMMrth5W3QgIdH6dS/b5ITicZBjGby9vLKREjaV26n9mnGIQFYKyJI6XM6lMNFL
 1/mWLYHiNpNtCJEhOHwxOmDXYPHGRU9GSjf02V9lUFejAjVnAIAbkxoEH3opZF/f2rVw
 tiXw==
X-Gm-Message-State: AO0yUKX7zWqsna+CHtGat15gr6SBCwVOt96RIM4kexf1ahqDEA+f0v6t
 qTskniA/WMMsl4N89EaNphLm41XV5Ht8Pr4L
X-Google-Smtp-Source: AK7set9fikoVx+Eh38WXVrNItUsBezxtNOoZ4MX6B8bYG4pAUzTC3t7WRqOfnommWZJuIW+8tfv7gA==
X-Received: by 2002:ac8:5b85:0:b0:3bf:bb2c:449c with SMTP id
 a5-20020ac85b85000000b003bfbb2c449cmr1274202qta.15.1677532560739; 
 Mon, 27 Feb 2023 13:16:00 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 n76-20020a37404f000000b0071aacb2c76asm5475080qka.132.2023.02.27.13.15.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Feb 2023 13:15:59 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/8] GDB script improvements
Date: Mon, 27 Feb 2023 15:15:30 -0600
Message-Id: <cover.1677532260.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=development@efficientek.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 27 Feb 2023 21:16:07 -0000

This series is patches 4-8 and 10-13 of the previous series "GDB script fixes
and improvements", with minor rearranging and the merging of patches 10 and
11.

Glenn

Glenn Washburn (8):
  gdb: Move runtime module loading into runtime_load_module
  gdb: Conditionally run GDB script logic for dynamically or statically
    positioned GRUB
  gdb: Only connect to remote target once when first sourced
  gdb: Replace module symbol loading implementation with Python one
  gdb: Add functions to make loading from dynamically positioned targets
    easier
  gdb: Allow running user-defined commands at GRUB start
  gdb: Modify gdb prompt when running gdb_grub script
  gdb: Add extra early initialization symbols for i386-pc

 grub-core/Makefile.core.def |   4 +-
 grub-core/gdb_grub.in       | 160 +++++++++++++++++++++------------
 grub-core/gdb_helper.py.in  | 173 ++++++++++++++++++++++++++++++++++++
 grub-core/gmodule.pl.in     |  30 -------
 4 files changed, 280 insertions(+), 87 deletions(-)
 create mode 100644 grub-core/gdb_helper.py.in
 delete mode 100644 grub-core/gmodule.pl.in

-- 
2.34.1


