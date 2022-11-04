Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1or64u-00040m-G2
	for mharc-grub-devel@gnu.org; Fri, 04 Nov 2022 19:26:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1or64p-00040A-FD
 for grub-devel@gnu.org; Fri, 04 Nov 2022 19:26:19 -0400
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1or64n-0008Gn-Ib
 for grub-devel@gnu.org; Fri, 04 Nov 2022 19:26:19 -0400
Received: by mail-pl1-x62c.google.com with SMTP id p21so6223854plr.7
 for <grub-devel@gnu.org>; Fri, 04 Nov 2022 16:26:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=v+q9YOkSdfMtcGIZrv3UaHCvez0c8eN0rxG8+QqT9o4=;
 b=fMVi7x7C1RVTeq4MWoOHhsqEq+p2oLBKrr8yObYI2x18Mkb/FTy8J3k8J2+KUk1VW4
 /tgTDiw56NQWLe+msEicTr4VmivjEd02vdp0DqU94n+fSapelJGqwLnJbToK333PWjSs
 u2x9SVz798wO/Ju6Yq7t8qqWSMGzkhEYDNcdJc0LPcXjwDP6bYhWqTrJG0dm6d18HmmV
 tj6bEFxyWbIsKAKkAk0GRQl5FcRwtVJ/y9KgqOyPIlF8A++mWfuCY0HilYMsevmURkHF
 BxahC1RmxoO74hmP8YGoZFBAe4I9vxfushg7pndj434t4lwXru6t5axlwY1N9vajP7rw
 iFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=v+q9YOkSdfMtcGIZrv3UaHCvez0c8eN0rxG8+QqT9o4=;
 b=04Q4HA1phts0eZ7cg3ncs/D3WLFeO5RVbfbois8KCELTmq8W5Q2rvw6JSmEdtIEdfZ
 387PbLQADsmpC+sichNmSnifwun5VeCSbbPZs8Vgkh3qPKLrhUHhMbBfg259hxNcSE8W
 zH5rwlpF/D7PYPQkfjIz2MKSecZqcN1RX6pS3fFJaiJ2VOwORMfjCL+JrYkvKX5I6bPR
 Hy2CtIcBtYpg16wbmGGXkRw0DzbyXES4S3033wokcHfWFbc5wvKqU69pIm/edekUTyWg
 agFRS9l9geEdsZGS0orOuFd5aQJFgQ15aoAECJ8dmLOgNgYS9EA2ltF0tU4qdhGyyLwn
 W2sg==
X-Gm-Message-State: ACrzQf2JbtiJ5LSk0RaAjQkDdIQOkMJRtaW+GDnQ7iXsf9Z/Ucoal/NA
 cox9wNv949AbMS09cGRJSY3pIL/qY32bZw==
X-Google-Smtp-Source: AMsMyM5GrfN7cbK5pGIkoXHrlXkjvcjI2/8K6Vq1E0xfuKZ1vRstRoLrJoiWGPJ7nGK6HDIK7birig==
X-Received: by 2002:a17:90a:cb96:b0:213:1dc2:b1de with SMTP id
 a22-20020a17090acb9600b002131dc2b1demr54743195pju.21.1667604374502; 
 Fri, 04 Nov 2022 16:26:14 -0700 (PDT)
Received: from atishp.ba.rivosinc.com ([66.220.2.162])
 by smtp.gmail.com with ESMTPSA id
 k1-20020a170902760100b00186abb95bfdsm296198pll.25.2022.11.04.16.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Nov 2022 16:26:14 -0700 (PDT)
From: Atish Patra <atishp@rivosinc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atishp@rivosinc.com>, Ard Biesheuvel <ardb@kernel.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [v6 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
Date: Fri,  4 Nov 2022 16:26:04 -0700
Message-Id: <20221104232607.1938285-1-atishp@rivosinc.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=atishp@rivosinc.com; helo=mail-pl1-x62c.google.com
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
X-List-Received-Date: Fri, 04 Nov 2022 23:26:19 -0000

This series unifies the linux loader for ARM64 & RISC-V. The linux loader
for ARM64 is pretty much arch independent. Thus, this series just moves
it to the common directory and update the make files.

This series is rebased on top of Ard's LoadFile2 series[1].

The unification effort was a little mess and I was to blame :(.
I started the effort but couldn't follow up after. Nikita picked it up
and rebased all the patches along with LoadFile2.

However, Nikita did not follow up after v3 as well. Ard revised his
LoadFile2 series few weeks back. As the ocotober deadline for next grub
release is closing, I decided to rebase the patches so that RISC-V support
can be officially part of the release. Sorry for the mess/confusion.

This series has been tested with OpenSuse image in Qemu. It would be good
to get more testing on ARM64 and real RISC-V boards as well.

Changes from v5->v6:
1. Rebased on top of Ard's latest LoadFile2 series.

Changes from v4->v5:
1. Removed redundant macros from header file and updated the rv32
   kernel header structure.

Changes from v3->V4:
1. Added all the comments on v3.
2. Dropped LoadFile2 patches as Ard's series[1] updated those patches

[1] https://lists.gnu.org/archive/html/grub-devel/2022-10/msg00093.html

Atish Patra (3):
loader: Move arm64 linux loader to common code
RISC-V: Update image header
RISC-V: Use common linux loader

grub-core/Makefile.core.def             |  8 ++--
grub-core/loader/{arm64 => efi}/linux.c |  0
grub-core/loader/riscv/linux.c          | 59 -------------------------
include/grub/riscv32/linux.h            | 19 ++++----
include/grub/riscv64/linux.h            | 19 ++++----
5 files changed, 25 insertions(+), 80 deletions(-)
rename grub-core/loader/{arm64 => efi}/linux.c (100%)
delete mode 100644 grub-core/loader/riscv/linux.c

--
2.25.1


