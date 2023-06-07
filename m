Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6nhc-0000kY-UG
	for mharc-grub-devel@gnu.org; Wed, 07 Jun 2023 03:35:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1q6nhY-0000jG-4V
 for grub-devel@gnu.org; Wed, 07 Jun 2023 03:35:28 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1q6nhV-0001AP-Qj
 for grub-devel@gnu.org; Wed, 07 Jun 2023 03:35:27 -0400
Received: from loongson.cn (unknown [10.40.24.15])
 by gateway (Coremail) with SMTP id _____8AxW+o4M4Bk5w4AAA--.202S3;
 Wed, 07 Jun 2023 15:35:20 +0800 (CST)
Received: from loongson-pc.loongson.cn (unknown [10.40.24.15])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Bx+OQvM4BkBQUEAA--.14874S5; 
 Wed, 07 Jun 2023 15:35:20 +0800 (CST)
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: grub-devel@gnu.org
Cc: git@xen0n.name, chenhuacai@kernel.org, Xiaotian Wu <wuxiaotian@loongson.cn>
Subject: [PATCH v2 3/5] loongarch: Rename function names
Date: Wed,  7 Jun 2023 15:34:55 +0800
Message-Id: <20230607073456.32648-4-wuxiaotian@loongson.cn>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20230607073456.32648-1-wuxiaotian@loongson.cn>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8Bx+OQvM4BkBQUEAA--.14874S5
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAPCGR-IgAHRwARsu
X-Coremail-Antispam: 1Uk129KBj93XoWxGFy7AF13Aw1DGw1DXr4kKrX_yoWrWFWUpr
 Wavrn3Kw48XF9rJF1kAFZ8Xr4DZwsrWrWaq3W3Kw1Fkr40vr97Zr1fJryIvF47uw12yFy0
 vF47GrW8Z3Z7XrcCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
 67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
 Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
 6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
 vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
 42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
 kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j8CztUUUUU=
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 07 Jun 2023 07:35:28 -0000

According to the relocation documentation, the following function names are
renamed to show their exact meaning:

- from grub_loongarch64_xxx64_hi12() to grub_loongarch64_abs64_hi12()
- from grub_loongarch64_xxx64_hi12() to grub_loongarch64_abs64_lo20()

Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
---
 grub-core/kern/loongarch64/dl.c        | 4 ++--
 grub-core/kern/loongarch64/dl_helper.c | 4 ++--
 include/grub/loongarch64/reloc.h       | 4 ++--
 util/grub-mkimagexx.c                  | 4 ++--
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/grub-core/kern/loongarch64/dl.c b/grub-core/kern/loongarch64/dl.c
index 43080e72e..7f923b415 100644
--- a/grub-core/kern/loongarch64/dl.c
+++ b/grub-core/kern/loongarch64/dl.c
@@ -109,13 +109,13 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
 	case R_LARCH_ABS64_LO20:
 	  {
 	    grub_uint32_t *abs_place = place;
-	    grub_loongarch64_xxx64_lo20 (abs_place, sym_addr);
+	    grub_loongarch64_abs64_lo20 (abs_place, sym_addr);
 	  }
 	  break;
 	case R_LARCH_ABS64_HI12:
 	  {
 	    grub_uint32_t *abs_place = place;
-	    grub_loongarch64_xxx64_hi12 (abs_place, sym_addr);
+	    grub_loongarch64_abs64_hi12 (abs_place, sym_addr);
 	  }
 	  break;
 	case R_LARCH_PCALA_HI20:
diff --git a/grub-core/kern/loongarch64/dl_helper.c b/grub-core/kern/loongarch64/dl_helper.c
index e869ce9ac..879ae6189 100644
--- a/grub-core/kern/loongarch64/dl_helper.c
+++ b/grub-core/kern/loongarch64/dl_helper.c
@@ -235,7 +235,7 @@ void grub_loongarch64_xxx_lo12 (grub_uint32_t *place, grub_int64_t offset)
   *place |= grub_cpu_to_le32 (offset << 10) & ~insmask;
 }
 
-void grub_loongarch64_xxx64_hi12 (grub_uint32_t *place, grub_int64_t offset)
+void grub_loongarch64_abs64_hi12 (grub_uint32_t *place, grub_int64_t offset)
 {
   const grub_uint32_t insmask = grub_cpu_to_le32_compile_time (0xffc003ff);
   grub_uint32_t val;
@@ -247,7 +247,7 @@ void grub_loongarch64_xxx64_hi12 (grub_uint32_t *place, grub_int64_t offset)
   *place |= grub_cpu_to_le32 (val) & ~insmask;
 }
 
-void grub_loongarch64_xxx64_lo20 (grub_uint32_t *place, grub_int64_t offset)
+void grub_loongarch64_abs64_lo20 (grub_uint32_t *place, grub_int64_t offset)
 {
   const grub_uint32_t insmask = grub_cpu_to_le32_compile_time (0xfe00001f);
   grub_uint32_t val;
diff --git a/include/grub/loongarch64/reloc.h b/include/grub/loongarch64/reloc.h
index dec7a6b36..8ba355385 100644
--- a/include/grub/loongarch64/reloc.h
+++ b/include/grub/loongarch64/reloc.h
@@ -60,8 +60,8 @@ void grub_loongarch64_sop_32_s_0_10_10_16_s2 (grub_loongarch64_stack_t stack,
 void grub_loongarch64_b26	  (grub_uint32_t *place, grub_int64_t offset);
 void grub_loongarch64_xxx_hi20	  (grub_uint32_t *place, grub_int64_t offset);
 void grub_loongarch64_xxx_lo12	  (grub_uint32_t *place, grub_int64_t offset);
-void grub_loongarch64_xxx64_hi12  (grub_uint32_t *place, grub_int64_t offset);
-void grub_loongarch64_xxx64_lo20  (grub_uint32_t *place, grub_int64_t offset);
+void grub_loongarch64_abs64_hi12  (grub_uint32_t *place, grub_int64_t offset);
+void grub_loongarch64_abs64_lo20  (grub_uint32_t *place, grub_int64_t offset);
 
 #define GRUB_LOONGARCH64_RELOCATION(STACK, PLACE, OFFSET)	\
   case R_LARCH_SOP_PUSH_ABSOLUTE:				\
diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
index a3ab04eb1..e50b29533 100644
--- a/util/grub-mkimagexx.c
+++ b/util/grub-mkimagexx.c
@@ -1165,10 +1165,10 @@ SUFFIX (relocate_addrs) (Elf_Ehdr *e, struct section_metadata *smd,
 		     grub_loongarch64_xxx_hi20 (t32, sym_addr);
 		     break;
 		   case R_LARCH_ABS64_LO20:
-		     grub_loongarch64_xxx64_lo20 (t32, sym_addr);
+		     grub_loongarch64_abs64_lo20 (t32, sym_addr);
 		     break;
 		   case R_LARCH_ABS64_HI12:
-		     grub_loongarch64_xxx64_hi12 (t32, sym_addr);
+		     grub_loongarch64_abs64_hi12 (t32, sym_addr);
 		     break;
 		   case R_LARCH_PCALA_HI20:
 		     {
-- 
2.20.1


