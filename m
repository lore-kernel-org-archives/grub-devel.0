Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pJ2Vg-0000yN-3v
	for mharc-grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1pJ2VY-0000x8-WE
 for grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:25 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1pJ2VX-0007bd-9T
 for grub-devel@gnu.org; Fri, 20 Jan 2023 20:17:24 -0500
Received: by mail-pl1-x634.google.com with SMTP id jl3so6770093plb.8
 for <grub-devel@gnu.org>; Fri, 20 Jan 2023 17:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UQfFi6Nlh+7/5nn8QOsx2wMotCE8yn1BahOrWlSvqDc=;
 b=TFPJO4zHoNwV5QpSZcUoC/PVOMwafq3yymUz60H6KL/TivR8uC/H0LtmwAWiBzvupQ
 fj70TOeH0EXDFHOmPToHJVVVnGjKixYhcz1I57vpq20CDWVDU2/iB46+r247YZy67aKR
 L+Pn9Sv2OPKNaj1jvqlRME6URxFI6NE9zv2JukB48BNKxZfBG4MaMgX58Jc+wE3RvOZC
 I/QaixzEtbB3rtEfFUHfJttCkmp++c6t7A8+OahqENbrtGOSlrOe0d38Mk8AphGyQhH1
 FboaYD8E8sbrMhztplgnxYSR0GHj9fdLWW26VuVB4oVFU/W5ESoaLyCNkbteVA5pAKux
 m4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UQfFi6Nlh+7/5nn8QOsx2wMotCE8yn1BahOrWlSvqDc=;
 b=bcQSu6YF0M7hpHoI8k6pTPuhhbwvK89ONkl2D1NNAvkdYrJslt9KERC0vf3czi72FC
 EXJPWFTRtoeEA1RiX7u5q/7XYQd67uM5cw3bEPHuIjscLoXTZuZW4QZ5i48cQ9F0ojEg
 HLvsRGLScAOKi6RZn8XAbfxQ4RGLE9JvJTeiZf5ntVDvViWSlM8oJRe/uMFeJ/xsks6m
 2Q2WU9JYMxOY7ieTDXLCdwkKjIFtcjM4mI4XMg+8s/x+QqYiInPxvwfnl3225mb1TALy
 eI8egO8SoBxJ1BDx0bc0BFtPXYCUiia/Ed4hPQGBzFmARjtZ0yHYUKvVqA0zZhOFi/5E
 xhdg==
X-Gm-Message-State: AFqh2krn+J5A05SsTPbGU3gPZvj9Iohh3j5V6Ho52L2N4QmQdqRfdZjI
 tRKIuajtguwRPsWEYO7EEMldKzrhNOLyPC2g
X-Google-Smtp-Source: AMrXdXsZ6B1QbMyKZvvrs73rnqU4WUM7Bie8QQtt7+xM03zLZSkTrG/4lTzS1/Jet+Rkxe81gRDK1A==
X-Received: by 2002:a17:902:f786:b0:192:c426:d83f with SMTP id
 q6-20020a170902f78600b00192c426d83fmr21447760pln.64.1674263841569; 
 Fri, 20 Jan 2023 17:17:21 -0800 (PST)
Received: from atishp.ba.rivosinc.com ([66.220.2.162])
 by smtp.gmail.com with ESMTPSA id
 ik9-20020a170902ab0900b00183c67844aesm27553174plb.22.2023.01.20.17.17.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Jan 2023 17:17:21 -0800 (PST)
From: Atish Patra <atishp@rivosinc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atishp@rivosinc.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Ard Biesheuvel <ardb@kernel.org>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [v7 PATCH 1/3] loader: Move arm64 linux loader to common code
Date: Fri, 20 Jan 2023 17:17:12 -0800
Message-Id: <20230121011714.1617716-2-atishp@rivosinc.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20230121011714.1617716-1-atishp@rivosinc.com>
References: <20230121011714.1617716-1-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=atishp@rivosinc.com; helo=mail-pl1-x634.google.com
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

ARM64 linux loader code is written in such a way that it can be reused
across different architectures without much change. Move it to common
code so that RISC-V doesn't have to define a separate loader.

Signed-off-by: Atish Patra <atishp@rivosinc.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/Makefile.core.def             | 4 ++--
 grub-core/loader/{arm64 => efi}/linux.c | 0
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename grub-core/loader/{arm64 => efi}/linux.c (100%)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 71093a1..3ec0e7b 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1826,9 +1826,9 @@ module = {
   sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
   ia64_efi = loader/ia64/efi/linux.c;
   arm_coreboot = loader/arm/linux.c;
-  arm_efi = loader/arm64/linux.c;
+  arm_efi = loader/efi/linux.c;
   arm_uboot = loader/arm/linux.c;
-  arm64 = loader/arm64/linux.c;
+  arm64 = loader/efi/linux.c;
   riscv32 = loader/riscv/linux.c;
   riscv64 = loader/riscv/linux.c;
   emu = loader/emu/linux.c;
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/efi/linux.c
similarity index 100%
rename from grub-core/loader/arm64/linux.c
rename to grub-core/loader/efi/linux.c
-- 
2.25.1


