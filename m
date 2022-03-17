Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUjDc-0001q6-46
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2022 02:02:40 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59840)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nUjDY-0001mq-IF
 for grub-devel@gnu.org; Thu, 17 Mar 2022 02:02:36 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:44793 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nUjDW-00023o-Pp
 for grub-devel@gnu.org; Thu, 17 Mar 2022 02:02:36 -0400
Received: from [192.168.0.3] (ip5f5aef3c.dynamic.kabel-deutschland.de
 [95.90.239.60])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id F137E61EA192E;
 Thu, 17 Mar 2022 07:02:22 +0100 (CET)
Message-ID: <39992901-67c3-5b6d-267b-b2aa4f3aa728@molgen.mpg.de>
Date: Thu, 17 Mar 2022 07:02:22 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.7.0
Subject: Re: [PATCH 6/6] INSTALL: Add more cross-compiling Debian packages
Content-Language: en-US
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, development@efficientek.com,
 Robbie Harwood <rharwood@redhat.com>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-7-daniel.kiper@oracle.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20220310233600.25910-7-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Thu, 17 Mar 2022 06:02:36 -0000

Dear Daniel,


Am 11.03.22 um 00:36 schrieb Daniel Kiper:
> The mingw-w64-tools is especially important because with out it some

without

> Windows builds may fail due to lack of proper pkg-config.
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>   INSTALL | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/INSTALL b/INSTALL
> index a64f63723..aff44f75c 100644
> --- a/INSTALL
> +++ b/INSTALL
> @@ -52,7 +52,8 @@ need the following.
>   
>   Your distro may package cross-compiling toolchains such as the following
>   incomplete list on Debian: gcc-aarch64-linux-gnu, gcc-arm-linux-gnueabihf,
> -gcc-mipsel-linux-gnu, and mingw-w64.
> +gcc-mips-linux-gnu, gcc-mipsel-linux-gnu, gcc-powerpc64-linux-gnu,
> +gcc-riscv64-linux-gnu, gcc-sparc64-linux-gnu, mingw-w64 and mingw-w64-tools.
>   
>   More cross compiling toolchains can be found at the following trusted sites:
>   

Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

