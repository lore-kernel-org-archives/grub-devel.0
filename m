Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qBvwI-0000q4-5w
	for mharc-grub-devel@gnu.org; Wed, 21 Jun 2023 07:23:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qBvwE-0000pk-H7
 for grub-devel@gnu.org; Wed, 21 Jun 2023 07:23:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qBvwC-0008Vw-C6
 for grub-devel@gnu.org; Wed, 21 Jun 2023 07:23:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43424 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2192951AbjFULXg (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Jun 2023 13:23:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Jun 2023 13:23:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, chenhuacai@kernel.org,
 xry111@xry111.site, mengqinggang@loongson.cn
Subject: Re: [PATCH v5 1/1] loongarch: disable relaxation relocations
Message-ID: <20230621112331.my5crpqkufe6vd2m@tomti.i.net-space.pl>
References: <20230615121037.9225-1-wuxiaotian@loongson.cn>
 <20230615121037.9225-2-wuxiaotian@loongson.cn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230615121037.9225-2-wuxiaotian@loongson.cn>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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
X-List-Received-Date: Wed, 21 Jun 2023 11:23:51 -0000

On Thu, Jun 15, 2023 at 08:10:38PM +0800, Xiaotian Wu wrote:
> A working grub cannot be built with upcoming binutils and gcc, because linker
> relaxation was added [1] causing new unsupported relocations to appear in modules.
>
> So we pass -mno-relax to gcc if it is supported, to disable relaxation and make
> grub forward-compatible with new toolchains.
>
> While similar code already exists for sparc64 in configure.ac, sparc64 sets
> LDFLAGS while loongarch requires CFLAGS to be set. If we only set LDFLAGS on
> loongarch, gcc will still generate relaxation relocations in the .o files, so
> the sparc64 code cannot be reused.
>
> [1]: https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b
>
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

