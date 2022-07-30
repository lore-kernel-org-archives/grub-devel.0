Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oHeut-0001CQ-4J
	for mharc-grub-devel@gnu.org; Sat, 30 Jul 2022 01:21:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52312)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oHeup-000191-ND
 for grub-devel@gnu.org; Sat, 30 Jul 2022 01:21:31 -0400
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c]:40795)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oHeul-0003Fc-1g
 for grub-devel@gnu.org; Sat, 30 Jul 2022 01:21:31 -0400
Received: by mail-oi1-x22c.google.com with SMTP id c185so7762385oia.7
 for <grub-devel@gnu.org>; Fri, 29 Jul 2022 22:21:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=C+5QrvWtr8uvc3aGqD8d9G/3EM6sZOGaJBXarXvhulI=;
 b=lJRjChpoKOerokY6ECY3y9x1RF4A0jx8/uMUu8Xg30LDYhiLZrdyXpw8cil3TBoQIT
 0gG5KgKCB3sMWoPhU5RJBQ30aqWk5m3BG6FtVr6k39x1PEBJBy4wbdUt+ij1+MCkm8ZJ
 NdJ+Tv7FKTr6pf668CMIPAXhabejbSxuezjXe4Cgxjd2omwSBAamWE8MH4msxepnYJCC
 aA8iZLA1Th06sfTfQIdtArp6LZe+3QCy8UDbG6+XaUiT4MCcGTwjNjnJz8iMabru5ueN
 K6tc7iEAJ1udBQ7gE5nEBivKWroFomVNUhKa5XXJzspupGRhKNL44LZYZ1r2Snum3hpx
 6sLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=C+5QrvWtr8uvc3aGqD8d9G/3EM6sZOGaJBXarXvhulI=;
 b=jntPnWufbLsvXJVIsctAJ/gt+gPTXsvbGacsFpH4h7U0TMbsv2I36JS4MBcbewQ6jE
 SphbcQtjk7HH1RC+WK5p1XgQfyr0xsQbbx3uoMW46mFCBUn4wmTwHqWH4BcX6ReFLwkJ
 v5ggHhQE7j6VtjymXk9z0TfC2OqedYiY7Li+0AMIr8m8uOoK5KE3oSc/Svhj0u9UTRap
 Dn8CXVlSBLwXXZ0h75W5d7Q9fgcz3jlQ6xlXcWPeGKpYbiQKlL2q1Q7Cs5tgOnPQFqzv
 dR7zQ0qH4s73xWp8P4w7VBtloi24K/AMYA3jZW3WmeQIfiO1e+SUQSTRL+xsxivMztSn
 2NOA==
X-Gm-Message-State: AJIora9A2Ad9uv116J4nr1NwfdpDZriVQfEvXO/vF3BHlJHftDV/2KQu
 leoBbIM/5Umx4NFI0Az7E6dRjh21pUk5/Q==
X-Google-Smtp-Source: AGRyM1vlfH8mjUbzqYo35mnXDuABoT3qkV86tOIxqI/cWzDTjmsnycO0eTtrZognSZEL73x8pVDG+Q==
X-Received: by 2002:a05:6808:f03:b0:33a:a9b4:9847 with SMTP id
 m3-20020a0568080f0300b0033aa9b49847mr3154237oiw.9.1659158485410; 
 Fri, 29 Jul 2022 22:21:25 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 66-20020a9d0c48000000b0061ca7aa0cc8sm1574901otr.50.2022.07.29.22.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 29 Jul 2022 22:21:25 -0700 (PDT)
Date: Sat, 30 Jul 2022 00:21:21 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, git@xen0n.name,
 daniel.kiper@oracle.com
Subject: Re: [PATCH v5 0/9] Add support for LoongArch
Message-ID: <20220730002121.332b7ff3@crass-HP-ZBook-15-G2>
In-Reply-To: <20220729071201.26223-1-wuxiaotian@loongson.cn>
References: <20220729071201.26223-1-wuxiaotian@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::22c;
 envelope-from=development@efficientek.com; helo=mail-oi1-x22c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 30 Jul 2022 05:21:31 -0000

On Fri, 29 Jul 2022 15:11:52 +0800
Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

> LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
> documents[1] or visit the development community[2] to get more information.
> 
> [1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
> [2]: https://github.com/loongson
> 
> This patch series will add the basic support for LoongArch architecture, it can
> compile on LoongArch and display the GRUB UI.
> 
> The full LoongArch patch has two parts, this is the first part.
> 
> The second part needs to wait for the LoadFile2 patch to be merged upstream first.
> See: https://github.com/loongarch64/grub/tree/dev/patchwork/efi
> 
> Please review the patches, thank you.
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
> Here is the test results:
> 
> =================================
>    GRUB 2.11: ./test-suite.log
> =================================
> 
> # TOTAL: 82
> # PASS:  52
> # SKIP:  8
> # XFAIL: 0
> # FAIL:  2
> # XPASS: 0
> # ERROR: 20
> 
> The full test log is here: https://github.com/loongarch64/grub/files/9216733/test-suite.log

Thanks for doing this testing. What are the values passed for the
configure options --build, --host, and --target?

Also, would you be able to run these tests again on a system with as
many of the make check test prerequisites installed? They are listed in
the INSTALL file in the repository root. This would allow the testing
of various GRUB filesystem code which is not happening now (the reason
many tests fail with ERROR).

There are two actual failure in the provided log. One is the functional
test, which are not expected to be working. The other is the partmap
test, which should be working. Its not clear exactly which sub-test of
the partmap test is failing (due to output not being very verbose). If
you add 'set -x' to the top of partmap_test and rerun the tests, I can
get a clearer picture of what's going on.

Glenn

> 
> Xiaotian Wu (9):
>   PE: Add LoongArch definitions
>   Add LoongArch definitions
>   LoongArch: Add setjmp implementation
>   LoongArch: Add early startup code
>   LoongArch: Add stubs for Linux loading commands
>   LoongArch: Add awareness for LoongArch relocations
>   LoongArch: Add auxiliary files
>   LoongArch: Add to build system
>   tests: add support for LoongArch
> 
>  Makefile.util.def                        |   1 +
>  configure.ac                             |  22 ++-
>  gentpl.py                                |  25 +--
>  grub-core/Makefile.am                    |   6 +
>  grub-core/Makefile.core.def              |  16 ++
>  grub-core/kern/dl.c                      |   9 +-
>  grub-core/kern/efi/mm.c                  |   3 +-
>  grub-core/kern/loongarch64/cache.c       |  39 +++++
>  grub-core/kern/loongarch64/cache_flush.S |  33 ++++
>  grub-core/kern/loongarch64/dl.c          | 102 ++++++++++++
>  grub-core/kern/loongarch64/dl_helper.c   | 198 +++++++++++++++++++++++
>  grub-core/kern/loongarch64/efi/init.c    |  77 +++++++++
>  grub-core/kern/loongarch64/efi/startup.S |  34 ++++
>  grub-core/lib/efi/halt.c                 |   2 +-
>  grub-core/lib/loongarch64/setjmp.S       |  69 ++++++++
>  grub-core/lib/setjmp.S                   |   2 +
>  grub-core/loader/loongarch64/linux.c     |  59 +++++++
>  include/grub/dl.h                        |   1 +
>  include/grub/efi/api.h                   |   2 +-
>  include/grub/efi/efi.h                   |   2 +-
>  include/grub/efi/pe32.h                  |  36 +++--
>  include/grub/elf.h                       |  23 +++
>  include/grub/loongarch64/efi/memory.h    |  24 +++
>  include/grub/loongarch64/linux.h         |  31 ++++
>  include/grub/loongarch64/reloc.h         | 107 ++++++++++++
>  include/grub/loongarch64/setjmp.h        |  27 ++++
>  include/grub/loongarch64/time.h          |  28 ++++
>  include/grub/loongarch64/types.h         |  34 ++++
>  include/grub/util/install.h              |   1 +
>  tests/ahci_test.in                       |   2 +-
>  tests/ehci_test.in                       |   2 +-
>  tests/ohci_test.in                       |   2 +-
>  tests/partmap_test.in                    |   2 +-
>  tests/pata_test.in                       |   2 +-
>  tests/uhci_test.in                       |   2 +-
>  tests/util/grub-shell.in                 |  16 ++
>  util/grub-install-common.c               |  49 +++---
>  util/grub-install.c                      |  16 ++
>  util/grub-mkimagexx.c                    |  79 +++++++++
>  util/grub-mknetdir.c                     |   1 +
>  util/grub-mkrescue.c                     |   8 +
>  util/grub-module-verifier.c              |  26 +++
>  util/mkimage.c                           |  16 ++
>  43 files changed, 1170 insertions(+), 66 deletions(-)
>  create mode 100644 grub-core/kern/loongarch64/cache.c
>  create mode 100644 grub-core/kern/loongarch64/cache_flush.S
>  create mode 100644 grub-core/kern/loongarch64/dl.c
>  create mode 100644 grub-core/kern/loongarch64/dl_helper.c
>  create mode 100644 grub-core/kern/loongarch64/efi/init.c
>  create mode 100644 grub-core/kern/loongarch64/efi/startup.S
>  create mode 100644 grub-core/lib/loongarch64/setjmp.S
>  create mode 100644 grub-core/loader/loongarch64/linux.c
>  create mode 100644 include/grub/loongarch64/efi/memory.h
>  create mode 100644 include/grub/loongarch64/linux.h
>  create mode 100644 include/grub/loongarch64/reloc.h
>  create mode 100644 include/grub/loongarch64/setjmp.h
>  create mode 100644 include/grub/loongarch64/time.h
>  create mode 100644 include/grub/loongarch64/types.h
> 

