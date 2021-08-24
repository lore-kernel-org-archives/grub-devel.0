Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIPrA-0003Rk-35
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2021 02:24:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48878)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mIPr8-0003RZ-Ud
 for grub-devel@gnu.org; Tue, 24 Aug 2021 02:24:18 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:32947 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mIPr6-000819-UF
 for grub-devel@gnu.org; Tue, 24 Aug 2021 02:24:18 -0400
Received: from [192.168.0.7] (ip5f5aeda5.dynamic.kabel-deutschland.de
 [95.90.237.165])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 81CC561E64784;
 Tue, 24 Aug 2021 08:24:14 +0200 (CEST)
Subject: Re: [PATCH 1/2] configure: Remove obsoleted -malign-{jumps, loops,
 functions}
To: =?UTF-8?B?RsSBbmctcnXDrCBTw7JuZw==?= <maskray@google.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20210824061838.3569412-1-maskray@google.com>
 <20210824061838.3569412-2-maskray@google.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <5f46034b-d7ea-26fe-0efe-1f018d70d900@molgen.mpg.de>
Date: Tue, 24 Aug 2021 08:24:14 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
In-Reply-To: <20210824061838.3569412-2-maskray@google.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -61
X-Spam_score: -6.2
X-Spam_bar: ------
X-Spam_report: (-6.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-2.023,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 24 Aug 2021 06:24:19 -0000

Dear Fāng-ruì,


Am 24.08.21 um 08:18 schrieb Fangrui Song via Grub-devel:
> GCC warns `cc1: warning: ‘-malign-loops’ is obsolete, use ‘-falign-loops’`.
> Clang silently ignores -malign-{jumps,loops,functions}.
> 
> The preferred -falign-* forms have been supported since GCC 3.2, so just
> remove -malign-{jumps,loops,functions}.

In `INSTALL` under *The Requirements* at least GCC 5.1 is required.

> * GCC 5.1.0 or later
>   Experimental support for clang 3.8.0 or later (results in much bigger binaries)
>   for i386, x86_64, arm (including thumb), arm64, mips(el), powerpc, sparc64

So, this works.

> Signed-off-by: Fangrui Song <maskray@google.com>
> ---
>   configure.ac | 9 ---------
>   1 file changed, 9 deletions(-)
> 
> diff --git a/configure.ac b/configure.ac
> index bee28dbeb..9a12151bd 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -805,17 +805,8 @@ if test "x$target_cpu" = xi386; then
>   	[grub_cv_cc_falign_loop=no])
>     ])
>   
> -  AC_CACHE_CHECK([whether -malign-loops works], [grub_cv_cc_malign_loop], [
> -    CFLAGS="$TARGET_CFLAGS -malign-loops=1 -Werror"
> -    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> -        [grub_cv_cc_malign_loop=yes],
> -	[grub_cv_cc_malign_loop=no])
> -  ])
> -
>     if test "x$grub_cv_cc_falign_loop" = xyes; then
>       TARGET_CFLAGS="$TARGET_CFLAGS -falign-jumps=1 -falign-loops=1 -falign-functions=1"
> -  elif test "x$grub_cv_cc_malign_loop" = xyes; then
> -    TARGET_CFLAGS="$TARGET_CFLAGS -malign-jumps=1 -malign-loops=1 -malign-functions=1"
>     fi
>   fi
>   

Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

