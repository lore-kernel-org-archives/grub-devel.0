Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFLrd-0001x1-22
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:08:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLra-0001wl-0D
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:08:55 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLrY-0002bS-HL
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:08:53 -0500
Received: by mail-pf1-x42d.google.com with SMTP id i65so6391649pfc.0
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=27WOrrItFE0eiUCrdaxFK+OyvKY48/AmLddBBUIVL/U=;
 b=p3a25tn3pD6twjxQ2HvpnTXd9IqhxERFMLQDEPzSzycsnp60dei3fR/7h01uthWxnF
 Grza4MnB7O2fjoK0Jq3/Fd/2xXki6+1Dzx5jFZRLNlMoahf5+KFGs0d/zXoyszl+fVsO
 cxtXlofxsEqVcMyBm9zTEsd65a0w/nXN9W4taPC/bWUQCfHt+WupM5YAy5RlFtZc5Hii
 MEvYEVtRZ0UhorfqAmj/9AsAL9YxrQ58DwNRu1VrN3kknlX+nIDzVWNgZesCmywpLauO
 Q/DVVamLkeomqki6gJ7mcXblq3EqKFBmUzSosOTR/eYWwumE1YvMXV8q0hZf7+FHWPfV
 5s5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=27WOrrItFE0eiUCrdaxFK+OyvKY48/AmLddBBUIVL/U=;
 b=5+gwxo4+fiJURMezB/zsKvhFE+vBR4qNWPGr9FW7kAe42BtWl7BrPRVwUg1nirlftL
 ibLLXUWav2YYZ2F1B0DIBWJ8582iR2xlI7U6FUk+R3JrJWWlRoU7RkUDl1lVuw0cU52X
 H9Xua1X0bU/o/ij8G1JLhHd695m8JXyL+zz3bLcSUacvjLhA3KkB0BzPFyGSjguEUl+U
 7x8k7wRobBPqWYdWvMgM4u3oPmk3w0ZBalk0S+a3upCwegLZICKlamzbvyAMKUUP5ZsR
 ztzr3HJeG78UyZvg7DNJiy5otlMMaXPfPfcmthzzh7hgdsrL3U1qcu8nwy0Hhg7Pe1tk
 H6VA==
X-Gm-Message-State: AFqh2kpwM+ph0wLTRhakZ/kVRU2qGqsrgK+oR3NxZcDJ0dpzGWPTFu2u
 mpwT2Mhe7TkKMkEAXGpcRHpdpc4dcUVs67zs
X-Google-Smtp-Source: AMrXdXvcaoSIC2XP5f4a1rtE9HqyCe5citQmSKVZNLU1NNruER2gJIK+PgQdeGq2W0E6QZmy/Yw8OQ==
X-Received: by 2002:a62:b609:0:b0:583:319a:4425 with SMTP id
 j9-20020a62b609000000b00583319a4425mr17884427pff.29.1673384927512; 
 Tue, 10 Jan 2023 13:08:47 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 y24-20020aa79438000000b00574ebfdc721sm8832626pfo.16.2023.01.10.13.08.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:08:46 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/3] Trivial changes
Date: Tue, 10 Jan 2023 15:08:32 -0600
Message-Id: <20230110210835.1246128-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=development@efficientek.com; helo=mail-pf1-x42d.google.com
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
X-List-Received-Date: Tue, 10 Jan 2023 21:08:55 -0000

Some spelling and spacing changes. Feel free to merge together or with other
changes as desired.

Glenn

Glenn Washburn (3):
  misc: Spelling fixes
  misc: Fix spacing
  misc: efi: Fix spacing

 grub-core/disk/loopback.c   |  2 +-
 grub-core/gdb/i386/idt.c    |  2 +-
 grub-core/gdb/i386/signal.c |  2 +-
 include/grub/efi/api.h      | 58 ++++++++++++++++++-------------------
 include/grub/partition.h    |  2 +-
 5 files changed, 33 insertions(+), 33 deletions(-)

-- 
2.34.1


