Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pJ2Ve-0000xq-Uc
	for mharc-grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1pJ2VZ-0000xC-8S
 for grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:25 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1pJ2VX-0007bW-9C
 for grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:25 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 z1-20020a17090a66c100b00226f05b9595so6530784pjl.0
 for <grub-devel@gnu.org>; Fri, 20 Jan 2023 17:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=QZpdLP/50JOplilHV5Jyzty/FCDsQ4gVzangAiUcv8I=;
 b=Y3cMKnOj+yo91zuN30zDuDwbpjiF+/gWfb1tzyHJkNlUM9SrxiKP1xppRxtwHQ4gqY
 GNIE+Hfpjjz3gieDRBg9x9CE5S9ozonLCE6dWfTCZE5ObuIJHeugzU+gqSciWcW5jqBu
 ImXkSxg09WY7SWXMsPSFoVQN3vZefJ8lpJKaTB4zOrCs3jhULt6mByMF6/NepwzRtOph
 k2o0tChqL9VjW8yRXSCqG8KAAhEqLDrgkXAsoztPxaFBtU06bW5eW5/1JeyDeCwVFcXZ
 y/R7R5pfxJpvrudeRXSJ1/eghfTlKHnRiP4EYUe23FDt6e1ONph66ecBQI/YUb6/VbIx
 RXqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=QZpdLP/50JOplilHV5Jyzty/FCDsQ4gVzangAiUcv8I=;
 b=CUYgwr18DwY9zghHCyBypc4JeGe8epzYntlsGHScMwLt5Axtui26rw9AJR/Dd/7S2L
 VPrbGSGbEnRCv3MOI/k8O71+9Mu5UCfFKxhbh/fVpR/QmgKpwGR37V1l+JroxtUn2/Kd
 eiMIX1UxIF9mo6c1rCTUZVyiTJQpBnhUMvwIg33hPapevWBEhts1F95FPbzZTsKEZjAx
 zOca1gKVJn3uNeiC4RvD0Jri59RDyApT9TcL2p3qNqdzjkYfU93FXp98mzT7wf+DV93r
 oplhU25y4IAl46mfBoolW5Dggvu9CRuHXAjSbxznvmM66Di8h63Q95tCyoKF66rVpiTq
 xNaQ==
X-Gm-Message-State: AFqh2kp7Dr1loFOWwCTadUEM5mVjpWnx7py3lHcffbqXD858EmYTyzqZ
 hIknKMBcHbCBBecKyHPnWZ5/AFTNSApFS/CK
X-Google-Smtp-Source: AMrXdXu0OdgxWgCL7TtxxlRTeNMExwAIVJlzCWFb3aA+Vhq86iwbBzPQWm4Jv8qt1tglfJWsVovQvA==
X-Received: by 2002:a17:903:40cc:b0:194:9ae9:8700 with SMTP id
 t12-20020a17090340cc00b001949ae98700mr16438877pld.59.1674263840646; 
 Fri, 20 Jan 2023 17:17:20 -0800 (PST)
Received: from atishp.ba.rivosinc.com ([66.220.2.162])
 by smtp.gmail.com with ESMTPSA id
 ik9-20020a170902ab0900b00183c67844aesm27553174plb.22.2023.01.20.17.17.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Jan 2023 17:17:20 -0800 (PST)
From: Atish Patra <atishp@rivosinc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atishp@rivosinc.com>, Ard Biesheuvel <ardb@kernel.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [v7 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
Date: Fri, 20 Jan 2023 17:17:11 -0800
Message-Id: <20230121011714.1617716-1-atishp@rivosinc.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=atishp@rivosinc.com; helo=mail-pj1-x1036.google.com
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
X-List-Received-Date: Sat, 21 Jan 2023 01:17:27 -0000

This series unifies the linux loader for ARM64 & RISC-V. The linux loader
for ARM64 is pretty much arch independent. Thus, this series just moves
it to the common directory and update the make files.

This series also removes the arch specific kernel image haders for
ARM64 & RISC-V as suggested on v6[1]. I am not quite sure
if there are any issues in removing ARM headers as well. It seems okay
to me after a quick glance. If that's the case, it can be done in a
separate path. 

This series has been tested with OpenSuse image in Qemu for RISC-V.
For ARM64, it has been compile tested only.
It would be good to get more testing on ARM64 and real RISC-V boards as well.

[1] https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00042.html

Sorry for the delay in sending the series. Hopefully, it has not delayed the
grub release plan.

Changes from v6->v7:
1. Rebased on top of the latest upstream.
2. Addressed all the comments on v6.
3. Removed arch specific image header files for ARM64 & RISC-V.

Changes from v5->v6:
1. Rebased on top of Ard's latest LoadFile2 series.

Changes from v4->v5:
1. Removed redundant macros from header file and updated the rv32
   kernel header structure.

Changes from v3->V4:
1. Added all the comments on v3.
2. Dropped LoadFile2 patches as Ard's series[1] updated those patches

Atish Patra (3):
loader: Move arm64 linux loader to common code
efi: Remove arch specific image headers for RISC-V & ARM64
RISC-V: Use common linux loader

grub-core/Makefile.core.def             |  8 ++--
grub-core/commands/file.c               |  8 ++--
grub-core/loader/arm64/xen_boot.c       |  3 +-
grub-core/loader/{arm64 => efi}/linux.c |  1 -
grub-core/loader/riscv/linux.c          | 59 -------------------------
include/grub/arm64/linux.h              | 48 --------------------
include/grub/efi/efi.h                  | 11 ++++-
include/grub/riscv32/linux.h            | 41 -----------------
include/grub/riscv64/linux.h            | 43 ------------------
9 files changed, 19 insertions(+), 203 deletions(-)
rename grub-core/loader/{arm64 => efi}/linux.c (99%)
delete mode 100644 grub-core/loader/riscv/linux.c
delete mode 100644 include/grub/arm64/linux.h
delete mode 100644 include/grub/riscv32/linux.h
delete mode 100644 include/grub/riscv64/linux.h

--
2.25.1


