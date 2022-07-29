Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oHPgr-0002LE-8x
	for mharc-grub-devel@gnu.org; Fri, 29 Jul 2022 09:06:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <i.grub@xen0n.name>) id 1oHKTc-0000bB-1h
 for grub-devel@gnu.org; Fri, 29 Jul 2022 03:32:04 -0400
Received: from mail.xen0n.name ([115.28.160.31]:54604
 helo=mailbox.box.xen0n.name)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <i.grub@xen0n.name>) id 1oHKTZ-00053y-4B
 for grub-devel@gnu.org; Fri, 29 Jul 2022 03:32:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xen0n.name; s=mail;
 t=1659079909; bh=u9ojbIGPAcI+iKCMkBMjgrP7aEJV3qESP7k0x6/kMaE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=S4RKBmnN07CBXBWFo/z52ZrtjdtINa4K1SaURNiKkzS/GOgsdSPwEs4hubk2fwatO
 1NvwBBsGzqi88rgWrf0CsaZqH5rCnft5uR9SYKQyj0RVxa0vdrbj+DaKJc5/l+V6j+
 9pnvmxnKO/gSXtzWB5GLU2m29DlwVo9i3vUwlJ8M=
Received: from [100.100.57.219] (unknown [220.248.53.61])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by mailbox.box.xen0n.name (Postfix) with ESMTPSA id 077F060104;
 Fri, 29 Jul 2022 15:31:48 +0800 (CST)
Message-ID: <8da0df18-649e-84e7-a4fd-1f12f453fbd7@xen0n.name>
Date: Fri, 29 Jul 2022 15:31:48 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:105.0)
 Gecko/20100101 Thunderbird/105.0a1
Subject: Re: [PATCH v5 2/9] Add LoongArch definitions
Content-Language: en-US
To: Xiaotian Wu <wuxiaotian@loongson.cn>, grub-devel@gnu.org
Cc: git@xen0n.name, daniel.kiper@oracle.com, Zhou Yang <zhouyang@loongson.cn>
References: <20220729071201.26223-1-wuxiaotian@loongson.cn>
 <20220729071201.26223-3-wuxiaotian@loongson.cn>
From: WANG Xuerui <i.grub@xen0n.name>
In-Reply-To: <20220729071201.26223-3-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=115.28.160.31; envelope-from=i.grub@xen0n.name;
 helo=mailbox.box.xen0n.name
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 29 Jul 2022 09:06:04 -0400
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
X-List-Received-Date: Fri, 29 Jul 2022 07:32:04 -0000

On 2022/7/29 15:11, Xiaotian Wu wrote:
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> Signed-off-by: Zhou Yang <zhouyang@loongson.cn>
> ---
>   include/grub/elf.h | 23 +++++++++++++++++++++++
>   1 file changed, 23 insertions(+)
>
> diff --git a/include/grub/elf.h b/include/grub/elf.h
> index c478933ee..1c8d4f5d5 100644
> --- a/include/grub/elf.h
> +++ b/include/grub/elf.h
> @@ -248,6 +248,7 @@ typedef struct
>   #define EM_NUM		95
>   #define EM_AARCH64	183		/* ARM 64-bit architecture */
>   #define EM_RISCV	243		/* RISC-V */
> +#define EM_LOONGARCH	258		/* LoongArch */
>   
>   /* If it is necessary to assign new unofficial EM_* values, please
>      pick large random numbers (0x8523, 0xa7f2, etc.) to minimize the
> @@ -2531,6 +2532,28 @@ typedef Elf32_Addr Elf32_Conflict;
>   #define R_RISCV_SET32           56
>   #define R_RISCV_32_PCREL        57
>   
> +/* LoongArch relocations */
> +#define R_LARCH_NONE			      0
> +#define R_LARCH_64			      2
> +#define R_LARCH_MARK_LA			      20
> +#define R_LARCH_SOP_PUSH_PCREL		      22
> +#define R_LARCH_SOP_PUSH_ABSOLUTE	      23
> +#define R_LARCH_SOP_PUSH_PLT_PCREL	      29
> +#define R_LARCH_SOP_SUB			      32
> +#define R_LARCH_SOP_SL			      33
> +#define R_LARCH_SOP_SR			      34
> +#define R_LARCH_SOP_ADD			      35
> +#define R_LARCH_SOP_AND			      36
> +#define R_LARCH_SOP_IF_ELSE		      37
> +#define R_LARCH_SOP_POP_32_S_10_5	      38
> +#define R_LARCH_SOP_POP_32_U_10_12	      39
> +#define R_LARCH_SOP_POP_32_S_10_12	      40
> +#define R_LARCH_SOP_POP_32_S_10_16	      41
> +#define R_LARCH_SOP_POP_32_S_10_16_S2	      42
> +#define R_LARCH_SOP_POP_32_S_5_20	      43
> +#define R_LARCH_SOP_POP_32_S_0_5_10_16_S2     44
> +#define R_LARCH_SOP_POP_32_S_0_10_10_16_S2    45
> +

Welp. This almost certainly needs some additional work, now that the 
new-style relocs [1][2] are upstreamed, and bound to be generated with 
the combo of binutils 2.40 trunk and gcc 13.0 trunk. So we'll need to 
support both flavors in order to stay compatible with both older and 
newer toolchains.

Do you think this part could be finished relatively quickly so as to not 
miss the next grub release?

[1]: 
https://sourceware.org/git/?p=binutils-gdb.git;a=commitdiff;h=6d13722a97cee3fd397e116bde3bcedbb1e220be
[2]: https://github.com/loongson/LoongArch-Documentation/pull/57

>   #ifdef GRUB_TARGET_WORDSIZE
>   #if GRUB_TARGET_WORDSIZE == 32
>   

