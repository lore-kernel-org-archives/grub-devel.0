Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pKj3t-0003AJ-5s
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2023 11:55:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pKj3r-0003A2-0A
 for grub-devel@gnu.org; Wed, 25 Jan 2023 11:55:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pKj3p-0000EW-AL
 for grub-devel@gnu.org; Wed, 25 Jan 2023 11:55:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48660 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2173013AbjAYQzU (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Jan 2023 17:55:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Jan 2023 17:55:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Atish Patra <atishp@rivosinc.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v7 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
Message-ID: <20230125165518.tpbabgpq334vwz7g@tomti.i.net-space.pl>
References: <20230121011714.1617716-1-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230121011714.1617716-1-atishp@rivosinc.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 25 Jan 2023 16:55:47 -0000

On Fri, Jan 20, 2023 at 05:17:11PM -0800, Atish Patra wrote:
> This series unifies the linux loader for ARM64 & RISC-V. The linux loader
> for ARM64 is pretty much arch independent. Thus, this series just moves
> it to the common directory and update the make files.
>
> This series also removes the arch specific kernel image haders for
> ARM64 & RISC-V as suggested on v6[1]. I am not quite sure
> if there are any issues in removing ARM headers as well. It seems okay
> to me after a quick glance. If that's the case, it can be done in a
> separate path.
>
> This series has been tested with OpenSuse image in Qemu for RISC-V.
> For ARM64, it has been compile tested only.
> It would be good to get more testing on ARM64 and real RISC-V boards as well.
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00042.html
>
> Sorry for the delay in sending the series. Hopefully, it has not delayed the
> grub release plan.
>
> Changes from v6->v7:
> 1. Rebased on top of the latest upstream.
> 2. Addressed all the comments on v6.
> 3. Removed arch specific image header files for ARM64 & RISC-V.
>
> Changes from v5->v6:
> 1. Rebased on top of Ard's latest LoadFile2 series.
>
> Changes from v4->v5:
> 1. Removed redundant macros from header file and updated the rv32
>    kernel header structure.
>
> Changes from v3->V4:
> 1. Added all the comments on v3.
> 2. Dropped LoadFile2 patches as Ard's series[1] updated those patches
>
> Atish Patra (3):
> loader: Move arm64 linux loader to common code
> efi: Remove arch specific image headers for RISC-V & ARM64
> RISC-V: Use common linux loader
>
> grub-core/Makefile.core.def             |  8 ++--
> grub-core/commands/file.c               |  8 ++--
> grub-core/loader/arm64/xen_boot.c       |  3 +-
> grub-core/loader/{arm64 => efi}/linux.c |  1 -
> grub-core/loader/riscv/linux.c          | 59 -------------------------
> include/grub/arm64/linux.h              | 48 --------------------
> include/grub/efi/efi.h                  | 11 ++++-
> include/grub/riscv32/linux.h            | 41 -----------------
> include/grub/riscv64/linux.h            | 43 ------------------
> 9 files changed, 19 insertions(+), 203 deletions(-)
> rename grub-core/loader/{arm64 => efi}/linux.c (99%)
> delete mode 100644 grub-core/loader/riscv/linux.c
> delete mode 100644 include/grub/arm64/linux.h
> delete mode 100644 include/grub/riscv32/linux.h
> delete mode 100644 include/grub/riscv64/linux.h

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for fixing this!

Daniel

