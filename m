Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jSn9E-0001AN-5O
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49736)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn9C-00019d-TM
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn94-00028O-0i
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:02 -0400
Received: from esa4.hgst.iphmx.com ([216.71.154.42]:29718)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn91-00024w-TF
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:40:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1587930051; x=1619466051;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=gL19pVGDtU+x02wzAlC53wyJLX4To96eK+TO+JdYLQs=;
 b=Bo6SERxLbz31dn0o8zh+ZMjiksWX4pAPQmSSMJjbK78DIE4Ku6J8m/+L
 C+RJMvOpe1lpuMvawzUjEDmRU2ZSj0NRfxrVxHc+OJuGz+Lfj+ZDPXoGl
 HJhKpQduCMKriASGXrpNHHyWZH0w6b2eVtjEMsPOGJL8QkLrpV3KWMa8S
 YMSoQD7HcIuWUKDg8shBCI48xCD208PfNy09XOzdSQNTd1i3PvEdMPTNj
 irZ6LfhSx83W6hLGyZpc5qg0mtY2IQwhpTugoBue5tnt05I0o2cVgLwYR
 POEkJsif35K53bTWVE+c8qfdE7TyKRwXzjBT4CLK+fcYWKSZuYEpevs6m A==;
IronPort-SDR: Ev+ONJQWUpclluB4+vqe9HDWLfNM8I8Vq+OAOJ8jrmX2TWuGIktB0dio+E15LBe0xtpXB60FZS
 qZzRg2h9UZuALvIBxyoatZ4l9u8kXK1mi5uYNLIqI3W/bpP3NCxAcyUJmwlucau7Ubhog00kIB
 plEZyfk5j/AvfzwQ4o/SA38gN9SsT/5W4rLyziv7aufbNQBYiJSnNpPUAaWoS1Nj29cQStOJMY
 +ZKir3oBdO40oQDReOINSYBabvgQWsk6/G/8H+GYbn08B9fyaWN6hXI7iLk8XptTjcxtYlHyxD
 5gk=
X-IronPort-AV: E=Sophos;i="5.73,321,1583164800"; d="scan'208";a="136202487"
Received: from h199-255-45-14.hgst.com (HELO uls-op-cesaep01.wdc.com)
 ([199.255.45.14])
 by ob1.hgst.iphmx.com with ESMTP; 27 Apr 2020 03:40:45 +0800
IronPort-SDR: AuthFmdYuF+A28iWm/0c+kFfaTT3T2xfRbRoppvcEFrQwRvdKpo8Np6FoC8qonzAQq2ApElRNR
 Pav6DZj1ATEz1YtbGt+5rJdjSoyqg8toI=
Received: from uls-op-cesaip02.wdc.com ([10.248.3.37])
 by uls-op-cesaep01.wdc.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Apr 2020 12:31:28 -0700
IronPort-SDR: q+xVs0SW9UCvRZV7UmdegzKF/ZzRb6NCuGwzx9ONwIN2hQAXamzLS+/2Oe37+ayNsG1pfjbsnf
 okcqafCgGZ2w==
WDCIronportException: Internal
Received: from usa002703.ad.shared (HELO yoda.hgst.com) ([10.86.56.73])
 by uls-op-cesaip02.wdc.com with ESMTP; 26 Apr 2020 12:40:45 -0700
From: Atish Patra <atish.patra@wdc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atish.patra@wdc.com>, Ard Biesheuvel <ardb@kernel.org>,
 David Abdurachmanov <david.abdurachmanov@sifive.com>, leif@nuviainc.com,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexander Graf <agraf@csgraf.de>,
 Daniel Kiper <dkiper@net-space.pl>, Chester Lin <clin@suse.com>
Subject: [PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
Date: Sun, 26 Apr 2020 12:40:04 -0700
Message-Id: <20200426194007.382925-1-atish.patra@wdc.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.71.154.42;
 envelope-from=prvs=37805c48d=atish.patra@wdc.com; helo=esa4.hgst.iphmx.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/26 15:40:45
X-ACL-Warn: Detected OS   = FreeBSD 9.x or newer [fuzzy]
X-Received-From: 216.71.154.42
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 26 Apr 2020 19:41:03 -0000

This series adds grub loader support for RISC-V Linux. Thanks to the awesome
initial RISC-V support added by Alex, we just needed a loader for RISC-V to
load and execute Linux using UEFI protocol.

Fortunately, ARM64 Linux loader is written in an architecture agnostic manner
so thatgeneric RISC-V can easily reuse the loader code. Thus, the first patch
just moves the ARM64 code to common code. I have compile tested for
ARM64/ARM32. Even though it doesn't introduce any functional change
for ARM/ARM64, any real testing will be helpful.

I have tested this series for RISC-V on both Qemu and HiFive Unleashed.
Here are the dependencies of other opensource projects.

1. OpenSBI v0.7
2. U-boot master (Head: a5f9b8a8b592 Merge https://gitlab.denx.de/u-boot/custodians/u-boot-riscv)
3. Linux kernel (efi-next + top 4 RISC-V patches from riscv-efi-for-v5.8)
   Linux kernel tree can be found here as well.
   https://github.com/atishp04/linux/pull/new/uefi_riscv_pr
 

Atish Patra (3):
loader: Move arm64 linux loader to common code
RISC-V: Update image header
RISC-V: Use common linux loader

grub-core/Makefile.core.def             |  8 ++--
grub-core/loader/{arm64 => efi}/linux.c |  2 +-
grub-core/loader/riscv/linux.c          | 59 -------------------------
include/grub/arm/linux.h                |  2 +-
include/grub/arm64/linux.h              |  2 +-
include/grub/riscv32/linux.h            | 16 ++++---
include/grub/riscv64/linux.h            | 16 ++++---
7 files changed, 25 insertions(+), 80 deletions(-)
rename grub-core/loader/{arm64 => efi}/linux.c (99%)
delete mode 100644 grub-core/loader/riscv/linux.c

--
2.25.1


