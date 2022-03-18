Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nV7UX-0007ap-44
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2022 03:57:45 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42350)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nV7UV-0007ah-4b
 for grub-devel@gnu.org; Fri, 18 Mar 2022 03:57:43 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:41403 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nV7UT-0006pu-BY
 for grub-devel@gnu.org; Fri, 18 Mar 2022 03:57:42 -0400
Received: from [192.168.0.7] (ip5f5aef49.dynamic.kabel-deutschland.de
 [95.90.239.73])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 44A8861EA1BE6;
 Fri, 18 Mar 2022 08:57:28 +0100 (CET)
Message-ID: <c5c372da-85bf-4401-29ad-a06a36c4a914@molgen.mpg.de>
Date: Fri, 18 Mar 2022 08:57:27 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.7.0
Subject: Re: [PATCH 2/6] loader/i386/bsd: Initialize ptr variable in
 grub_bsd_add_meta()
Content-Language: en-US
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, development@efficientek.com, rharwood@redhat.com
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-3-daniel.kiper@oracle.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20220310233600.25910-3-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 18 Mar 2022 07:57:43 -0000

Dear Daniel,


Am 11.03.22 um 00:35 schrieb Daniel Kiper:
> Latest GCC may complain in that way:

Just for the record, what is the latest GCC for you? 12?

>    In file included from ../include/grub/disk.h:31,
>                     from ../include/grub/file.h:26,
>                     from ../include/grub/loader.h:23,
>                     from loader/i386/bsd.c:19:
>    loader/i386/bsd.c: In function ‘grub_cmd_openbsd’:
>    ../include/grub/misc.h:71:10: error: ‘ptr’ may be used uninitialized in this function [-Werror=maybe-uninitialized]
>       71 |   return grub_memmove (dest, src, n);
>          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
>    loader/i386/bsd.c:266:9: note: ‘ptr’ was declared here
>      266 |   void *ptr;
>          |         ^~~
> 
> So, let's fix it by assigning NULL to ptr in grub_bsd_add_meta().
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>   grub-core/loader/i386/bsd.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
> index 5f3290ce1..346c4f14a 100644
> --- a/grub-core/loader/i386/bsd.c
> +++ b/grub-core/loader/i386/bsd.c
> @@ -263,7 +263,7 @@ grub_err_t
>   grub_bsd_add_meta (grub_uint32_t type, const void *data, grub_uint32_t len)
>   {
>     grub_err_t err;
> -  void *ptr;
> +  void *ptr = NULL;
>   
>     err = grub_bsd_add_meta_ptr (type, &ptr, len);
>     if (err)

It’s a bogus warning though, as `grub_bsd_add_meta_ptr()` return an 
error when ptr wasn’t initialized yet, right?


Kind regards,

Paul

