Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1NJU-0005V9-Fc
	for mharc-grub-devel@gnu.org; Tue, 23 May 2023 04:24:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q1NJS-0005Uh-L2
 for grub-devel@gnu.org; Tue, 23 May 2023 04:24:10 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q1NJQ-0006J6-Qv
 for grub-devel@gnu.org; Tue, 23 May 2023 04:24:10 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 24E4A62F31;
 Tue, 23 May 2023 08:24:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E04CC433EF;
 Tue, 23 May 2023 08:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1684830240;
 bh=PQ6f2uJdcsQcNUrBBC4fraxyB+JP53KAZMkAwFQwalg=;
 h=From:To:Cc:Subject:Date:From;
 b=edV4UsNc5BZXTDX3mi1ChRTTxJT4AvfdJeLBszSniOOfrBRVjAWcq8HO9jNbQ5NAz
 b9zZjRY1eM/pGGovl4JzDf0vgx6HLf0DPPxhx4bY/RYd76oVsYlm7a7F5DhLSXN+K9
 erv9MYdlbtkMjm4B0TDkfBz4U5p/6daf++vh1uJIYhxGaEPNA3gWkpJAXixO0+kb1R
 NVWsLw8b7Ys4nT3ilETBiW1ld3uwz/aukBNY2glY3WbubLuluiUZcto1bE8+iYTUCd
 YwHOGcyoXPuzxsMcOrcE7r5qFz/3wdMCz2Emyva7pZlSG9aTmVtx6wE0DF8jsLKoym
 T5SQXWYvPFY6w==
From: Ard Biesheuvel <ardb@kernel.org>
To: grub-devel@gnu.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 0/5] efi: Implement generic EFI boot for x86
Date: Tue, 23 May 2023 10:23:50 +0200
Message-Id: <20230523082355.690271-1-ardb@kernel.org>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3135; i=ardb@kernel.org;
 h=from:subject; bh=PQ6f2uJdcsQcNUrBBC4fraxyB+JP53KAZMkAwFQwalg=;
 b=owGbwMvMwCFmkMcZplerG8N4Wi2JISWnQmT/l6D4Zv/fu+9P5tjkPGNh9xZ765U5vxjO9i3et
 /lA5+ODHaUsDGIcDLJiiiwCs/++23l6olSt8yxZmDmsTCBDGLg4BWAiaUcZ/mlukw9tmeb8d3ab
 U2KJvKiG6tXq2LvLqub+E1ySGFlxt5vhf05o0wo3s9jwrYn6JYX/+LSX6nY/eytovlxT78n91a+
 YuAA=
X-Developer-Key: i=ardb@kernel.org; a=openpgp;
 fpr=F43D03328115A198C90016883D200E9CA6329909
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 23 May 2023 08:24:10 -0000

Switch the i386-efi and x86_64-efi builds to the generic EFI loader,
which enters the Linux kernel via the EFI stub and provides the initrd
via the LoadFile2 protocol. This unifies x86 with other EFI
architectures, and removes the dependency on the setup header and struct
bootparams.

Do some preparatory cleanup first, so we no longer need to rely on the
MS to SysV calling convention translation code.

Changes since v2:
- rebase onto latest master, which has the Loongarch changes
- retain Itanium support for now
- simplify the fallback logic - attempt to load the image as usual, and
  fallback on failure or if the image does not implement LoadFile2

Changes since v1:
- drop Itanium support, which is a maintenance burden as it shares the
  EFI code with other architectures, but does not have a EFI stub in
  Linux, and there is no way to test whether our changes break the boot
  for it or not;
- enable generic EFI for i386 as well
- wire up the existing x86 code as a fallback for kernels that lack EFI
  stub or LoadFile2 support. This removes the need for additional
  changes to support v5.8 or older kernels.

Cc: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>

Ard Biesheuvel (5):
  efi: Make EFI PXE protocol methods non-callable
  efi: Add calling convention annotation to all prototypes
  efi: Drop all uses of efi_call_XX wrappers
  efi: Remove x86_64 call wrappers
  efi: Use generic EFI loader for x86_64 and i386

 grub-core/Makefile.core.def           |   3 +-
 grub-core/commands/acpi.c             |   8 +-
 grub-core/commands/efi/efitextmode.c  |   8 +-
 grub-core/commands/efi/lsefi.c        |   5 +-
 grub-core/commands/efi/tpm.c          |  21 +-
 grub-core/disk/efi/efidisk.c          |   7 +-
 grub-core/kern/arm/efi/init.c         |  12 +-
 grub-core/kern/efi/efi.c              |  56 +-
 grub-core/kern/efi/init.c             |  15 +-
 grub-core/kern/efi/mm.c               |  17 +-
 grub-core/kern/i386/efi/tsc.c         |   2 +-
 grub-core/kern/ia64/efi/init.c        |  14 +-
 grub-core/kern/loongarch64/efi/init.c |  10 +-
 grub-core/kern/x86_64/efi/callwrap.S  | 129 ----
 grub-core/lib/efi/datetime.c          |   9 +-
 grub-core/lib/efi/halt.c              |   4 +-
 grub-core/lib/efi/relocator.c         |   6 +-
 grub-core/loader/efi/appleloader.c    |   8 +-
 grub-core/loader/efi/chainloader.c    |  20 +-
 grub-core/loader/efi/linux.c          |  40 +-
 grub-core/loader/i386/linux.c         |   8 +
 grub-core/mmap/efi/mmap.c             |  16 +-
 grub-core/net/drivers/efi/efinet.c    |  26 +-
 grub-core/term/efi/console.c          |  29 +-
 grub-core/term/efi/serial.c           |  18 +-
 grub-core/video/efi_gop.c             |  18 +-
 grub-core/video/efi_uga.c             |   8 +-
 include/grub/efi/api.h                | 666 +++++++++-----------
 include/grub/efi/efi.h                |   2 +-
 include/grub/efi/tpm.h                | 149 +++--
 30 files changed, 600 insertions(+), 734 deletions(-)
 delete mode 100644 grub-core/kern/x86_64/efi/callwrap.S

-- 
2.39.2


