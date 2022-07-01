Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o7DJU-0006ZQ-Sk
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2022 05:51:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33938)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1o7DJR-0006XQ-1Z
 for grub-devel@gnu.org; Fri, 01 Jul 2022 05:51:46 -0400
Received: from mail.loongson.cn ([114.242.206.163]:45398 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1o7DJM-0004eI-B6
 for grub-devel@gnu.org; Fri, 01 Jul 2022 05:51:44 -0400
Received: from localhost.localdomain (unknown [192.168.200.1])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9AxSeGiw75i7OEAAA--.3036S2;
 Fri, 01 Jul 2022 17:51:30 +0800 (CST)
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: grub-devel@gnu.org
Cc: git@xen0n.name,
	Xiaotian Wu <wuxiaotian@loongson.cn>
Subject: [PATCH v4 0/8] Add support for LoongArch
Date: Fri,  1 Jul 2022 17:50:50 +0800
Message-Id: <20220701095057.8512-1-wuxiaotian@loongson.cn>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf9AxSeGiw75i7OEAAA--.3036S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGFyrKr4DCF17Xw18Jr1UKFg_yoW5Kryxpr
 W5uF1fKr4UGry7Aws7Jas8WF13AFWxuFy3W3Wagr1UCry7tr18JF45XF1ava43Z3y7Kryj
 grn7K3W8W3ZrXaDanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAOCF3QvPwMowABsk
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
X-List-Received-Date: Fri, 01 Jul 2022 09:51:46 -0000

LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
documents[1] or visit the development community[2] to get more information.

[1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
[2]: https://github.com/loongson

This patch series will add the basic support for LoongArch architecture, it can
compile on LoongArch and display the GRUB UI.

The full LoongArch patch has two parts, this is the first part.
The second part needs to wait for the LoadFile2 patch to be merged upstream first.

Please review the patches, thank you.

v1->v2:
- rebase on the last commit.
- fix some errors.
- change the year to 2022 for the new files.

v2->v3:
- based on the last commit.
- add a comment to setjmp.S
- complete LoongArch support for grub-mkrescue

v3->v4:
- based on the last commit.

Xiaotian Wu (8):
  PE: Add LoongArch definitions
  Add LoongArch definitions
  LoongArch: Add setjmp implementation
  LoongArch: Add early startup code
  LoongArch: Add stubs for Linux loading commands
  LoongArch: Add awareness for LoongArch relocations
  LoongArch: Add auxiliary files
  LoongArch: Add to build system

 Makefile.util.def                        |   1 +
 conf/Makefile.common                     |   3 +
 configure.ac                             |   5 +
 gentpl.py                                |  25 +--
 grub-core/Makefile.am                    |   6 +
 grub-core/Makefile.core.def              |  15 ++
 grub-core/kern/dl.c                      |   9 +-
 grub-core/kern/efi/mm.c                  |   3 +-
 grub-core/kern/loongarch64/cache.c       |  39 +++++
 grub-core/kern/loongarch64/cache_flush.S |  33 ++++
 grub-core/kern/loongarch64/dl.c          | 102 ++++++++++++
 grub-core/kern/loongarch64/dl_helper.c   | 198 +++++++++++++++++++++++
 grub-core/kern/loongarch64/efi/init.c    |  77 +++++++++
 grub-core/kern/loongarch64/efi/startup.S |  34 ++++
 grub-core/lib/efi/halt.c                 |   2 +-
 grub-core/lib/loongarch64/setjmp.S       |  69 ++++++++
 grub-core/lib/setjmp.S                   |   2 +
 grub-core/loader/loongarch64/linux.c     |  59 +++++++
 include/grub/dl.h                        |   1 +
 include/grub/efi/api.h                   |   2 +-
 include/grub/efi/efi.h                   |   2 +-
 include/grub/efi/pe32.h                  |  36 +++--
 include/grub/elf.h                       |  23 +++
 include/grub/loongarch64/efi/memory.h    |  24 +++
 include/grub/loongarch64/linux.h         |  31 ++++
 include/grub/loongarch64/reloc.h         | 107 ++++++++++++
 include/grub/loongarch64/setjmp.h        |  27 ++++
 include/grub/loongarch64/time.h          |  28 ++++
 include/grub/loongarch64/types.h         |  34 ++++
 include/grub/util/install.h              |   1 +
 util/grub-install-common.c               |  49 +++---
 util/grub-install.c                      |  16 ++
 util/grub-mkimagexx.c                    |  79 +++++++++
 util/grub-mknetdir.c                     |   1 +
 util/grub-mkrescue.c                     |   8 +
 util/grub-module-verifier.c              |  26 +++
 util/mkimage.c                           |  16 ++
 37 files changed, 1134 insertions(+), 59 deletions(-)
 create mode 100644 grub-core/kern/loongarch64/cache.c
 create mode 100644 grub-core/kern/loongarch64/cache_flush.S
 create mode 100644 grub-core/kern/loongarch64/dl.c
 create mode 100644 grub-core/kern/loongarch64/dl_helper.c
 create mode 100644 grub-core/kern/loongarch64/efi/init.c
 create mode 100644 grub-core/kern/loongarch64/efi/startup.S
 create mode 100644 grub-core/lib/loongarch64/setjmp.S
 create mode 100644 grub-core/loader/loongarch64/linux.c
 create mode 100644 include/grub/loongarch64/efi/memory.h
 create mode 100644 include/grub/loongarch64/linux.h
 create mode 100644 include/grub/loongarch64/reloc.h
 create mode 100644 include/grub/loongarch64/setjmp.h
 create mode 100644 include/grub/loongarch64/time.h
 create mode 100644 include/grub/loongarch64/types.h

-- 
2.35.1


