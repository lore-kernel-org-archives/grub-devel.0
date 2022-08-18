Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oOgtz-0004w7-Oe
	for mharc-grub-devel@gnu.org; Thu, 18 Aug 2022 10:53:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39292)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oOgtu-0004r8-T6
 for grub-devel@gnu.org; Thu, 18 Aug 2022 10:53:39 -0400
Received: from ams.source.kernel.org ([2604:1380:4601:e00::1]:51164)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oOgtp-0001FT-FQ
 for grub-devel@gnu.org; Thu, 18 Aug 2022 10:53:38 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 402FBB821C6;
 Thu, 18 Aug 2022 14:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3258C433D7;
 Thu, 18 Aug 2022 14:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1660834409;
 bh=UUvKXR2cO27YDKET1AyG/i9gzYw04CdLto0thocEz2Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Z9mn1KCQs67912jWH/obos476sa8UOjQ8H7WHjAdBrdx2W0TL+bf3sb/bxf7TXHvA
 DHmyy+odkT5bNM+kgXsjLeRGQ5dI1YS7UX4jMcNz7ZnAlU5/0EaXxeGr5OW6RdGkTL
 8a9uH5VJ4sZsTYoxJvITIP6kOrm2okOBspXoePmfE8fcaO+7mtDEhTySKiBk6+Xl1z
 bpDWIT+g9xS+tdHwya0RuoPFAV0QqVWFhL9WaCGgA17Drlwg8Hj8/bAqpxR8pg2EkH
 levVJZxdMajImLGxhJ1C4dhm1kbL/6BFB4mT5dYTDk5e5G3d5aCXltu/Hb71Kaq8wu
 JcJEsn2VRNW2Q==
From: Ard Biesheuvel <ardb@kernel.org>
To: grub-devel@gnu.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Huacai Chen <chenhuacai@loongson.cn>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>
Subject: [PATCH v3 3/8] arm64/linux: Remove magic number header field check
Date: Thu, 18 Aug 2022 16:51:30 +0200
Message-Id: <20220818145135.2208251-4-ardb@kernel.org>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20220818145135.2208251-1-ardb@kernel.org>
References: <20220818145135.2208251-1-ardb@kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2374; i=ardb@kernel.org;
 h=from:subject; bh=UUvKXR2cO27YDKET1AyG/i9gzYw04CdLto0thocEz2Y=;
 b=owEB7QES/pANAwAKAcNPIjmS2Y8kAcsmYgBi/lHpS2E/1h05DNgErqGpeX5fGPw91TcV1H2M0xeP
 qWzAX1OJAbMEAAEKAB0WIQT72WJ8QGnJQhU3VynDTyI5ktmPJAUCYv5R6QAKCRDDTyI5ktmPJA3wC/
 9IUGOvLvCyeEDNlMvDV8sR/0oc332LqhCuuZiytBXP2XhREvLnnHm4DUBoEPdexizEGkBQLeSIJMSP
 ZhuQqP9wkhETZVv2/+aczzeEuHNp75QE2pH8UkQX3fcIpnm2gcT9ibfJeMnaY01fjzuN3rrRZA4FZI
 MAAC6li8MK/90YUvA5Ah5vit4f8fAk/wbrxBvSssLmT7vminpSMNMGa/XsIBeWYwYqmML+yX8XusqH
 dSpMEQprSAHd9HYUzpz3MFbQ18Mfl/IXW4Rxqk97nt4JCiL6B0ppmfAX5EEyLu/QOKUnh6hn4GwfWB
 7XDaHHCT/GO4HsnIk6gUPCDuotjR4y84AnIyluIIQl1pTnOCZjjmwPpDM3ceW2Q+Gp+Vz1MRPwpgQu
 cTOknOZucy/NhT/SoABN8DL3s9n99fc2lS/TfPcX42qxpJpDpL/GJsxuwwrQfVGAb4YALYz2lw5UTF
 hHjPoBr6PUGqvFuXeayX9nmZofZ/HVE1YrArkdDXpFVIg=
X-Developer-Key: i=ardb@kernel.org; a=openpgp;
 fpr=F43D03328115A198C90016883D200E9CA6329909
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2604:1380:4601:e00::1;
 envelope-from=ardb@kernel.org; helo=ams.source.kernel.org
X-Spam_score_int: -71
X-Spam_score: -7.2
X-Spam_bar: -------
X-Spam_report: (-7.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 18 Aug 2022 14:53:39 -0000

The 'ARM\x64' magic number in the file header identifies an image as one
that implements the bare metal boot protocol, allowing the loader to
simply move the file to a suitably aligned address in memory, with
sufficient headroom for the trailing .bss segment (the required memory
size is described in the header as well).

Note of this matters for GRUB, as it only supports EFI boot. EFI does
not care about this magic number, and nor should GRUB: this prevents us
from booting other PE linux images, such as the generic EFI zboot
decompressor, which is a pure PE/COFF image, and does not implement the
bare metal boot protocol.

So drop the magic number check.

Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
---
 grub-core/loader/arm64/linux.c | 3 ---
 include/grub/arm/linux.h       | 1 -
 include/grub/arm64/linux.h     | 1 -
 3 files changed, 5 deletions(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index aed7a200b848..b5b559c236e0 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -51,9 +51,6 @@ static grub_addr_t initrd_end;
 grub_err_t
 grub_arch_efi_linux_check_image (struct linux_arch_kernel_header * lh)
 {
-  if (lh->magic != GRUB_LINUX_ARMXX_MAGIC_SIGNATURE)
-    return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
-
   if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
     return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
 		       N_("plain image kernel not supported - rebuild with CONFIG_(U)EFI_STUB enabled"));
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index bcd5a7eb186e..bfab334dd87f 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -35,7 +35,6 @@ struct linux_arm_kernel_header {
 };
 
 #if defined(__arm__)
-# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
 # define linux_arch_kernel_header linux_arm_kernel_header
 #endif
 
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
index 7e22b4ab6990..96f1494e05a2 100644
--- a/include/grub/arm64/linux.h
+++ b/include/grub/arm64/linux.h
@@ -39,7 +39,6 @@ struct linux_arm64_kernel_header
 };
 
 #if defined(__aarch64__)
-# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM64_MAGIC_SIGNATURE
 # define linux_arch_kernel_header linux_arm64_kernel_header
 #endif
 
-- 
2.35.1


