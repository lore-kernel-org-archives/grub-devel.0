Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIOjj-0004OV-33
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2021 01:12:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37726)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mIOjh-0004OM-8o
 for grub-devel@gnu.org; Tue, 24 Aug 2021 01:12:33 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:41015 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mIOjf-000692-Am
 for grub-devel@gnu.org; Tue, 24 Aug 2021 01:12:33 -0400
Received: from [192.168.0.7] (ip5f5aeda5.dynamic.kabel-deutschland.de
 [95.90.237.165])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id D2D3E61E64784;
 Tue, 24 Aug 2021 07:12:17 +0200 (CEST)
Subject: Re: [PATCH] configure: Check -falign-jumps=1 -falign-functions=1
 beside -falign-loops=1
To: Fangrui Song <maskray@google.com>
Cc: grub-devel@gnu.org
References: <20210816190625.2878309-1-maskray@google.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <448b4333-2f90-ed3c-5206-af4739a5fe88@molgen.mpg.de>
Date: Tue, 24 Aug 2021 07:12:17 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
In-Reply-To: <20210816190625.2878309-1-maskray@google.com>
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
X-List-Received-Date: Tue, 24 Aug 2021 05:12:33 -0000

Dear Fangrui,


Am 16.08.21 um 21:06 schrieb Fangrui Song via Grub-devel:
> Clang 14.0.0 has implemented -falign-loops=1 but -falign-jumps=1 is
> still unsupported. The check should test all flags which may be added

“alignment” flags?

> into CFLAGS.
> 
> Signed-off-by: Fangrui Song <maskray@google.com>
> ---
>   configure.ac | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/configure.ac b/configure.ac
> index bee28dbeb..b2fd0c3e4 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -799,14 +799,14 @@ fi
>   # Force no alignment to save space on i386.
>   if test "x$target_cpu" = xi386; then
>     AC_CACHE_CHECK([whether -falign-loops works], [grub_cv_cc_falign_loop], [
> -    CFLAGS="$TARGET_CFLAGS -falign-loops=1 -Werror"
> +    CFLAGS="$TARGET_CFLAGS -falign-jumps=1 -falign-loops=1 -falign-functions=1 -Werror"

I guess the `AC_CACHE_CHECK` description needs to be updated too?

Please mention in the commit message, why a separate check for each 
switch is not useful.

>       AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>           [grub_cv_cc_falign_loop=yes],
>   	[grub_cv_cc_falign_loop=no])
>     ])
>   
>     AC_CACHE_CHECK([whether -malign-loops works], [grub_cv_cc_malign_loop], [
> -    CFLAGS="$TARGET_CFLAGS -malign-loops=1 -Werror"
> +    CFLAGS="$TARGET_CFLAGS -malign-jumps=1 -malign-loops=1 -malign-functions=1 -Werror"
>       AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>           [grub_cv_cc_malign_loop=yes],
>   	[grub_cv_cc_malign_loop=no])
> 

When you sent the v2, please include the maintainers listed in 
`MAINTAINERS` in the recipient list.


Kind regards,

Paul

