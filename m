Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nI1v2-0007At-6L
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 00:23:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39538)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nI1v0-0007Ai-Bb
 for grub-devel@gnu.org; Thu, 10 Feb 2022 00:22:58 -0500
Received: from [2607:f8b0:4864:20::72a] (port=44952
 helo=mail-qk1-x72a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nI1uy-0008Qd-Au
 for grub-devel@gnu.org; Thu, 10 Feb 2022 00:22:57 -0500
Received: by mail-qk1-x72a.google.com with SMTP id c189so3752548qkg.11
 for <grub-devel@gnu.org>; Wed, 09 Feb 2022 21:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=kjYY3userEvZQxKp38fjh7je/Xw6igjMCz5yRhoORFE=;
 b=tB2TuhttRNlnoT7+1giT6/B0vd0QWCYr/+BwTZ04lcc8SvUJp6AA7g0tF9UJ9Vxt4j
 xf/XM60k/zhoI96SW+pnl8LKJLbFxGMdwHUhb8BWB3+dhxXpSu5Yghsq3OJ5X6JBIowE
 tR9+6gyXjFvG+t2S5h22kSjtJbVFcGcXiWvBO/GF3tcGju84pwqYiaPXMJmMVav61DKR
 51235/MB4cxOz+p6SzvxZpobICgndg5XKc3lPb/0FRd9a4Z8bdm4shZ8EYFDWW6814F0
 PhMF7QuJdoSYckrUQF7tR/V6RN7IlS9rS/5QjIw0B9FTjzUa7m9B0FtTWoOs1HEo3+hy
 GjCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=kjYY3userEvZQxKp38fjh7je/Xw6igjMCz5yRhoORFE=;
 b=I9rFuMEX6DPpkQ8PPriHV+muhjuGgv1XMWfW+nKvmbGnSL6JoYHQd3es2l0+ukzqQj
 YgcYwPPijzj3CekqSbKF5oWU9QRvjcHSs9mY9WJOboyzMopMo3KTpO/9EvcJCj7DyLn7
 dlsN5U0pm3lptuXfIntRN/1JKVF6aOD5PjTkm6kVWQjqD1wNjNsuavD8MbB0fKER33Qt
 Wur6Z+lTgMrbI00jaq51y2mwUXC+3q1fmL+8BIfMe3xCA6/NFWO3QVW47jLaAQp9vhpl
 BAosiLtOvK4ERSWWajkvauRRniMQnlyVPtaKmm4BA57j1bGM7rLHutCv7muwrnwLBlK9
 OrEg==
X-Gm-Message-State: AOAM530nghijatww5jzf7r7aFi36EigCC6RGHcLlhRQK9dOa2RsnR0s+
 7N0JGhYH7OYd7Tx2gdSbf4dvqB1x0PnUww==
X-Google-Smtp-Source: ABdhPJwXpd23NhfX9xB9iEakhBo7Ad8nIrs6/gyCE6uyyB/qRqLLSR5R7FJ1uYNsd1L245Fzu1EApw==
X-Received: by 2002:a05:620a:74c:: with SMTP id
 i12mr3070420qki.304.1644470574793; 
 Wed, 09 Feb 2022 21:22:54 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id s6sm10377501qtw.18.2022.02.09.21.22.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Feb 2022 21:22:54 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 0/2] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Date: Wed,  9 Feb 2022 23:22:12 -0600
Message-Id: <cover.1644470167.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 10 Feb 2022 05:22:58 -0000

This patch series has been updated to reflect changes suggested by Mihai.
grub_uuidcasecmp() has been completely rewritten to basically a copy of
grub_strncasecmp() which ignores dashes. The rest is the same minus changes
needed due to rebasing onto master.

Glenn

Glenn Washburn (2):
  luks, luks2: Force header.uuid to be NULL terminated
  cryptodisk: Allows UUIDs to be compared in a dash-insensitive manner

 grub-core/disk/cryptodisk.c |  4 ++--
 grub-core/disk/geli.c       |  2 +-
 grub-core/disk/luks.c       | 24 +++++++-----------------
 grub-core/disk/luks2.c      | 18 +++++++-----------
 include/grub/misc.h         | 27 +++++++++++++++++++++++++++
 5 files changed, 44 insertions(+), 31 deletions(-)

-- 
2.27.0


