Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pJ2Vf-0000xu-3O
	for mharc-grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1pJ2Vb-0000xR-D7
 for grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:28 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1pJ2VY-0007br-Qi
 for grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:26 -0500
Received: by mail-pj1-x102b.google.com with SMTP id dw9so7132471pjb.5
 for <grub-devel@gnu.org>; Fri, 20 Jan 2023 17:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mg99SJGLXxZHxjMnOaxGXZ9pHXLbkDJSPUFfX7kLs4E=;
 b=6em5qfd0SMFtaoOUPV4ExRvoAh3zpUuIOopWbV2EdUI5TcWYRKYbz2WQOd2Q57bbgS
 wQCaxuc58aWRMrxybwcmBVMFK7P2f+s5kxnPeoxVIn8fznwhyQniOzpH+brRcLXiUvLP
 uJuQk3Bbbl+NLde9CyHDNeTl5naFGYug/D/sl5VArJ7FcxsabkRwj56DKymmDZrWGyvv
 sADQyr4qm0gezjgNjIn9AwIf58yanuH3dzLdykmBCGAZ96p398TabSDrKTK1pDjf/7Mh
 FY6yn/uuaHV2qDZGwtAPfw7gSJg85+/dvguvReuLwpotrIPFde//Vzbl5/ithf/Vpvus
 MWpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mg99SJGLXxZHxjMnOaxGXZ9pHXLbkDJSPUFfX7kLs4E=;
 b=OcBPIwCQHaYJMruI3YYETsd2t7ThEIJUV3oA4+F/qzuWy+ilhPDsGF/rjP7O4H5/Jg
 vJzHNLR7hQLkoLkRl+YbR7HnbfrXDUJPNEtnm8o7jGWI3rlUQQLJZtBaguMV26PRgBiQ
 DgpfU7L8fXCEo2LDvtOK7Nngg84aw0joE4yBsn8sY4Qm+CpMFcGSlUaphQ+rMP0Wu98i
 +ZsZFMT7qs0mrxGBMQ7BIYU8ZpWupFXX9oEnwd05jnBFCbk7LXC4l1PDEhsj2axa8q3h
 q++rFqejgFLZ8rRaJ38U135u9l7kRxqfgBT4YZ1h+yFzMYZM18050Euu+UlwR97K2s2n
 dsxA==
X-Gm-Message-State: AFqh2krmmA6ivZOVZFJUr8HN2Z8vZTfROEzJcFwv35noR3K3r9/hgebM
 nL15NmbgXhRKFuIyPP/x6xh7lw20Hij/SIwH
X-Google-Smtp-Source: AMrXdXutOuyeyGlS4HbIEtoSM5yjuZ3ZhZvmW2368gHsAFsgyVxDnyO1i3Hcko3UrnbLqifoRgS8EQ==
X-Received: by 2002:a17:902:e745:b0:194:796b:52d5 with SMTP id
 p5-20020a170902e74500b00194796b52d5mr20799284plf.5.1674263843308; 
 Fri, 20 Jan 2023 17:17:23 -0800 (PST)
Received: from atishp.ba.rivosinc.com ([66.220.2.162])
 by smtp.gmail.com with ESMTPSA id
 ik9-20020a170902ab0900b00183c67844aesm27553174plb.22.2023.01.20.17.17.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Jan 2023 17:17:23 -0800 (PST)
From: Atish Patra <atishp@rivosinc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atishp@rivosinc.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Ard Biesheuvel <ardb@kernel.org>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [v7 PATCH 3/3] RISC-V: Use common linux loader
Date: Fri, 20 Jan 2023 17:17:14 -0800
Message-Id: <20230121011714.1617716-4-atishp@rivosinc.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20230121011714.1617716-1-atishp@rivosinc.com>
References: <20230121011714.1617716-1-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=atishp@rivosinc.com; helo=mail-pj1-x102b.google.com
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
X-List-Received-Date: Sat, 21 Jan 2023 01:17:29 -0000

RISC-V doesn't have to do anything very different from other architectures
to loader EFI stub linux kernel. As a result, just use the common linux
loader instead of defining a RISC-V specific linux loader.

Signed-off-by: Atish Patra <atishp@rivosinc.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/Makefile.core.def    |  4 +--
 grub-core/loader/riscv/linux.c | 59 ----------------------------------
 2 files changed, 2 insertions(+), 61 deletions(-)
 delete mode 100644 grub-core/loader/riscv/linux.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 3ec0e7b..5446099 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1829,8 +1829,8 @@ module = {
   arm_efi = loader/efi/linux.c;
   arm_uboot = loader/arm/linux.c;
   arm64 = loader/efi/linux.c;
-  riscv32 = loader/riscv/linux.c;
-  riscv64 = loader/riscv/linux.c;
+  riscv32 = loader/efi/linux.c;
+  riscv64 = loader/efi/linux.c;
   emu = loader/emu/linux.c;
   common = loader/linux.c;
   common = lib/cmdline.c;
diff --git a/grub-core/loader/riscv/linux.c b/grub-core/loader/riscv/linux.c
deleted file mode 100644
index d17c488..0000000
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


