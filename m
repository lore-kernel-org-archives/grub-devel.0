Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oaCCw-0000sj-17
	for mharc-grub-devel@gnu.org; Mon, 19 Sep 2022 04:32:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37102)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1oaCCo-0000ma-Hs
 for grub-devel@gnu.org; Mon, 19 Sep 2022 04:32:46 -0400
Received: from mail.loongson.cn ([114.242.206.163]:43192 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1oaCCh-0002mT-LE
 for grub-devel@gnu.org; Mon, 19 Sep 2022 04:32:41 -0400
Received: from [10.40.24.75] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Bx5OEZKShjb58dAA--.46159S3; 
 Mon, 19 Sep 2022 16:32:25 +0800 (CST)
Subject: Re: [PATCH v11 00/11] Add support for LoongArch
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, development@efficientek.com, daniel.kiper@oracle.com
References: <20220902093826.12144-1-wuxiaotian@loongson.cn>
From: Xiaotian Wu <wuxiaotian@loongson.cn>
Message-ID: <e6446be2-1aed-f650-abbf-a1551be27d4e@loongson.cn>
Date: Mon, 19 Sep 2022 16:32:25 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20220902093826.12144-1-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-CM-TRANSID: AQAAf8Bx5OEZKShjb58dAA--.46159S3
X-Coremail-Antispam: 1UD129KBjvJXoW3JFWfAry5XFW5ur13ZrW3trb_yoWxCr1xp3
 98CryftF48JFy7Jw4xJa1DXr45AF48KFy7W3Z3Jr1UKw12kF1UAF1YqF1jqa4xu39Fvr4v
 qw1kG3W8XanrZF7anT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAOCGMnCl0LdAAAsr
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-3.657,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 19 Sep 2022 08:32:47 -0000

This is the result of the test case, please review, thank you.

=================================
    GRUB 2.11: ./test-suite.log
=================================

# TOTAL: 82
# PASS:  57
# SKIP:  8
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 16

.. contents:: :depth: 2

ERROR: ext234_test
==================

ERROR ext234_test (exit status: 99)

ERROR: hfsplus_test
===================

ERROR hfsplus_test (exit status: 99)

ERROR: ntfs_test
================

ERROR ntfs_test (exit status: 99)

ERROR: reiserfs_test
====================

ERROR reiserfs_test (exit status: 99)

ERROR: fat_test
===============

ERROR fat_test (exit status: 99)

ERROR: minixfs_test
===================

ERROR minixfs_test (exit status: 99)

ERROR: xfs_test
===============

ERROR xfs_test (exit status: 99)

ERROR: f2fs_test
================

ERROR f2fs_test (exit status: 99)

ERROR: nilfs2_test
==================

ERROR nilfs2_test (exit status: 99)

ERROR: romfs_test
=================

genromfs not installed; cannot test romfs.
ERROR romfs_test (exit status: 99)

ERROR: exfat_test
=================

ERROR exfat_test (exit status: 99)

ERROR: udf_test
===============

ERROR udf_test (exit status: 99)

ERROR: hfs_test
===============

ERROR hfs_test (exit status: 99)

ERROR: jfs_test
===============

ERROR jfs_test (exit status: 99)

ERROR: btrfs_test
=================

ERROR btrfs_test (exit status: 99)

ERROR: zfs_test
===============

ERROR zfs_test (exit status: 99)

SKIP: pata_test
===============

SKIP pata_test (exit status: 77)

SKIP: ahci_test
===============

SKIP ahci_test (exit status: 77)

SKIP: uhci_test
===============

SKIP uhci_test (exit status: 77)

SKIP: ohci_test
===============

SKIP ohci_test (exit status: 77)

SKIP: ehci_test
===============

SKIP ehci_test (exit status: 77)

SKIP: fddboot_test
==================

SKIP fddboot_test (exit status: 77)

SKIP: netboot_test
==================

SKIP netboot_test (exit status: 77)

SKIP: pseries_test
==================

SKIP pseries_test (exit status: 77)

FAIL: grub_func_test
====================

WARNING: Image format was not specified for '/tmp/tmp.0G2fcnVpDW' and 
probing guessed raw.
          Automatically detecting the format is dangerous for raw 
images, write operations on block 0 will be restricted.
          Specify the 'raw' format explicitly to remove the restrictions.
qemu-system-loongarch64: ram_size must be greater than 1G.
Functional test failure:
FAIL grub_func_test (exit status: 1)

在 2022/9/2 下午5:38, Xiaotian Wu 写道:
> This patchset adds support for the LoongArch instruction set.
>
> I tested it on QEMU, 3A5000 pc and 3C5000L server and it worked fine.
>
> Please review the patches and let me know if changes are needed.
>
> I hope it can be merged into the 2.12 release, thanks.
>
> v1->v2:
> - rebase on the last commit.
> - fix some errors.
> - change the year to 2022 for the new files.
>
> v2->v3:
> - based on the last commit.
> - add a comment to setjmp.S
> - complete LoongArch support for grub-mkrescue
>
> v3->v4:
> - based on the last commit.
>
> v4->v5:
> - Fix make distcheck failed.
> - Add tests support.
> - based on the last commit.
>
> v5->v6:
> - Support new relocation types.
> - Fix some test cases.
>
> v6->v7:
> - Fix typo
> - change for test cases.
>
> v7->v8:
> - change for test cases.
>
> v8->v9:
> - limit memory allocation to less than 4G
>
> v9->v10:
> - based on the last commit.
> - add efistub kernel support
>
> v10->v11:
> - based on the last commit.
> - fix new relocation types issue.
>
> Xiaotian Wu (11):
>    PE: Add LoongArch definitions
>    Add LoongArch definitions
>    LoongArch: Add setjmp implementation
>    LoongArch: Add early startup code
>    LoongArch: Add stubs for Linux loading commands
>    LoongArch: Add awareness for LoongArch relocations
>    LoongArch: Add auxiliary files
>    LoongArch: Add to build system
>    LoongArch: Support new relocation types in v2.00 ABI
>    LoongArch: add efistub kernel support
>    tests: add support for LoongArch
>
>   Makefile.util.def                        |   1 +
>   configure.ac                             |  23 +-
>   gentpl.py                                |  27 +-
>   grub-core/Makefile.am                    |   6 +
>   grub-core/Makefile.core.def              |  16 +
>   grub-core/kern/dl.c                      |   9 +-
>   grub-core/kern/efi/mm.c                  |   3 +-
>   grub-core/kern/loongarch64/cache.c       |  39 +++
>   grub-core/kern/loongarch64/cache_flush.S |  33 ++
>   grub-core/kern/loongarch64/dl.c          | 150 +++++++++
>   grub-core/kern/loongarch64/dl_helper.c   | 261 ++++++++++++++++
>   grub-core/kern/loongarch64/efi/init.c    |  77 +++++
>   grub-core/kern/loongarch64/efi/startup.S |  34 +++
>   grub-core/lib/efi/halt.c                 |   2 +-
>   grub-core/lib/loongarch64/setjmp.S       |  69 +++++
>   grub-core/lib/setjmp.S                   |   2 +
>   grub-core/loader/loongarch64/linux.c     | 374 +++++++++++++++++++++++
>   include/grub/dl.h                        |   1 +
>   include/grub/efi/api.h                   |   2 +-
>   include/grub/efi/efi.h                   |   2 +-
>   include/grub/efi/pe32.h                  |  36 ++-
>   include/grub/elf.h                       |  30 ++
>   include/grub/loongarch64/efi/memory.h    |  24 ++
>   include/grub/loongarch64/linux.h         |  40 +++
>   include/grub/loongarch64/reloc.h         | 113 +++++++
>   include/grub/loongarch64/setjmp.h        |  27 ++
>   include/grub/loongarch64/time.h          |  28 ++
>   include/grub/loongarch64/types.h         |  34 +++
>   include/grub/util/install.h              |   1 +
>   tests/ahci_test.in                       |   2 +-
>   tests/ehci_test.in                       |   2 +-
>   tests/ohci_test.in                       |   2 +-
>   tests/pata_test.in                       |   2 +-
>   tests/uhci_test.in                       |   2 +-
>   tests/util/grub-shell.in                 |  14 +
>   util/grub-install-common.c               |  49 +--
>   util/grub-install.c                      |  16 +
>   util/grub-mkimagexx.c                    | 126 ++++++++
>   util/grub-mknetdir.c                     |   1 +
>   util/grub-mkrescue.c                     |   8 +
>   util/grub-module-verifier.c              |  33 ++
>   util/mkimage.c                           |  16 +
>   42 files changed, 1671 insertions(+), 66 deletions(-)
>   create mode 100644 grub-core/kern/loongarch64/cache.c
>   create mode 100644 grub-core/kern/loongarch64/cache_flush.S
>   create mode 100644 grub-core/kern/loongarch64/dl.c
>   create mode 100644 grub-core/kern/loongarch64/dl_helper.c
>   create mode 100644 grub-core/kern/loongarch64/efi/init.c
>   create mode 100644 grub-core/kern/loongarch64/efi/startup.S
>   create mode 100644 grub-core/lib/loongarch64/setjmp.S
>   create mode 100644 grub-core/loader/loongarch64/linux.c
>   create mode 100644 include/grub/loongarch64/efi/memory.h
>   create mode 100644 include/grub/loongarch64/linux.h
>   create mode 100644 include/grub/loongarch64/reloc.h
>   create mode 100644 include/grub/loongarch64/setjmp.h
>   create mode 100644 include/grub/loongarch64/time.h
>   create mode 100644 include/grub/loongarch64/types.h
>
-- 
Best Regards
Xiaotian Wu


