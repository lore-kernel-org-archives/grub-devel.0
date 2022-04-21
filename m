Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhPJ1-0004cq-RN
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42576)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPIz-0004at-RU
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:37 -0400
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634]:41653)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPIx-0005bm-SJ
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:37 -0400
Received: by mail-pl1-x634.google.com with SMTP id s14so3808278plk.8
 for <grub-devel@gnu.org>; Wed, 20 Apr 2022 22:24:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=RP9fNsfvj/O0dcBLHU0ZtDxJ0xLBh29dhOU41+O+tCk=;
 b=f++awW+l1VG3rQTirekRqUmaFkRHoeaDRHQ79ibtUQoa/r1OF2nRQdFaHZfyVbeN+L
 a8xP2M+bGU6ANFTQs5C5LyR2PelrxqpYvEy43zlE45nrDT4Me+h7reuhUYYf6K0Hz4/V
 Kc9lbLhlgs41RXR5qo6fxi/OOPFgqgy5fS8LU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=RP9fNsfvj/O0dcBLHU0ZtDxJ0xLBh29dhOU41+O+tCk=;
 b=GJ+gEQRRwNigvYkYYOuHY50NfwyljfBPX2ftA7JclS5r6LhiQ9U2yOzgANgsDqBmK9
 xCrWVdjMSO7LKHqUqscrmai05H/v3euF3YfzrZ0VlU/Ar7Vsk1NxbeBSIZush+FOrA36
 0VOqB+WOXonpgo4lW7X91ZyRQcQ5vVmp6Un015QW+1UbXv9qdzuGezGqnf8opXgTX5GZ
 hGwEdU2rmeXWImHq9JBAzXGj6mqeJqZ5d217ePwfYg7K2aWUCSPlJ5rL4WupJIvl7MpL
 DnWFoNoChKeDkB0pYGOUsa0nMT8IeYDzAQt+YKpaukjiBBI97/hYzr+lnieW0RGs3+fy
 uLbg==
X-Gm-Message-State: AOAM531KHic6YWNEUlliBtmJrJrx8SvYGeQhnMHEJoCYxSzcpew3+SzK
 9DUcJ2+FrtnA0HAbsOscvB9heXXSimNdLQ==
X-Google-Smtp-Source: ABdhPJykKim5ixZdvePJ8PL+8q8fQBu4glzXdz0EjW0pLUidfO2BOIcFfqoXXX6yjlS3ajee3iw47A==
X-Received: by 2002:a17:902:f605:b0:14f:5d75:4fb0 with SMTP id
 n5-20020a170902f60500b0014f5d754fb0mr24077662plg.101.1650518673872; 
 Wed, 20 Apr 2022 22:24:33 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 r19-20020a17090b051300b001cd4989ff5esm1055654pjz.37.2022.04.20.22.24.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Apr 2022 22:24:33 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH v3 00/15] Dynamic allocation of memory regions and IBM vTPM v2
Date: Thu, 21 Apr 2022 15:24:12 +1000
Message-Id: <20220421052427.1389987-1-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=dja@axtens.net; helo=mail-pl1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 21 Apr 2022 05:24:38 -0000

Hi,

This is a small update to v2
(https://lists.gnu.org/archive/html/grub-devel/2022-03/msg00242.html)

Changes since v2:

 - A fix to patch 11 that does IBM CAS, as it turns out my old approach
   caused some more extreme configurations to fail to boot. Oops.
 - Code style fixes (tabs vs spaces).
 - Add Daniel's R-Bs.

This series is also available on github.com/daxtens/grub branch
memrework+vtpm-202204

The v2 cover letter:

This is, at long last, an updated version of my series extending Patrick's
dynamic memory regions to ieee1275.

Noteworthy changes:

 - reworked debug prints as grub_dprintfs. Folded the ieee1275 ones into the
   ieee1275 patches.

 - reworked the ieee1275 runtime memory claiming to be more resilient and better
   documented.

 - fixed comment style and hopefully addressed all other change requests.

 - grub will now try asking for contiguous memory and then, if that fails, for
   discontiguous memory - in case region merging with the discontiguous memory
   is sufficient to allow the eventual allocation to succeed.

 - The ieee1275 code agressively rounds up the size of the region for a dynamic
   allocation - it will now retry with a more precise size if the larger
   allocation fails.

The memtool module is included as an RFC only and will require more work, as
discussed in the patch.

I've also included Stefan's vTPM patch - Stefan kindly tested that his patch
worked with my memory rework series. I have added his tested-by to relevant
Power-specific patches only.

Kind regards,
Daniel

Daniel Axtens (8):
  grub-shell: only pass SeaBIOS fw_opt in for x86 BIOS platforms
  mm: assert that we preserve header vs region alignment
  mm: when adding a region, merge with region after as well as before
  mm: debug support for region operations
  ieee1275: request memory with ibm,client-architecture-support
  ieee1275: drop len -= 1 quirk in heap_init
  ieee1275: support runtime memory claiming
  [RFC] Add memtool module with memory allocation stress-test

Patrick Steinhardt (6):
  mm: Drop unused unloading of modules on OOM
  mm: Allow dynamically requesting additional memory regions
  efi: mm: Always request a fixed number of pages on init
  efi: mm: Extract function to add memory regions
  efi: mm: Pass up errors from `add_memory_regions ()`
  efi: mm: Implement runtime addition of pages

Stefan Berger (1):
  ibmvtpm: Add support for trusted boot using a vTPM 2.0

 docs/grub-dev.texi                    |   7 +-
 docs/grub.texi                        |   3 +-
 grub-core/Makefile.core.def           |  12 +
 grub-core/commands/ieee1275/ibmvtpm.c | 152 ++++++++++
 grub-core/commands/memtools.c         | 155 ++++++++++
 grub-core/kern/dl.c                   |  20 --
 grub-core/kern/efi/mm.c               |  83 +++---
 grub-core/kern/ieee1275/cmain.c       |   3 +
 grub-core/kern/ieee1275/init.c        | 410 +++++++++++++++++++++++++-
 grub-core/kern/mm.c                   | 178 +++++++----
 include/grub/dl.h                     |   1 -
 include/grub/ieee1275/ieee1275.h      |  11 +
 include/grub/mm.h                     |  16 +
 include/grub/mm_private.h             |  23 ++
 tests/util/grub-shell.in              |   6 +-
 15 files changed, 942 insertions(+), 138 deletions(-)
 create mode 100644 grub-core/commands/ieee1275/ibmvtpm.c
 create mode 100644 grub-core/commands/memtools.c

-- 
2.32.0


