Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q4li4-000697-7e
	for mharc-grub-devel@gnu.org; Thu, 01 Jun 2023 13:03:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q4li2-00068s-Cl
 for grub-devel@gnu.org; Thu, 01 Jun 2023 13:03:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q4li0-0004HB-DR
 for grub-devel@gnu.org; Thu, 01 Jun 2023 13:03:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39150 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2189772AbjFARD3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 1 Jun 2023 19:03:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 1 Jun 2023 19:03:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, chenhuacai@kernel.org
Subject: Re: [PATCH] loongarch64: add relaxation support
Message-ID: <20230601170328.ktcj2chtrx5xgwg6@tomti.i.net-space.pl>
References: <20230525130519.12457-1-wuxiaotian@loongson.cn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230525130519.12457-1-wuxiaotian@loongson.cn>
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
X-List-Received-Date: Thu, 01 Jun 2023 17:03:34 -0000

On Thu, May 25, 2023 at 09:05:20PM +0800, Xiaotian Wu wrote:
> The toolchain for the loongarch architecture will contain a series of patches [1]
> in the next release to add relaxation support for the LoongArch.
>
> In order for the new toolchain to compile grub 2.12, support for relocation types
> such as R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX to be added.

s/to be added/have to be added/?

> [1]: https://sourceware.org/pipermail/binutils/2023-May/127539.html
>
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> ---
>  grub-core/kern/loongarch64/dl.c        | 17 ++++++++++++++
>  grub-core/kern/loongarch64/dl_helper.c | 32 +++++++++++++++++++++++++-
>  include/grub/elf.h                     |  3 +++
>  include/grub/loongarch64/reloc.h       |  2 ++
>  util/grub-mkimagexx.c                  | 24 ++++++++++++++++++-
>  util/grub-module-verifier.c            |  3 +++
>  6 files changed, 79 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/kern/loongarch64/dl.c b/grub-core/kern/loongarch64/dl.c
> index 43080e72e..4341bf5e4 100644
> --- a/grub-core/kern/loongarch64/dl.c
> +++ b/grub-core/kern/loongarch64/dl.c
> @@ -87,11 +87,28 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
>  	  }
>  	  break;
>  	case R_LARCH_MARK_LA:
> +	case R_LARCH_RELAX:
>  	  break;
>  	case R_LARCH_SOP_PUSH_PCREL:
>  	case R_LARCH_SOP_PUSH_PLT_PCREL:
>  	  grub_loongarch64_sop_push (&stack, sym_addr - (grub_uint64_t)place);
>  	  break;
> +	case R_LARCH_B16:
> +	  {
> +	    grub_uint32_t *abs_place = place;
> +	    grub_ssize_t off = sym_addr - (grub_addr_t) place;
> +
> +	    grub_loongarch64_b16 (abs_place, off);
> +	  }
> +	  break;
> +	case R_LARCH_B21:
> +	  {
> +	    grub_uint32_t *abs_place = place;
> +	    grub_ssize_t off = sym_addr - (grub_addr_t) place;
> +
> +	    grub_loongarch64_b21 (abs_place, off);
> +	  }
> +	  break;
>  	case R_LARCH_B26:
>  	  {
>  	    grub_uint32_t *abs_place = place;
> diff --git a/grub-core/kern/loongarch64/dl_helper.c b/grub-core/kern/loongarch64/dl_helper.c
> index e8ec1219f..4d8d83a7e 100644
> --- a/grub-core/kern/loongarch64/dl_helper.c
> +++ b/grub-core/kern/loongarch64/dl_helper.c
> @@ -200,12 +200,42 @@ grub_loongarch64_sop_32_s_0_10_10_16_s2 (grub_loongarch64_stack_t stack,
>    *place =(*place) | ((a >> 18) & 0x3ff);
>  }
>
> +void grub_loongarch64_b16 (grub_uint32_t *place, grub_int64_t offset)
> +{
> +  grub_uint32_t val;
> +  const grub_uint32_t insmask = grub_cpu_to_le32_compile_time (0xfc0003ff);
> +
> +  grub_dprintf ("dl", "  reloc_b16 %p %c= 0x%llx\n",
> +		place, offset > 0 ? '+' : '-',
> +		offset < 0 ? (long long) -(unsigned long long) offset : offset);

Why do not use proper PRIxGRUB_INT64_T, etc. format specifiers? Then probably
you can drop these strange casts. Or at least cast to grub_* types. If both
do not work please add a comment why these casts are needed.

> +  val = ((offset >> 2) & 0xffff) << 10;
> +
> +  *place &= insmask;
> +  *place |= grub_cpu_to_le32 (val) & ~insmask;
> +}
> +
> +void grub_loongarch64_b21 (grub_uint32_t *place, grub_int64_t offset)
> +{
> +  grub_uint32_t val;
> +  const grub_uint32_t insmask = grub_cpu_to_le32_compile_time (0xfc0003e0);
> +
> +  grub_dprintf ("dl", "  reloc_b21 %p %c= 0x%llx\n",
> +		place, offset > 0 ? '+' : '-',
> +		offset < 0 ? (long long) -(unsigned long long) offset : offset);

Ditto and below please...

> +  val = ((offset >> 18) & 0x1f) | (((offset >> 2) & 0xffff) << 10);

Please define constants where possible. If not please add a comment what is
happening here and what these values mean. These kind of problems should
be fixed everywhere in this patch.

> +  *place &= insmask;
> +  *place |= grub_cpu_to_le32 (val) & ~insmask;
> +}
> +
>  void grub_loongarch64_b26 (grub_uint32_t *place, grub_int64_t offset)
>  {
>    grub_uint32_t val;
>    const grub_uint32_t insmask = grub_cpu_to_le32_compile_time (0xfc000000);
>
> -  grub_dprintf ("dl", "  reloc_xxxx64 %p %c= 0x%llx\n",
> +  grub_dprintf ("dl", "  reloc_b26 %p %c= 0x%llx\n",
>  		place, offset > 0 ? '+' : '-',
>  		offset < 0 ? (long long) -(unsigned long long) offset : offset);

Daniel

