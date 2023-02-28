Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWy8b-00019Y-MW
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2023 06:27:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pWy7r-0000b4-Lj
 for grub-devel@gnu.org; Tue, 28 Feb 2023 06:26:35 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pWy7p-00031P-Fu
 for grub-devel@gnu.org; Tue, 28 Feb 2023 06:26:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36128 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2178954AbjB1L0O (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Feb 2023 12:26:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Feb 2023 12:26:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Khem Raj <raj.khem@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] risc-v: Handle R_RISCV_CALL_PLT reloc
Message-ID: <20230228112609.4cbwfuehdelzifik@tomti.i.net-space.pl>
References: <20230223211508.3558045-1-raj.khem@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230223211508.3558045-1-raj.khem@gmail.com>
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
X-List-Received-Date: Tue, 28 Feb 2023 11:27:15 -0000

On Thu, Feb 23, 2023 at 01:15:08PM -0800, Khem Raj wrote:
> GNU assembler starting 2.40 release always generates R_RISCV_CALL_PLT
> reloc for call in assembler [1], similarly llvm does not make
> distinction between R_RISCV_CALL_PLT and R_RISCV_CALL [2]
>
> Fixes
> grub-mkimage: error: relocation 0x13 is not implemented yet.
>
> [1] https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=70f35d72ef04cd23771875c1661c9975044a749c
> [2] https://reviews.llvm.org/D132530
>
> Signed-off-by: Khem Raj <raj.khem@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

