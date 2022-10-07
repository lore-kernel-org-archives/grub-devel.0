Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogn5L-0000hJ-Jt
	for mharc-grub-devel@gnu.org; Fri, 07 Oct 2022 09:08:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60736)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ogj43-0003sW-M9
 for grub-devel@gnu.org; Fri, 07 Oct 2022 04:50:47 -0400
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436]:41507)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ogj3z-0003MJ-Ne
 for grub-devel@gnu.org; Fri, 07 Oct 2022 04:50:37 -0400
Received: by mail-pf1-x436.google.com with SMTP id g28so4345284pfk.8
 for <grub-devel@gnu.org>; Fri, 07 Oct 2022 01:50:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=JorJvk3IarFjZKc8d3pumEGl4o8R+Un4uuVshFqxsSE=;
 b=5KLDvh/QbXtf04UkrszUWghsFnX00Jcqs/tgaV4VgnN3f3+XaLNMXAklC69ZBpsqhp
 Mgd9hx0rZH4yBvynKk+XOjL0+MuVICAifR0TiJiLrIk+On7nr3TvM4m3nOYwkjD6BFB6
 CIlESyh/k8eeHVsJMNuQmv1RWJ4zvjUDM1pN0lIwHhq8Q3jmOIVjKSS4zcVTsiy0Tqm2
 3MjEVygsAU7ecbUVOmt3kc+h7Hsvp9T9Z/1EnCPpUkPE8sqpvYAGBB+u4XimFRQUt6ks
 VqPxDg3wb3CSEk6EoJ7TFQ4I0lFuc1savHDDbn0kQdpU0+RJgz5ot4asMKk/6Vcp9QyI
 OgEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=JorJvk3IarFjZKc8d3pumEGl4o8R+Un4uuVshFqxsSE=;
 b=aqnYe5DOQApZSNbbmhfoLsF0/tpNz7Bc5TQAZ5Duavo9FNR5JHPjtHeFs7bzwTsrBZ
 lK9FmPF3Z3chtDUOeScjvc4YfKbtBczegwcUb4BBIycXBPcpVG5FREcd/O4I4f9KiRqc
 JA/CDAWTIW58Uv8bQdtKyT9EpDBSGBYykNmjCe7qqGJ2QAL/8FzS5bmXDWpAbiZ1vj5l
 b9nfFenqABNdZOqIAE9l0ldrJ+/DGr8nkNj6TI/goiMObYCaQduz5incG6Iyi4AZy7Ff
 Ry2hpN7CcbV7X6KTbucRF80J59a3otjZhxrkNP4lZdKWw53Ws18Erx1XCVRrOrEOTV+5
 grBg==
X-Gm-Message-State: ACrzQf3akqo1PWjPhHrZr6jwMay6AiRJlGTSomaF6HOfVoZ/QQMfjOnC
 /u5udndmz7g11JVo8uehckhoO81s5TTxHA==
X-Google-Smtp-Source: AMsMyM5amNgIL1ZY2r3fUBwQpoSfj8NjmXaEHC4uuizeVjL9j9KvTkHO/xD/tYLG3AQ4QWk69tV+Ww==
X-Received: by 2002:a63:ef17:0:b0:453:d90f:fb0b with SMTP id
 u23-20020a63ef17000000b00453d90ffb0bmr3539152pgh.11.1665132633796; 
 Fri, 07 Oct 2022 01:50:33 -0700 (PDT)
Received: from atishp.ba.rivosinc.com ([66.220.2.162])
 by smtp.gmail.com with ESMTPSA id
 y16-20020a1709027c9000b0017f756563bcsm1010519pll.47.2022.10.07.01.50.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 07 Oct 2022 01:50:33 -0700 (PDT)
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
Subject: [v5 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
Date: Fri,  7 Oct 2022 01:50:27 -0700
Message-Id: <20221007085030.341045-1-atishp@rivosinc.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=atishp@rivosinc.com; helo=mail-pf1-x436.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 07 Oct 2022 09:07:51 -0400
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
X-List-Received-Date: Fri, 07 Oct 2022 08:50:53 -0000
X-List-Received-Date: Fri, 07 Oct 2022 08:50:53 -0000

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

Changes from v4->v5:
1. Removed redundant macros from header file and updated the rv32
   kernel header structure.

Changes from v3->V4:
1. Added all the comments on v3.
2. Dropped LoadFile2 patches as Ard's series[1] updated those patches

[1] https://lists.gnu.org/archive/html/grub-devel/2022-09/msg00057.html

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


