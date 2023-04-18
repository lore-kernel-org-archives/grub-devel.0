Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pok50-000325-PE
	for mharc-grub-devel@gnu.org; Tue, 18 Apr 2023 08:05:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1pok4x-00031F-Qu
 for grub-devel@gnu.org; Tue, 18 Apr 2023 08:04:59 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1pok4q-0006Sq-Q6
 for grub-devel@gnu.org; Tue, 18 Apr 2023 08:04:59 -0400
Received: from loongson.cn (unknown [10.40.24.15])
 by gateway (Coremail) with SMTP id _____8BxIk5Yhz5kdG4eAA--.47163S3;
 Tue, 18 Apr 2023 20:04:40 +0800 (CST)
Received: from loongson-pc.loongson.cn (unknown [10.40.24.15])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Ax17xVhz5k+vAsAA--.51359S2; 
 Tue, 18 Apr 2023 20:04:37 +0800 (CST)
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: grub-devel@gnu.org
Cc: git@xen0n.name, development@efficientek.com, daniel.kiper@oracle.com,
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com,
 Xiaotian Wu <wuxiaotian@loongson.cn>
Subject: [PATCH v15 00/10] Add LoongArch support
Date: Tue, 18 Apr 2023 20:04:07 +0800
Message-Id: <20230418120417.20398-1-wuxiaotian@loongson.cn>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8Ax17xVhz5k+vAsAA--.51359S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAFCGQ9NvoZbgADst
X-Coremail-Antispam: 1Uk129KBjvJXoWxGFy5Kw4kXw4kWrWftr1fWFg_yoW5uFyrpF
 W5uF1fKr4UGry7Aws7JasrXrnxAa1xuFy3W3Wagr1UCry2yr18JF45XFyavay5Z3y7tryj
 vwn7K3W8W3ZrXaUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 qI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUU
 b7AYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20xvaj40_Wr0E3s
 1l1IIY67AEw4v_JrI_Jryl8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xv
 wVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwA2z4
 x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1l
 e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2
 IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4U
 McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x0EwIxGrwCFx2
 IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v2
 6r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67
 AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IY
 s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr
 0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8czVUUUUUU==
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 18 Apr 2023 12:05:00 -0000

LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
documents [1] or visit the development community [2] to get more information.

[1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
[2]: https://github.com/loongson

This patch series adds support for the Loongarch architecture, which can
compile and run the linux-6.2+ kernel on LoongArch.

Please review the patches, thank you.

v14->v15:
- Update test code to pass more test cases.

Xiaotian Wu (10):
  PE: Add LoongArch definitions
  ELF: Add LoongArch definitions
  LoongArch: Add setjmp implementation
  LoongArch: Add early startup code
  LoongArch: Add support for ELF psABI v1.00 relocations
  LoongArch: Add support for ELF psABI v2.00 relocations
  LoongArch: Add auxiliary files
  LoongArch: Add to build system
  tests: Fix timezone inconsistency in squashfs_test
  tests: Add LoongArch to various test cases

 Makefile.util.def                        |   1 +
 configure.ac                             |  23 +-
 gentpl.py                                |  27 +--
 grub-core/Makefile.am                    |   6 +
 grub-core/Makefile.core.def              |  17 ++
 grub-core/kern/dl.c                      |   9 +-
 grub-core/kern/efi/mm.c                  |   3 +-
 grub-core/kern/loongarch64/cache.c       |  39 ++++
 grub-core/kern/loongarch64/cache_flush.S |  33 +++
 grub-core/kern/loongarch64/dl.c          | 150 +++++++++++++
 grub-core/kern/loongarch64/dl_helper.c   | 261 +++++++++++++++++++++++
 grub-core/kern/loongarch64/efi/init.c    |  77 +++++++
 grub-core/kern/loongarch64/efi/startup.S |  34 +++
 grub-core/lib/efi/halt.c                 |   2 +-
 grub-core/lib/loongarch64/setjmp.S       |  69 ++++++
 grub-core/lib/setjmp.S                   |   2 +
 include/grub/dl.h                        |   1 +
 include/grub/efi/api.h                   |   2 +-
 include/grub/efi/efi.h                   |   2 +-
 include/grub/efi/pe32.h                  |  36 ++--
 include/grub/elf.h                       |  30 +++
 include/grub/loongarch64/efi/memory.h    |  24 +++
 include/grub/loongarch64/reloc.h         | 113 ++++++++++
 include/grub/loongarch64/setjmp.h        |  27 +++
 include/grub/loongarch64/time.h          |  28 +++
 include/grub/loongarch64/types.h         |  34 +++
 include/grub/util/install.h              |   1 +
 tests/ahci_test.in                       |   2 +-
 tests/ehci_test.in                       |   2 +-
 tests/grub_func_test.in                  |   2 +
 tests/ohci_test.in                       |   2 +-
 tests/pata_test.in                       |   2 +-
 tests/uhci_test.in                       |   2 +-
 tests/util/grub-fs-tester.in             |   2 +-
 tests/util/grub-shell-luks-tester.in     |   3 +
 tests/util/grub-shell.in                 |  15 ++
 util/grub-install-common.c               |  49 ++---
 util/grub-install.c                      |  16 ++
 util/grub-mkimagexx.c                    | 126 +++++++++++
 util/grub-mknetdir.c                     |   1 +
 util/grub-mkrescue.c                     |   8 +
 util/grub-module-verifier.c              |  33 +++
 util/mkimage.c                           |  16 ++
 43 files changed, 1265 insertions(+), 67 deletions(-)
 create mode 100644 grub-core/kern/loongarch64/cache.c
 create mode 100644 grub-core/kern/loongarch64/cache_flush.S
 create mode 100644 grub-core/kern/loongarch64/dl.c
 create mode 100644 grub-core/kern/loongarch64/dl_helper.c
 create mode 100644 grub-core/kern/loongarch64/efi/init.c
 create mode 100644 grub-core/kern/loongarch64/efi/startup.S
 create mode 100644 grub-core/lib/loongarch64/setjmp.S
 create mode 100644 include/grub/loongarch64/efi/memory.h
 create mode 100644 include/grub/loongarch64/reloc.h
 create mode 100644 include/grub/loongarch64/setjmp.h
 create mode 100644 include/grub/loongarch64/time.h
 create mode 100644 include/grub/loongarch64/types.h

-- 
2.39.2


