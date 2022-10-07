Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogn5M-0000hZ-G0
	for mharc-grub-devel@gnu.org; Fri, 07 Oct 2022 09:08:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60746)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ogj48-0003sh-0u
 for grub-devel@gnu.org; Fri, 07 Oct 2022 04:50:49 -0400
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c]:33451)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ogj42-0003Mm-J1
 for grub-devel@gnu.org; Fri, 07 Oct 2022 04:50:41 -0400
Received: by mail-pg1-x52c.google.com with SMTP id f193so4150602pgc.0
 for <grub-devel@gnu.org>; Fri, 07 Oct 2022 01:50:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JN4miwGrMwTAr8vuA+CxQiPVjqHRbd4U4l+JJ7oe008=;
 b=ZF5zkwH9wpWX7+QsDYDbBGcWTKhPFsYOoQcGRRLqcnLBDrFdfmCuIG4fknS/6OAZNr
 FpNV+VRUn3WgjBBJOyLmsWhr7G6FfMdk/Nd513q+/RpFZffNmVVee2aTinnmVhnaxxH9
 PcM79I3P38YV+hUV0B+Tgxc3Tx8dwtlZWGKXUy67TSm0RgIMtpeX5g79uA9LVOG9fqZT
 tT5KmlQJVEDF7xYiISpV9tFxbKlIGFdfr1lG82cwh27pDfnljM/V5cfsCKnESsKgWy8G
 hXz2eXiU5/IfiY/mBMkPo7vTcsEnc9aSIHO+lRXxyJU2agOMW08AS+amdasVRnEIebNV
 2WJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JN4miwGrMwTAr8vuA+CxQiPVjqHRbd4U4l+JJ7oe008=;
 b=g22mziFzxarTHzpTsv9mFRCZsHdhE+L649o/HYGRFMToGToP0iBCSBzNPgd7bVNPlR
 tJbfwm120+0a8EkK5A8Ra1tK4i7KJEgi2mJabPyYjoDHlPAh28dwivpct4McYgHISJ8R
 0o7JhEEGDmXTG5gJr+RMWXON6nRJ9OsNMhO1WHjvnLy0ETJOxLREbRAk7H+yUj6CumIe
 +MQcJpwUvLc5qYCSceQ9/S4Sy7/XcyaEg1uW+bv4w5lADFGt8eXAOZWTaekTQS48OQ9X
 FbHFQBtk21MylBGJY4PBDKu10eNtkwfVEm6uzlDU388no0nlNfLmwVziQyG3SyJ8KDzj
 MS2g==
X-Gm-Message-State: ACrzQf01UlcMOW7PYliipQXgHxwvN6VHY9abi0ZY0LvH0fsgxYYxXd6u
 wPCPYSlfNSpVn1KUznQkypLziG5P0shjcw==
X-Google-Smtp-Source: AMsMyM6q5Id8RNfUKle6kKP+h8Mv3HRaS+qzOoFyX9SqM2KW+3YABX/Qd2QU+2orvOzhRam4I4cJTg==
X-Received: by 2002:a63:f103:0:b0:439:398f:80f8 with SMTP id
 f3-20020a63f103000000b00439398f80f8mr3553474pgi.494.1665132636337; 
 Fri, 07 Oct 2022 01:50:36 -0700 (PDT)
Received: from atishp.ba.rivosinc.com ([66.220.2.162])
 by smtp.gmail.com with ESMTPSA id
 y16-20020a1709027c9000b0017f756563bcsm1010519pll.47.2022.10.07.01.50.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 07 Oct 2022 01:50:36 -0700 (PDT)
From: Atish Patra <atishp@rivosinc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atishp@rivosinc.com>, Ard Biesheuvel <ardb@kernel.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Andreas Schwab <schwab@linux-m68k.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [v5 PATCH 3/3] RISC-V: Use common linux loader
Date: Fri,  7 Oct 2022 01:50:30 -0700
Message-Id: <20221007085030.341045-4-atishp@rivosinc.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20221007085030.341045-1-atishp@rivosinc.com>
References: <20221007085030.341045-1-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=atishp@rivosinc.com; helo=mail-pg1-x52c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 07 Oct 2022 09:07:52 -0400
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
X-List-Received-Date: Fri, 07 Oct 2022 08:50:54 -0000

RISC-V doesn't have to do anything very different from other architectures
to loader EFI stub linux kernel. As a result, just use the common linux
loader instead of defining a RISC-V specific linux loader.

Signed-off-by: Atish Patra <atishp@rivosinc.com>
---
 grub-core/Makefile.core.def    |  4 +--
 grub-core/loader/riscv/linux.c | 59 ----------------------------------
 2 files changed, 2 insertions(+), 61 deletions(-)
 delete mode 100644 grub-core/loader/riscv/linux.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index ce95c76eaffa..d6cb8a673e1b 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1820,8 +1820,8 @@ module = {
   arm_efi = loader/efi/linux.c;
   arm_uboot = loader/arm/linux.c;
   arm64 = loader/efi/linux.c;
-  riscv32 = loader/riscv/linux.c;
-  riscv64 = loader/riscv/linux.c;
+  riscv32 = loader/efi/linux.c;
+  riscv64 = loader/efi/linux.c;
   common = loader/linux.c;
   common = lib/cmdline.c;
   enable = noemu;
diff --git a/grub-core/loader/riscv/linux.c b/grub-core/loader/riscv/linux.c
deleted file mode 100644
index d17c488e118d..000000000000
--- a/grub-core/loader/riscv/linux.c
+++ /dev/null
@@ -1,59 +0,0 @@
-/*
- *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2018  Free Software Foundation, Inc.
- *
- *  GRUB is free software: you can redistribute it and/or modify
- *  it under the terms of the GNU General Public License as published by
- *  the Free Software Foundation, either version 3 of the License, or
- *  (at your option) any later version.
- *
- *  GRUB is distributed in the hope that it will be useful,
- *  but WITHOUT ANY WARRANTY; without even the implied warranty of
- *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- *  GNU General Public License for more details.
- *
- *  You should have received a copy of the GNU General Public License
- *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
- */
-
-#include <grub/command.h>
-#include <grub/dl.h>
-#include <grub/lib/cmdline.h>
-
-GRUB_MOD_LICENSE ("GPLv3+");
-
-static grub_err_t
-grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
-		 int argc __attribute__ ((unused)),
-		 char *argv[] __attribute__ ((unused)))
-{
-  grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_("Linux not supported yet"));
-
-  return grub_errno;
-}
-
-static grub_err_t
-grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
-		int argc __attribute__ ((unused)),
-		char *argv[] __attribute__ ((unused)))
-{
-  grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_("Linux not supported yet"));
-
-  return grub_errno;
-}
-
-static grub_command_t cmd_linux, cmd_initrd;
-
-GRUB_MOD_INIT (linux)
-{
-  cmd_linux = grub_register_command ("linux", grub_cmd_linux, 0,
-				     N_("Load Linux."));
-  cmd_initrd = grub_register_command ("initrd", grub_cmd_initrd, 0,
-				      N_("Load initrd."));
-}
-
-GRUB_MOD_FINI (linux)
-{
-  grub_unregister_command (cmd_linux);
-  grub_unregister_command (cmd_initrd);
-}
-- 
2.25.1


