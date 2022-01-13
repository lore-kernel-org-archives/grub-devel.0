Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n7qyq-0000MV-3G
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2022 22:40:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37062)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7qym-0000MA-Hx
 for grub-devel@gnu.org; Wed, 12 Jan 2022 22:40:50 -0500
Received: from [2607:f8b0:4864:20::82d] (port=35699
 helo=mail-qt1-x82d.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7qyk-0007Nm-1M
 for grub-devel@gnu.org; Wed, 12 Jan 2022 22:40:48 -0500
Received: by mail-qt1-x82d.google.com with SMTP id c10so5619202qte.2
 for <grub-devel@gnu.org>; Wed, 12 Jan 2022 19:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=MWo0F0stK5VDbFSBSr31Hcq/rgtVABLutfBFsdO5tVk=;
 b=k8WG6Z64+I0PUiYjrvQPcU7rVtky83Dy804WP5GbrFACEIvruUfgrZI15xopgJ9UNf
 SpZ24YBPQ9IPqpTIzMxNt5QNG0eyFsntIBoIS47OvnMNJEFe1Q87bI+srwEGBhtoE1WS
 Bo0w/x8LMjpkN1HFowlFyKCofmc8wF90RbJ5oWAmPdji7zwnmyMsWNydD7aVCesnH7D9
 g3AbtTKDYed1BvYBvRWbRdCBHhjc9l8MnRsz+UvbSy4tR1meaNNA8EZNHAm5or1KpPVU
 X0U0SFgJq2g2O6TZiw2Rb1dY4x1tRrKmUZaQ2aPROMUEORaEua0TQyxjrGv3Szxu9GLF
 g7Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=MWo0F0stK5VDbFSBSr31Hcq/rgtVABLutfBFsdO5tVk=;
 b=7OeH2hMJZ7C2e5+sG3Dhyl/CSwvowgtIvIrj0L1qxe/kv9X39BtuFn/YDoB/hTfvc3
 BpIg2s6KH0uPtO19rs5hiXi2myL8l/TWsfbP7NtmITQojAgwDApTaVE3CfIne5bkiliC
 w6UH2ZYMqxGAVJVOwi7m2USn0hdplnbDyuqpZEUVPrBY92bIdliNtpZ4qeYnFE2ySnw+
 sdLrebwoE5UnZAtIlNh6bIKuqCH8wfstekvS6YRZNaJud3vqS+53BaTPjrGQZCehQUYi
 dcx9g8+OkGtM5qj08zIm+cJrpicTb+cefypikZ39YmZRwNqwFA8K35aUqQoAag+wbY+J
 WPVw==
X-Gm-Message-State: AOAM530RU34XnhepPGdC4K4yKBHahmMYPsJQ9dpMOt1iuPY4hDDQFk/t
 veuVo/uyCdXUjQ3g7U20WoSmp7iGFRVzDg==
X-Google-Smtp-Source: ABdhPJy+6vkZ6EGsOifbnXGvGf1QF0EpNrrQNPZm3rbBn4qnFuLb52QvdSDP5xLN1qMdwcx9cBU3Yw==
X-Received: by 2002:a05:622a:1790:: with SMTP id
 s16mr2210541qtk.102.1642045244232; 
 Wed, 12 Jan 2022 19:40:44 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id y15sm1159452qko.74.2022.01.12.19.40.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jan 2022 19:40:43 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Make build more robust
Date: Wed, 12 Jan 2022 21:40:19 -0600
Message-Id: <cover.1642044782.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82d
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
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
X-List-Received-Date: Thu, 13 Jan 2022 03:40:50 -0000

I've found these two patches to be necessary under certain build conditions
that I've not been able to narrow down to a specific cause. I suspect it is
related to the values of some build environment variables (like *CFLAGS).
Either way, these patches allow a successful build finishes without error
and where the test suite succeeds. So I believe these patches are allowing
a usable build. Under normal conditions, these changes should be superflous
and thus not affect the build process.

Glenn

Glenn Washburn (2):
  gentpl.py: Fix issue where sometimes marker files have CPP defines
  Makefile: Only look for @MARKER@ at the start of a line when
    generating libgrub_a_init.lst

 Makefile.am | 4 ++--
 gentpl.py   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

-- 
2.27.0


