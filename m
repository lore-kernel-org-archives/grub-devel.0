Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q90Tn-00050x-O9
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 05:38:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1q90Tk-00050L-Qm
 for grub-devel@gnu.org; Tue, 13 Jun 2023 05:38:20 -0400
Received: from mail.xen0n.name ([115.28.160.31] helo=mailbox.box.xen0n.name)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1q90Tb-0005NW-46
 for grub-devel@gnu.org; Tue, 13 Jun 2023 05:38:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xen0n.name; s=mail;
 t=1686649055; bh=ewFlDRSUVOlJZfYd0dilHFGg8jbDY1SyUenVIvy+2m0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=N5wZt/3z/7Eh0GZJL+nmwU7z38FZKXwjsoQPBVeqP0s4sC2xnxB6CrqCtkpyuis+2
 TXt5jUg0zPgTfQkxq5XDGsU44ge56fqjIP4uBh7FMKL3P9aMvPISVTJmJC3n8gCKjL
 9HYUYhZiifx+oJsFyzMNdhqzV5Dt7QFnNSmLp7hQ=
Received: from [100.100.34.13] (unknown [220.248.53.61])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by mailbox.box.xen0n.name (Postfix) with ESMTPSA id BF820600AE;
 Tue, 13 Jun 2023 17:37:35 +0800 (CST)
Message-ID: <45c5f4e7-4f98-dda4-6694-c1d5842e76c3@xen0n.name>
Date: Tue, 13 Jun 2023 17:37:35 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.12.0
Subject: Re: [PATCH v3 5/5] loongarch: Use the -mno-relax cflags for gcc
Content-Language: en-US
To: Xiaotian Wu <wuxiaotian@loongson.cn>, grub-devel@gnu.org
Cc: git@xen0n.name, chenhuacai@kernel.org, xry111@xry111.site,
 mengqinggang@loongson.cn
References: <20230613090634.21834-1-wuxiaotian@loongson.cn>
 <20230613090634.21834-6-wuxiaotian@loongson.cn>
From: WANG Xuerui <git@xen0n.name>
In-Reply-To: <20230613090634.21834-6-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=115.28.160.31; envelope-from=git@xen0n.name;
 helo=mailbox.box.xen0n.name
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.096,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 13 Jun 2023 09:38:21 -0000



On 2023/6/13 17:06, Xiaotian Wu wrote:
> Because the binutils of the loongarch architecture adds relaxation support [1],
> the next version of binutils will not be able to build grub.

We can simplify the sentence a bit, like "A working grub cannot be built 
with upcoming binutils and gcc, because linker relaxation was added [1] 
causing new unsupported relocations to appear in modules".

> 
> So we use the -mno-relax cflags to disable gcc to generate relaxation
> relocations to enhance the compatibility of grub.

Better mention the justification for not enabling relaxation, i.e. 
because bootloaders are not exactly performance-sensitive code.

Also we can make the sentence more natural, like "So we pass -mno-relax 
to gcc if it is supported, to disable relaxation and make grub 
forward-compatible with new toolchains".

> 
> [1]: https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b
> 
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> ---
>   configure.ac | 12 ++++++++++++
>   1 file changed, 12 insertions(+)
> 
> diff --git a/configure.ac b/configure.ac
> index d9f088d12..cd3cc6ba8 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -874,6 +874,18 @@ if test "x$target_cpu" = xloongarch64; then
>       TARGET_CFLAGS="$TARGET_CFLAGS -mno-explicit-relocs -fno-plt"
>       TARGET_CCASFLAGS="$TARGET_CCASFLAGS -mno-explicit-relocs -fno-plt"
>     fi
> +
> +  AC_CACHE_CHECK([whether _mno_relax works], [grub_cv_cc_mno_relax], [

I don't have a strong opinion as to whether a justification should be 
put here above the check though.

> +    CFLAGS="$TARGET_CFLAGS -mno-relax -Werror"
> +    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> +	[grub_cv_cc_mno_relax=yes],
> +	[grub_cv_cc_mno_relax=no])
> +  ])
> +  if test "x$grub_cv_cc_mno_relax" = xyes; then
> +    TARGET_CFLAGS="$TARGET_CFLAGS -mno-relax"
> +    TARGET_CCASFLAGS="$TARGET_CCASFLAGS -mno-relax"
> +  fi
> +
>     TARGET_CFLAGS="$TARGET_CFLAGS -Wa,-mla-global-with-abs"
>     TARGET_CCASFLAGS="$TARGET_CCASFLAGS -Wa,-mla-global-with-abs"
>   fi

